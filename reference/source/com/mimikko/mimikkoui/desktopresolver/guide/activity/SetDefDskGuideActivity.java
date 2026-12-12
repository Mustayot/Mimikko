package com.mimikko.mimikkoui.desktopresolver.guide.activity;

import android.app.Activity;
import android.os.Bundle;
import android.support.annotation.Nullable;
import android.view.Window;
import def.avp;

/* loaded from: classes.dex */
public class SetDefDskGuideActivity extends Activity {
    private a bUo;

    private a aaE() {
        if (avp.cQ(this)) {
            return new a(this);
        }
        return new a(this);
    }

    private void a(Window window) {
        window.setGravity(this.bUo.getGravity());
    }

    private void b(Window window) {
        window.setAttributes(this.bUo.a(window.getAttributes()));
    }

    @Override // android.app.Activity
    protected void onCreate(@Nullable Bundle bundle) {
        super.onCreate(bundle);
        this.bUo = aaE();
        Window window = getWindow();
        a(window);
        b(window);
        setContentView(this.bUo.aaz());
    }
}
