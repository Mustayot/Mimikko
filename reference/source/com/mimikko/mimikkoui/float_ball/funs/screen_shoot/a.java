package com.mimikko.mimikkoui.float_ball.funs.screen_shoot;

import android.content.Context;
import android.content.Intent;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v7.widget.AppCompatImageView;
import android.view.View;
import android.view.ViewGroup;
import com.mimikko.mimikkoui.float_ball.d;
import com.mimikko.mimikkoui.float_ball.f;
import com.mimikko.mimikkoui.float_ball.funs.screen_shoot.b;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import def.axt;
import def.bgl;

/* compiled from: ScreenShootProxy.java */
/* loaded from: classes2.dex */
public class a extends axt implements b.a {
    private static final String TAG = "ScreenShootProxy";
    private boolean cgN;

    @Override // com.mimikko.mimikkoui.float_ball.e
    public int getType() {
        return 3;
    }

    public a(@NonNull Context context) {
        super(context);
    }

    @Override // com.mimikko.mimikkoui.float_ball.e
    public void onClick() {
        bgl.d(TAG, "onClick...mHasPerformClick=" + this.cgN);
        if (this.cgN) {
            return;
        }
        this.cgN = true;
        Intent intent = new Intent(this.mContext, (Class<?>) ScreenShootActivity.class);
        intent.addFlags(CommonNetImpl.FLAG_AUTH);
        this.mContext.startActivity(intent);
    }

    @Override // com.mimikko.mimikkoui.float_ball.e
    @NonNull
    public View i(@NonNull ViewGroup viewGroup) {
        AppCompatImageView appCompatImageView = new AppCompatImageView(viewGroup.getContext());
        appCompatImageView.setImageResource(f.h.ic_float_ball_screenshot_38dp);
        return appCompatImageView;
    }

    @Override // com.mimikko.mimikkoui.float_ball.e
    public void agT() {
        ScreenShootActivity.cgL = this;
    }

    @Override // com.mimikko.mimikkoui.float_ball.e
    public void agU() {
        ScreenShootActivity.cgL = null;
    }

    @Override // com.mimikko.mimikkoui.float_ball.funs.screen_shoot.b.a
    public void onStart() {
        d.agP().dp(false);
    }

    @Override // com.mimikko.mimikkoui.float_ball.funs.screen_shoot.b.a
    public void ga(@Nullable String str) {
        bgl.d(TAG, "ScreenShoot file=" + str);
        this.cgN = false;
        d.agP().dp(true);
    }
}
