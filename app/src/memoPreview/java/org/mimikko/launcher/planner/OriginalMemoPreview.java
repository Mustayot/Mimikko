package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.graphics.Color;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.JsPromptResult;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.Toast;

import com.android.launcher3.R;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.util.function.BooleanSupplier;

/** Explicit private-debug pilot only; not a substitute for the ordinary editor or its pause contract. */
final class OriginalMemoPreview {
    private static final String ORIGIN = "https://memo.invalid/";
    private static final String PAGE = ORIGIN + "index.html";
    private final Activity host;
    private final AlertDialog window;
    private final WebView web;
    private final MemoVisit session;
    private final BooleanSupplier owner;
    private final Runnable acknowledged;
    private boolean finishing;
    private final MemoPreviewLifetime lifetime;

    static OriginalMemoPreview create(Activity host, Planner planner, FolderIndex.Folder folder, Reminder item,
            NotebookLockIndex.Visit visit, BooleanSupplier owner, Runnable acknowledged) {
        NoteDocument opening = item == null ? NoteDocument.plain("") : planner.readNote(item, visit);
        WebView web = new WebView(host);
        try {
            return new OriginalMemoPreview(host,planner,folder,item,visit,owner,acknowledged,web,opening);
        } catch (RuntimeException failedSetup) {
            release(web);
            throw failedSetup; // handled by the native long-press caller
        }
    }

    private static void release(WebView web) {
        try {
            web.stopLoading();
        } finally {
            try {
                if (web.getParent() instanceof ViewGroup) ((ViewGroup)web.getParent()).removeView(web);
            } finally { web.destroy(); }
        }
    }


    private OriginalMemoPreview(Activity host, Planner planner, FolderIndex.Folder folder, Reminder item,
            NotebookLockIndex.Visit visit, BooleanSupplier owner, Runnable acknowledged,
            WebView web, NoteDocument opening) {
        this.host = host;
        this.owner = owner;
        this.acknowledged = acknowledged;
        this.web = web;
        web.setBackgroundColor(Color.TRANSPARENT);
        WebSettings settings = web.getSettings();
        settings.setAllowContentAccess(false);
        settings.setAllowFileAccess(false);
        settings.setBlockNetworkLoads(true);
        settings.setBlockNetworkImage(true);
        settings.setDomStorageEnabled(false);
        settings.setCacheMode(WebSettings.LOAD_NO_CACHE);
        settings.setJavaScriptEnabled(true);
        web.setSaveEnabled(false);
        web.setImportantForAutofill(View.IMPORTANT_FOR_AUTOFILL_NO_EXCLUDE_DESCENDANTS);
        LinearLayout body = new LinearLayout(host);
        body.setOrientation(LinearLayout.VERTICAL);
        body.addView(web, new LinearLayout.LayoutParams(-1, 0, 1));
        LinearLayout tools = new LinearLayout(host);
        body.addView(tools);
        button(tools, R.string.note_left, () -> format("align",0));
        button(tools, R.string.note_color, () -> {
            String[] colors = new String[NoteDocument.paletteSize()];
            for (int i=0; i<colors.length; i++) colors[i] = String.format(java.util.Locale.ROOT,
                    "#%06X", NoteDocument.swatch(i) & 0xffffff);
            choose(colors, which -> format("color",which));
        });
        button(tools, R.string.note_size, () -> choose(new String[]{
            host.getString(R.string.note_format_small), host.getString(R.string.note_format_medium),
            host.getString(R.string.note_format_large)}, which -> format("size",which+4)));
        window = new AlertDialog.Builder(host).setView(body).setNegativeButton(android.R.string.cancel,null)
                .setPositiveButton(android.R.string.ok,null).create();
        session = new MemoVisit(opening, this::current, draft -> {
            if (!finishing) throw new IllegalStateException();
            if (item != null) {
                NoteDocument current = planner.readNote(item,visit); // validates identity/version/visit
                if (!current.same(opening)) throw new IllegalStateException();
                if (draft.same(opening)) return;
            } else if (draft.same(opening)) return;
            planner.saveNote(item,draft,folder,visit);
        });
        web.setWebViewClient(new WebViewClient() {
            @Override public boolean shouldOverrideUrlLoading(WebView view, WebResourceRequest request) {
                return true;
            }
            @Override public WebResourceResponse shouldInterceptRequest(WebView view, WebResourceRequest request) {
                String url=request.getUrl().toString();
                if ("GET".equals(request.getMethod()) && ((request.isForMainFrame() && PAGE.equals(url))
                        || (!request.isForMainFrame() && ((ORIGIN+"app.js").equals(url) || (ORIGIN+"app.css").equals(url))))) {
                    String file=url.substring(ORIGIN.length());
                    String mime=file.endsWith(".js")?"text/javascript":file.endsWith(".css")?"text/css":"text/html";
                    try { return new WebResourceResponse(mime,"UTF-8",host.getAssets().open("m252/"+file)); }
                    catch (IOException missing) { /* Fail closed. No network fallback. */ }
                }
                return new WebResourceResponse("text/plain","UTF-8",new ByteArrayInputStream(new byte[0]));
            }
        });
        web.setWebChromeClient(new WebChromeClient() {
            @Override public boolean onJsPrompt(WebView view,String url,String name,String value,JsPromptResult reply) {
                reply.confirm(view == web && PAGE.equals(url) ? session.request(name,value) : "");
                return true;
            }
        });
        window.setCanceledOnTouchOutside(false);
        window.setOnKeyListener((d,key,event) -> {
            if (key!=KeyEvent.KEYCODE_BACK) return false;
            if (event.getAction()==KeyEvent.ACTION_UP && !event.isCanceled()) finish();
            return true;
        });
        lifetime = new MemoPreviewLifetime(() -> {
            session.retire();
            release(web);
        });
    }

    boolean show(Runnable closed) {
        return lifetime.start(() -> {
            window.setOnDismissListener(d -> lifetime.dispose());
            NotebookActions.secure(window);
            window.show();
            window.getWindow().setLayout(-1,-1);
            window.getButton(DialogInterface.BUTTON_POSITIVE).setOnClickListener(v -> finish());
            web.loadUrl(PAGE);
        }, () -> { if (window.isShowing()) window.dismiss(); }, closed);
    }

    void dismiss() {
        try { if (window.isShowing()) window.dismiss(); }
        finally { lifetime.dispose(); }
    }

    private boolean current() {
        return window.isShowing() && web.isAttachedToWindow() && !host.isFinishing() && !host.isDestroyed()
                && owner.getAsBoolean();
    }

    private void format(String operation,int value) {
        if (current() && !finishing) web.evaluateJavascript("window.memoFormat('" + operation + "'," + value + ")",null);
    }

    private void finish() {
        if (!current() || finishing) return;
        finishing = true;
        web.evaluateJavascript("typeof window.memoFinish==='function' && window.memoFinish()", result -> {
            finishing = false;
            if (!current()) return;
            if (session.accepted()) {
                window.dismiss();
                acknowledged.run();
            }
            else Toast.makeText(host,R.string.note_failed,Toast.LENGTH_SHORT).show();
        });
    }

    private void button(LinearLayout row,int label,Runnable action) {
        Button b=new Button(host); b.setText(label); b.setOnClickListener(v->action.run());
        row.addView(b,new LinearLayout.LayoutParams(0,-2,1));
    }

    private void choose(String[] labels,java.util.function.IntConsumer apply) {
        if (!current() || finishing) return;
        AlertDialog chooser=new AlertDialog.Builder(host).setItems(labels,(d,i)->apply.accept(i)).create();
        NotebookActions.secure(chooser); chooser.show();
    }
}
