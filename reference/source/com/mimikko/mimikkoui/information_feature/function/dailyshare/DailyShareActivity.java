package com.mimikko.mimikkoui.information_feature.function.dailyshare;

import android.app.Activity;
import android.os.Bundle;
import android.support.annotation.Nullable;
import android.webkit.JavascriptInterface;
import com.mimikko.common.utils.g;
import com.mimikko.mimikkoui.information_feature.d;
import com.mimikko.mimikkoui.information_feature.function.dailyshare.DailyShareActivity;
import com.mimikko.mimikkoui.web_library.web.BaseWebViewActivity;
import def.atr;
import def.bgl;
import def.bhm;
import def.bjw;
import def.fc;
import def.ff;
import def.zt;
import java.lang.ref.WeakReference;

@ff(path = "/information/dailyShare")
/* loaded from: classes2.dex */
public class DailyShareActivity extends BaseWebViewActivity {
    private static final String TAG = "DailyShareActivity";
    private static final String URL = "https://www.mimikko.cn/client/web_store/buzz";
    private static final String bJb = "https://www.mimikko.cn";
    private static final String cil = "/article#";
    private static final String cim = "https://www.mimikko.cn/client/web_store/buzz/article#";

    @fc
    public String cin;

    @Override // com.mimikko.mimikkoui.web_library.web.AbsWebViewActivity
    protected boolean agC() {
        return true;
    }

    @Override // com.mimikko.mimikkoui.web_library.web.AbsWebViewActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    protected void onCreate(@Nullable Bundle bundle) {
        atr.XL().inject(this);
        super.onCreate(bundle);
        avt();
        bhm.h(this, true);
        bgl.d(TAG, "dailyShareArticleId  " + this.cin);
        loadUrl(cim + this.cin);
        aW(new a(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class a {
        private WeakReference<Activity> cio;

        @JavascriptInterface
        public boolean isInApp() {
            return true;
        }

        public a(Activity activity) {
            this.cio = new WeakReference<>(activity);
        }

        @JavascriptInterface
        public void shareLink(final String str) {
            final Activity activity = this.cio.get();
            if (activity == null) {
                return;
            }
            bgl.d(DailyShareActivity.TAG, "shareJson " + str);
            activity.runOnUiThread(new Runnable() { // from class: com.mimikko.mimikkoui.information_feature.function.dailyshare.-$$Lambda$DailyShareActivity$a$uRF037vk7gQJQkqNdgP--bQ4bp8
                @Override // java.lang.Runnable
                public final void run() {
                    DailyShareActivity.a.a(str, activity);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static /* synthetic */ void a(String str, Activity activity) {
            b bVar = (b) g.e(str, b.class);
            if (bVar != null) {
                bgl.d(DailyShareActivity.TAG, "shareLink " + bVar);
                d.chQ.c(activity, "https://www.mimikko.cn" + bVar.url, bVar.title, bVar.cip);
            }
        }

        @JavascriptInterface
        public String getUserID() {
            String userId = bjw.getUserId();
            return userId == null ? "" : userId;
        }
    }

    public static class b {

        @zt("coverImage")
        public String cip;

        @zt("title")
        public String title;

        @zt("url")
        public String url;

        public String toString() {
            return "DailyShareLinkJson{title='" + this.title + "', url='" + this.url + "', coverImage='" + this.cip + "'}";
        }
    }
}
