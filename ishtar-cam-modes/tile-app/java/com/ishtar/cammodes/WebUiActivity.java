package com.ishtar.cammodes;

import android.app.Activity;
import android.os.Bundle;

/**
 * Kutucuga UZUN BASINCA acilir (QS_TILE_PREFERENCES).
 *
 * Kendi arayuzu yoktur: modulun SukiSU-Ultra WebUI sayfasini acar ve kapanir.
 * Isleyici sinifi kurulumda rastgele ad aldigi icin komut ksu://webui
 * isleyicisini her acilista cozer. Gelen Intent'in verisi, ekstra alani
 * ve URI'si okunmaz; kabuk dizisine yalnizca asagidaki sabit girer.
 */
public class WebUiActivity extends Activity {

    /** Tek arguman olarak Sh.run icinden su -c'ye verilir. */
    private static final String OPEN_WEBUI =
            "c=$(cmd package resolve-activity --brief -a android.intent.action.VIEW -d \"ksu://webui?id=ishtar_cam_modes\" | tail -n 1); "
                    + "case \"$c\" in com.sukisu.ultra/*) am start -a android.intent.action.VIEW -n \"$c\" -d \"ksu://webui?id=ishtar_cam_modes\" ;; "
                    + "*) exit 1 ;; esac";

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        new Thread(new Runnable() {
            @Override
            public void run() {
                final String out = Sh.run(OPEN_WEBUI);
                runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        if (out.length() == 0) {
                            Hud.show(getApplicationContext(), "WebUI did not open");
                        }
                        finish();
                    }
                });
            }
        }).start();
    }
}
