package com.ishtar.cammodes;

import android.content.ComponentName;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.service.quicksettings.Tile;
import android.service.quicksettings.TileService;

/**
 * Manuel diyafram (f/4.0 <-> otomatik) Hizli Ayarlar kutucugu.
 *
 * Sensor modu kutucuklarindan (DCG / LN4 / LN2) BAGIMSIZDIR:
 * persist.vendor.camera.manualApertureFnumber ozelligini anlik degistirir,
 * kamera servisini yeniden baslatmaz (EXIF f/1.9 <-> f/4.0 canli dogrulandi).
 */
public class ApertureTile extends TileService {

    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    /** "f4.0" | "auto" | "" (kok erisimi yok). */
    private static volatile String sState;
    private static volatile String sLang = "en";

    private static Runnable sDismiss;

    @Override
    public void onStartListening() {
        super.onStartListening();
        if (sState != null) {
            apply(sState);
        }
        readAsync();
    }

    @Override
    public void onClick() {
        super.onClick();

        Tile self = getQsTile();
        boolean wasOn = self != null && self.getState() == Tile.STATE_ACTIVE;
        final String predicted = wasOn ? "auto" : "f4.0";
        sState = predicted;
        apply(predicted);

        new Thread(new Runnable() {
            @Override
            public void run() {
                String res = Sh.run(BaseTile.ACT + " aperture toggle");
                if (!isValidState(res)) {
                    res = Sh.run(BaseTile.ACT + " aperture get");
                }
                final String finalRes = isValidState(res) ? res : "";
                sState = finalRes;
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        apply(finalRes);
                        showBriefHud(messageFor(sLang, finalRes));
                    }
                });
            }
        }).start();
    }

    /** WebUI veya kok izni degisiminden sonra kutucugu tazeler. */
    static void refresh(Context ctx) {
        try {
            requestListeningState(ctx, new ComponentName(ctx, ApertureTile.class));
        } catch (Exception ignored) {
            // kutucuk Hizli Ayarlar'a eklenmemis olabilir
        }
    }

    private void readAsync() {
        new Thread(new Runnable() {
            @Override
            public void run() {
                String[] f = Sh.run(BaseTile.ACT + " info").split("\\|");
                if (f.length >= 4 && ("tr".equals(f[3]) || "en".equals(f[3]))) {
                    sLang = f[3];
                }
                String ap = "";
                if (f.length >= 6 && isValidState(f[5])) {
                    ap = f[5];
                } else if (f.length >= 1 && f[0].length() > 0) {
                    String g = Sh.run(BaseTile.ACT + " aperture get");
                    if (isValidState(g)) {
                        ap = g;
                    }
                }
                final String state = ap;
                sState = state;
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        apply(state);
                    }
                });
            }
        }).start();
    }

    private static boolean isValidState(String s) {
        return "f4.0".equals(s) || "auto".equals(s);
    }

    private void apply(String state) {
        Tile t = getQsTile();
        if (t == null) {
            return;
        }
        boolean ok = isValidState(state);
        boolean on = "f4.0".equals(state);
        t.setState(on ? Tile.STATE_ACTIVE
                      : (ok ? Tile.STATE_INACTIVE : Tile.STATE_UNAVAILABLE));
        t.setSubtitle(ok ? null : getString(R.string.no_root));
        t.setLabel(getString(R.string.tile_aperture));
        t.updateTile();
    }

    private void showBriefHud(String text) {
        if (sDismiss != null) {
            MAIN.removeCallbacks(sDismiss);
        }
        Hud.show(getApplicationContext(), text);
        sDismiss = new Runnable() {
            @Override
            public void run() {
                Hud.hide();
                sDismiss = null;
            }
        };
        MAIN.postDelayed(sDismiss, 2000L);
    }

    private static String messageFor(String lang, String state) {
        boolean tr = "tr".equals(lang);
        if ("f4.0".equals(state)) {
            return tr ? "Diyafram f/4.0" : "Aperture f/4.0";
        }
        if ("auto".equals(state)) {
            return tr ? "Diyafram Otomatik" : "Aperture Auto";
        }
        return tr ? "Diyafram degisimi basarisiz" : "Aperture switch failed";
    }
}
