/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bbc
 * 原始类名 : WebViewController
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bbc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Build;
import android.support.annotation.IntRange;
import android.support.annotation.NonNull;
import android.support.v4.view.ViewCompat;
import android.webkit.ValueCallback;
import android.webkit.WebChromeClient;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import com.mimikko.mimikkoui.note.model.enums.FontStyle;

/* compiled from: WebViewController.java */
/* loaded from: classes3.dex */
public class WebViewController {
    private static final String TAG = "WebViewController";
    private static final String cCc = "file:///android_asset/note_edit/index.html";
    private static final String cCd = "file:///android_asset/note_edit/index_test.html";
    private static final String cCe;
    public static final String cCf = "file:///android_asset/note_todo_edit/index.html";
    private String cCg;
    protected boolean cCh;
    private String cCi;
    protected boolean initialized;
    protected WebView mWebView;

    static {
        cCe = bas.cyL ? cCd : cCc;
    }

    private bbc() {
        this.initialized = false;
        this.cCh = false;
        this.cCi = "javascript:editor.";
    }

    public bbc(WebView webView) {
        this(webView, cCe);
    }

    public bbc(@NonNull WebView webView, @NonNull String str) {
        this.initialized = false;
        this.cCh = false;
        this.cCi = "javascript:editor.";
        this.mWebView = webView;
        this.cCg = str;
        reload();
    }

    public void hl(String str) {
        this.cCi = "javascript:" + str + ".";
    }

    private void b(WebView webView) {
        if (this.initialized || webView == null) {
            return;
        }
        webView.setBackgroundColor(0);
        webView.setVerticalScrollBarEnabled(false);
        webView.setHorizontalScrollBarEnabled(false);
        webView.getSettings().setJavaScriptEnabled(true);
        webView.setWebChromeClient(new WebChromeClient());
        webView.setWebViewClient(apB());
        webView.getSettings().setDefaultTextEncodingName("UTF-8");
        if (bas.cyi) {
            WebView.setWebContentsDebuggingEnabled(true);
        }
        this.initialized = true;
    }

    private WebViewClient apB() {
        return new R();
    }

    public void a(String str, ValueCallback<String> valueCallback) {
        if (str == null) {
            str = "";
        }
        d("fillContent('" + bbb.hj(str) + "');", valueCallback);
    }

    public void apC() {
        hm("getContent()");
    }

    public void mo(int i) {
        hm("setTextColour('" + mq(i) + "');");
    }

    public void mp(@IntRange(from = 1, to = 7) int i) {
        hm("setFontSize('" + i + "');");
    }

    public void c(FontStyle fontStyle) {
        String str = "";
        switch (fontStyle) {
            case BOLD:
                str = "setBold();";
                break;
            case ITALIC:
                str = "setItalic();";
                break;
            case STRIKETHROUGH:
                str = "setStrikeThrough();";
                break;
            case UNDERLINE:
                str = "setUnderline();";
                break;
            case JUSTUFYLEFT:
                str = "justifyLeft();";
                break;
            case JUSTIFYCENTER:
                str = "justifyCentre();";
                break;
            case JUSTIFYRIGHT:
                str = "justifyRight();";
                break;
        }
        hm(str);
    }

    public void apD() {
        hm("toggleTodo();");
    }

    public void apE() {
        hm("initialFocus();");
    }

    public void apF() {
        hm("disableEditing();");
    }

    protected void hm(final String str) {
        if (this.mWebView == null) {
            return;
        }
        if (this.cCh) {
            c(str, null);
        } else {
            this.mWebView.postDelayed(new Runnable() { // from class: def.-$$Lambda$bbc$5Y1wsgpOpHA9tG5m3rgWihzNbxI
                @Override // java.lang.Runnable
                public final void run() {
                    bbc.this.hn(str);
                }
            }, 100L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void hn(String str) {
        d(str, null);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public void d(final String str, final ValueCallback<String> valueCallback) {
        if (this.mWebView == null) {
            return;
        }
        if (this.cCh) {
            c(str, valueCallback);
        } else {
            this.mWebView.postDelayed(new Runnable() { // from class: def.-$$Lambda$bbc$xtJjtBjcYKDQJobbLbiIcp01-MY
                @Override // java.lang.Runnable
                public final void run() {
                    bbc.this.d(str, valueCallback);
                }
            }, 100L);
        }
    }

    public void c(String str, ValueCallback<String> valueCallback) {
        String str2 = this.cCi + str;
        if (bas.cyi) {
            bgl.d(TAG, " executeJs , trigger = " + str2);
        }
        if (Build.VERSION.SDK_INT >= 19) {
            this.mWebView.evaluateJavascript(str2, valueCallback);
        } else {
            this.mWebView.loadUrl(str2);
        }
    }

    public void reload() {
        this.cCh = false;
        b(this.mWebView);
        this.mWebView.loadUrl(this.cCg);
    }

    private String mq(int i) {
        return String.format("#%06X", Integer.valueOf(i & ViewCompat.MEASURED_SIZE_MASK));
    }

    public void clear() {
        if (this.mWebView == null) {
            return;
        }
        this.mWebView.clearCache(true);
        this.mWebView.clearFormData();
        this.mWebView.clearMatches();
        this.mWebView.clearSslPreferences();
        this.mWebView.clearDisappearingChildren();
        this.mWebView.clearHistory();
        this.mWebView.clearAnimation();
        this.mWebView.removeAllViews();
        this.mWebView.freeMemory();
    }

    /* compiled from: WebViewController.java */
    public class R extends WebViewClient {
        public a() {
        }

        @Override // android.webkit.WebViewClient
        public void onPageFinished(WebView webView, String str) {
            bbc.this.cCh = str.equalsIgnoreCase(bbc.this.cCg);
        }

        @Override // android.webkit.WebViewClient
        public boolean shouldOverrideUrlLoading(WebView webView, String str) {
            return super.shouldOverrideUrlLoading(webView, str);
        }
    }
}
