package skin.support.app;

import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.view.LayoutInflaterCompat;
import android.support.v7.app.AppCompatActivity;
import def.clo;
import def.clw;
import def.clx;
import def.cmj;
import def.cmk;

@Deprecated
/* loaded from: classes2.dex */
public class SkinCompatActivity extends AppCompatActivity implements cmk {
    private c egA;

    protected boolean bbo() {
        return true;
    }

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    protected void onCreate(@Nullable Bundle bundle) {
        LayoutInflaterCompat.setFactory(getLayoutInflater(), bbn());
        super.onCreate(bundle);
        bbp();
        bbq();
    }

    @NonNull
    public c bbn() {
        if (this.egA == null) {
            this.egA = c.hS(this);
        }
        return this.egA;
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        clo.bbb().a(this);
    }

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        clo.bbb().b(this);
    }

    protected void bbp() {
        if (!bbo() || Build.VERSION.SDK_INT < 21) {
            return;
        }
        int hY = clx.hY(this);
        int hV = clx.hV(this);
        if (skin.support.widget.c.tq(hY) != 0) {
            getWindow().setStatusBarColor(clw.getColor(this, hY));
        } else if (skin.support.widget.c.tq(hV) != 0) {
            getWindow().setStatusBarColor(clw.getColor(this, hV));
        }
    }

    protected void bbq() {
        Drawable as;
        int hZ = clx.hZ(this);
        if (skin.support.widget.c.tq(hZ) == 0 || (as = clw.as(this, hZ)) == null) {
            return;
        }
        getWindow().setBackgroundDrawable(as);
    }

    @Override // def.cmk
    public void a(cmj cmjVar, Object obj) {
        bbp();
        bbq();
        bbn().aeq();
    }
}
