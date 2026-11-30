package com.ishtar.cammodes;

import android.app.Activity;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Insets;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.view.Window;
import android.view.WindowInsets;
import android.webkit.JavascriptInterface;
import android.webkit.WebResourceRequest;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.FrameLayout;
import android.widget.Toast;

import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;

/**
 * Uygulama simgesinden ve QS kutucuguna uzun basinca (QS_TILE_PREFERENCES)
 * acilan gomulu WebUI etkinligi.
 *
 * SukiSU-Ultra v4.3.0-r2+ ksu://webui derin baglantisinda ozel oturum
 * anahtari (token) gerektirdigi icin harici yonetici etkinligine yonlendirmek
 * yerine modulun webroot/index.html sayfasini dogrudan gomulu WebView icinde
 * acar ve standart window.ksu koprusunu (exec, toast, enableEdgeToEdge)
 * saglar.
 *
 * Guvenlik:
 *   - Gelen Intent'in verisi, ekstra alani ve URI'si HIC okunmaz.
 *   - WebView ag izni istemez ve her turlu dis gezinmeyi engeller.
 *   - ksu.exec yalnizca modulun action.sh komutlarina ve metakaraktersiz
 *     argumanlara izin verir.
 */
public class WebUiActivity extends Activity {

    private static final String BASE_URL = "https://ishtar.local/";
    private static final String ACTION_PREFIX =
            "sh /data/adb/modules/ishtar_cam_modes/action.sh";
    private static final String READ_HTML_CMD =
            "cat /data/adb/modules/ishtar_cam_modes/webroot/index.html";
    private static final String[] MANAGER_PKGS = {
            "com.sukisu.ultra",
            "me.weishu.kernelsu",
            "com.rifsxd.ksunext",
            "com.topjohnwu.magisk"
    };

