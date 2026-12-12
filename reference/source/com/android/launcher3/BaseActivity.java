package com.android.launcher3;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.view.View;
import def.bfq;
import def.he;

/* loaded from: classes.dex */
public abstract class BaseActivity extends Activity {
    protected k ri;
    protected he rj;
    protected com.android.launcher3.util.aa rk;

    public View.AccessibilityDelegate gU() {
        return null;
    }

    public k gT() {
        return this.ri;
    }

    public final he gV() {
        if (this.rj == null) {
            this.rj = he.a(this, this.ri.uY, gW());
        }
        return this.rj;
    }

    public boolean gW() {
        return bf.Js && isInMultiWindowMode();
    }

    public static BaseActivity K(Context context) {
        if (context instanceof BaseActivity) {
            return (BaseActivity) context;
        }
        return (BaseActivity) ((ContextWrapper) context).getBaseContext();
    }

    public com.android.launcher3.util.aa gX() {
        if (this.rk == null) {
            this.rk = new com.android.launcher3.util.aa(getWindow());
        }
        return this.rk;
    }

    @Override // android.app.Activity
    protected void onPause() {
        super.onPause();
        bfq.atz().onPause(this);
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        bfq.atz().onResume(this);
    }

    @Override // android.app.Activity
    public void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
    }
}
