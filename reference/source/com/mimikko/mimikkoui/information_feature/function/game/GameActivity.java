package com.mimikko.mimikkoui.information_feature.function.game;

import android.content.res.Resources;
import android.graphics.drawable.BitmapDrawable;
import android.os.Bundle;
import android.support.v4.content.ContextCompat;
import android.webkit.JavascriptInterface;
import com.mimikko.mimikkoui.information_feature.c;
import com.mimikko.mimikkoui.information_feature.d;
import com.mimikko.mimikkoui.web_library.sonic.BaseSonicActivity;
import def.ath;
import def.bht;
import def.bja;
import def.bjm;
import def.bkm;
import def.bzs;
import def.cka;
import def.ckb;
import def.ff;
import java.lang.ref.WeakReference;
import kotlin.s;

/* compiled from: GameActivity.kt */
@s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\b\u0007\u0018\u00002\u00020\u0001:\u0001\u000fB\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u0003\u001a\u00020\u0004H\u0016J\b\u0010\u0005\u001a\u00020\u0006H\u0014J\u0012\u0010\u0007\u001a\u00020\b2\b\u0010\t\u001a\u0004\u0018\u00010\nH\u0014J\u000e\u0010\u000b\u001a\u00020\b2\u0006\u0010\f\u001a\u00020\u0004J\u000e\u0010\r\u001a\u00020\b2\u0006\u0010\u000e\u001a\u00020\u0004¨\u0006\u0010"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;", "Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;", "()V", "getLoadUrl", "", "isActionBarOverlay", "", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onShowShareGame", "jsonData", "showToast", "msg", "AndroidJsInterface", "information_feature_release"}, k = 1)
@ff(path = "/information/games")
/* loaded from: classes2.dex */
public final class GameActivity extends BaseSonicActivity {
    @Override // com.mimikko.mimikkoui.web_library.web.AbsWebViewActivity
    protected boolean agC() {
        return true;
    }

    @Override // com.mimikko.mimikkoui.web_library.sonic.BaseSonicActivity
    @cka
    public String ahy() {
        String str = ath.bJt;
        bzs.f(str, "Keys.WEB_H5_GAME_URL");
        return str;
    }

    @Override // com.mimikko.mimikkoui.web_library.web.AbsWebViewActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    protected void onCreate(@ckb Bundle bundle) {
        super.onCreate(bundle);
        avt();
        or(0);
        String str = ath.bJt;
        bzs.f(str, "Keys.WEB_H5_GAME_URL");
        if (str.length() == 0) {
            finish();
        }
        aW(new a(this));
        bja auY = bja.auY();
        bzs.f(auY, "SkinManager.getInstance()");
        if (auY.avd()) {
            Resources resources = getResources();
            bja auY2 = bja.auY();
            bzs.f(auY2, "SkinManager.getInstance()");
            I(new BitmapDrawable(resources, auY2.auZ()));
            os(0);
            return;
        }
        os(ContextCompat.getColor(this, c.f.gameWindowBackgroundColor));
    }

    public final void showToast(@cka String str) {
        bzs.j(str, "msg");
        bht.a(this, str);
    }

    public final void gj(@cka String str) {
        bzs.j(str, "jsonData");
        d.chQ.e(str, this);
    }

    /* compiled from: GameActivity.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0004\u0018\u00002\u00020\u0001B\u000f\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004B\u0005¢\u0006\u0002\u0010\u0005J\n\u0010\f\u001a\u0004\u0018\u00010\rH\u0007J\u0010\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\rH\u0007J\u0010\u0010\u0011\u001a\u00020\u000f2\u0006\u0010\u0012\u001a\u00020\rH\u0007R\"\u0010\u0006\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0007X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\b\u0010\t\"\u0004\b\n\u0010\u000b¨\u0006\u0013"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity$AndroidJsInterface;", "", "activity", "Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;", "(Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;)V", "()V", "mActivity", "Ljava/lang/ref/WeakReference;", "getMActivity", "()Ljava/lang/ref/WeakReference;", "setMActivity", "(Ljava/lang/ref/WeakReference;)V", "getThemeColour", "", "shareGame", "", "jsonData", "showToast", "msg", "information_feature_release"}, k = 1)
    public static final class a {

        @ckb
        private WeakReference<GameActivity> bRY;

        public a() {
        }

        public final void a(@ckb WeakReference<GameActivity> weakReference) {
            this.bRY = weakReference;
        }

        @ckb
        public final WeakReference<GameActivity> ahm() {
            return this.bRY;
        }

        /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
        public a(@cka GameActivity gameActivity) {
            this();
            bzs.j(gameActivity, "activity");
            this.bRY = new WeakReference<>(gameActivity);
        }

        @ckb
        @JavascriptInterface
        public final String getThemeColour() {
            bjm.d("GameActivity", " getThemeColour ");
            bja auY = bja.auY();
            bzs.f(auY, "SkinManager.getInstance()");
            if (!auY.avd()) {
                return null;
            }
            bja auY2 = bja.auY();
            bzs.f(auY2, "SkinManager.getInstance()");
            return bkm.dbu + Integer.toHexString(auY2.getSkinThemeColor());
        }

        @JavascriptInterface
        public final void shareGame(@cka String str) {
            GameActivity gameActivity;
            bzs.j(str, "jsonData");
            bjm.d("GameActivity", " show game data is " + str);
            WeakReference<GameActivity> weakReference = this.bRY;
            if (weakReference == null || (gameActivity = weakReference.get()) == null) {
                return;
            }
            gameActivity.gj(str);
        }

        @JavascriptInterface
        public final void showToast(@cka String str) {
            GameActivity gameActivity;
            bzs.j(str, "msg");
            bjm.d("GameActivity", " show toast msg is " + str);
            WeakReference<GameActivity> weakReference = this.bRY;
            if (weakReference == null || (gameActivity = weakReference.get()) == null) {
                return;
            }
            gameActivity.showToast(str);
        }
    }
}