    private WebView webView;
    private volatile boolean destroyed;
    private volatile boolean showingNoRoot;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);

        boolean dark = (getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        int bg = dark ? Color.parseColor("#0e1013") : Color.parseColor("#f4f5f7");

        Window w = getWindow();
        if (w != null) {
            w.setStatusBarColor(bg);
            w.setNavigationBarColor(bg);
            View decor = w.getDecorView();
            if (decor != null) {
                decor.setBackgroundColor(bg);
                if (!dark && Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                    int flags = decor.getSystemUiVisibility()
                            | View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                        flags |= View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR;
                    }
                    decor.setSystemUiVisibility(flags);
                }
            }
        }

        FrameLayout root = new FrameLayout(this);
        root.setBackgroundColor(bg);
        root.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() {
            @Override
            public WindowInsets onApplyWindowInsets(View v, WindowInsets insets) {
                int l;
                int t;
                int r;
                int b;
                if (Build.VERSION.SDK_INT >= 30) {
                    Insets bars = insets.getInsets(
                            WindowInsets.Type.systemBars()
                                    | WindowInsets.Type.displayCutout());
                    l = bars.left;
                    t = bars.top;
                    r = bars.right;
                    b = bars.bottom;
                } else {
                    l = insets.getSystemWindowInsetLeft();
                    t = insets.getSystemWindowInsetTop();
                    r = insets.getSystemWindowInsetRight();
                    b = insets.getSystemWindowInsetBottom();
                }
                v.setPadding(l, t, r, b);
                return insets;
            }
        });

        webView = new WebView(this);
        webView.setBackgroundColor(bg);

        WebSettings s = webView.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        s.setAllowFileAccess(false);
        s.setAllowContentAccess(false);
        s.setCacheMode(WebSettings.LOAD_NO_CACHE);

        webView.setWebViewClient(new WebViewClient() {
            @Override
            public boolean shouldOverrideUrlLoading(WebView view, WebResourceRequest req) {
                return true;
            }

            @Override
            public boolean shouldOverrideUrlLoading(WebView view, String url) {
                return true;
            }
        });

        webView.addJavascriptInterface(new KsuBridge(), "ksu");
        root.addView(webView, new FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT));
        setContentView(root);
        root.requestApplyInsets();
        loadContent();
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (showingNoRoot && !destroyed) {
            loadContent();
        }
    }

    @Override
    protected void onDestroy() {
        destroyed = true;
        if (webView != null) {
            webView.removeJavascriptInterface("ksu");
            webView.stopLoading();
            webView.destroy();
            webView = null;
        }
        super.onDestroy();
    }

    private void loadContent() {
        new Thread(new Runnable() {
            @Override
            public void run() {
                final String html = Sh.run(READ_HTML_CMD);
                final boolean ok = html.length() > 0 && html.indexOf("<html") >= 0;
                if (ok) {
                    BaseTile.refreshAll(getApplicationContext());
                }
                runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        if (destroyed || webView == null) {
                            return;
                        }
                        if (ok) {
                            showingNoRoot = false;
                            webView.loadDataWithBaseURL(BASE_URL, html, "text/html", "UTF-8", null);
                        } else {
                            showingNoRoot = true;
                            webView.loadDataWithBaseURL(BASE_URL, noRootHtml(), "text/html", "UTF-8", null);
                        }
                    }
                });
            }
        }).start();
    }

    private static boolean isValidCallback(String cb) {
        if (cb == null || cb.length() == 0 || cb.length() > 64) {
            return false;
        }
        for (int i = 0; i < cb.length(); i++) {
            char c = cb.charAt(i);
            boolean ok = (c >= 'a' && c <= 'z')
                    || (c >= 'A' && c <= 'Z')
                    || (c >= '0' && c <= '9')
                    || c == '_';
            if (!ok) {
                return false;
            }
        }
        return true;
    }

    private static boolean isAllowedCommand(String cmd) {
        if (cmd == null) {
            return false;
        }
        String trimmed = cmd.trim();
        if (!trimmed.equals(ACTION_PREFIX) && !trimmed.startsWith(ACTION_PREFIX + " ")) {
            return false;
        }
        for (int i = 0; i < trimmed.length(); i++) {
            char c = trimmed.charAt(i);
            switch (c) {
                case ';':
                case '|':
                case '&':
                case '$':
                case '`':
                case '\n':
                case '\r':
                case '>':
                case '<':
                case '(':
                case ')':
                case '\\':
                case '\'':
                case '"':
                    return false;
                default:
                    break;
            }
        }
        return true;
    }

    private static String readAll(InputStream in) {
        StringBuilder sb = new StringBuilder();
        try {
            BufferedReader r = new BufferedReader(new InputStreamReader(in, "UTF-8"));
            String line;
            while ((line = r.readLine()) != null) {
                sb.append(line).append('\n');
            }
            r.close();
        } catch (Exception ignored) {
            // akis kapanmis olabilir
        }
        return sb.toString();
    }

    private void invokeCallback(final String cb, final int errno,
                                final String stdout, final String stderr) {
        if (!isValidCallback(cb)) {
            return;
        }
        final String js = "if(typeof window[" + JSONObject.quote(cb) + "]==='function'){"
                + "window[" + JSONObject.quote(cb) + "]("
                + errno + ","
                + JSONObject.quote(stdout != null ? stdout : "") + ","
                + JSONObject.quote(stderr != null ? stderr : "") + ");}";
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                if (!destroyed && webView != null) {
                    webView.evaluateJavascript(js, null);
                }
            }
        });
    }

    private final class KsuBridge {

        @JavascriptInterface
        public void exec(final String cmd, final String optionsJson, final String cbName) {
            if (!isValidCallback(cbName)) {
                return;
            }
            if (!isAllowedCommand(cmd)) {
                invokeCallback(cbName, 126, "", "blocked command");
                return;
            }
            final String cleanCmd = cmd.trim();
            new Thread(new Runnable() {
                @Override
                public void run() {
                    Process p = null;
                    int rc = -1;
                    String out = "";
                    String err = "";
                    try {
                        p = Runtime.getRuntime().exec(new String[]{"su", "-c", cleanCmd});
                        final InputStream errStream = p.getErrorStream();
                        final String[] errHolder = new String[]{""};
                        Thread errThread = new Thread(new Runnable() {
                            @Override
                            public void run() {
                                errHolder[0] = readAll(errStream);
                            }
                        });
                        errThread.start();
                        out = readAll(p.getInputStream());
                        rc = p.waitFor();
                        errThread.join(2000L);
                        err = errHolder[0];
                    } catch (Exception e) {
                        rc = -1;
                        err = e.getMessage() != null ? e.getMessage() : "exec failed";
                    } finally {
                        if (p != null) {
                            p.destroy();
                        }
                    }
                    if (rc == 0 && (cleanCmd.contains(" set ")
                            || cleanCmd.contains(" toggle ")
                            || cleanCmd.contains(" aperture ")
                            || cleanCmd.contains(" lang "))) {
                        BaseTile.refreshAll(getApplicationContext());
                    }
                    invokeCallback(cbName, rc, out, err);
                }
            }).start();
        }

        @JavascriptInterface
        public void exec(String cmd, String cbName) {
            exec(cmd, "{}", cbName);
        }

        @JavascriptInterface
        public void toast(final String msg) {
            if (msg == null || msg.length() == 0) {
                return;
            }
            runOnUiThread(new Runnable() {
                @Override
                public void run() {
                    if (!destroyed) {
                        Toast.makeText(getApplicationContext(), msg, Toast.LENGTH_SHORT).show();
                    }
                }
            });
        }

        @JavascriptInterface
        public void enableEdgeToEdge(boolean enable) {
            // fitsSystemWindows guvenli alani zaten korur
        }

        @JavascriptInterface
        public void fullScreen(boolean enable) {
            // sistem cubuklari gorunur kalir
        }

        @JavascriptInterface
        public void openManager() {
            runOnUiThread(new Runnable() {
                @Override
                public void run() {
                    if (destroyed) {
                        return;
                    }
                    PackageManager pm = getPackageManager();
                    for (String pkg : MANAGER_PKGS) {
                        Intent i = pm.getLaunchIntentForPackage(pkg);
                        if (i != null) {
                            startActivity(i);
                            return;
                        }
                    }
                    Toast.makeText(getApplicationContext(),
                            "Root manager not found", Toast.LENGTH_SHORT).show();
                }
            });
        }

        @JavascriptInterface
        public void retry() {
            if (!destroyed) {
                loadContent();
            }
        }
    }

    private static String noRootHtml() {
        return "<!doctype html><html><head><meta charset='utf-8'>"
                + "<meta name='viewport' content='width=device-width,initial-scale=1'>"
                + "<style>"
                + ":root{--bg:#f4f5f7;--card:#fff;--fg:#14161a;--dim:#5b6472;--line:#e2e5ea;--warn:#8a5a00;--warn-bg:#fdf1d8;--pri:#1f6f43}"
                + "@media(prefers-color-scheme:dark){:root{--bg:#0e1013;--card:#171a1f;--fg:#e8eaed;--dim:#9aa4b2;--line:#262b33;--warn:#f0c274;--warn-bg:#2a2113;--pri:#2e8b57}}"
                + "*{box-sizing:border-box}body{margin:0;padding:24px 18px;background:var(--bg);color:var(--fg);font:15px/1.5 system-ui,sans-serif}"
                + "h1{font-size:20px;margin:0 0 6px}p{margin:0 0 12px;color:var(--dim)}"
                + ".card{background:var(--card);border:1px solid var(--line);border-radius:14px;padding:16px;margin:16px 0}"
                + ".badge{display:inline-block;background:var(--warn-bg);color:var(--warn);font-weight:700;font-size:12px;padding:4px 10px;border-radius:999px;margin-bottom:10px}"
                + ".step{color:var(--fg);font-weight:600;margin:8px 0}"
                + "button{width:100%;padding:14px 16px;border-radius:12px;font:600 15px inherit;cursor:pointer;margin-top:10px;border:1px solid var(--line)}"
                + ".pri{background:var(--pri);color:#fff;border-color:var(--pri)}"
                + ".sec{background:var(--card);color:var(--fg)}"
                + "</style></head><body>"
                + "<h1>13 Ultra Camera Tools</h1>"
                + "<p>Xiaomi 13 Ultra &middot; camera tools</p>"
                + "<div class='card'>"
                + "<div class='badge'>Root izni gerekli / Root access required</div>"
                + "<div class='step'>1. SukiSU-Ultra &rarr; Superuser &rarr; 13 Ultra Camera Tools</div>"
                + "<p>K&ouml;k yetkisini a&ccedil;t&#305;ktan sonra geri d&ouml;n&uuml;n; aray&uuml;z ve H&#305;zl&#305; Ayarlar kutucuklar&#305; otomatik etkinle&#351;ir.</p>"
                + "<p>Enable Superuser permission, then return here; both the UI and Quick Settings tiles will activate automatically.</p>"
                + "</div>"
                + "<button class='pri' onclick='ksu.openManager()'>SukiSU-Ultra&#39;y&#305; A&ccedil; / Open Manager</button>"
                + "<button class='sec' onclick='ksu.retry()'>Tekrar Dene / Retry</button>"
                + "</body></html>";
    }
}
