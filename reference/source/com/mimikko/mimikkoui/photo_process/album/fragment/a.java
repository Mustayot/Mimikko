package com.mimikko.mimikkoui.photo_process.album.fragment;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.support.annotation.DrawableRes;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.app.Fragment;
import android.support.v4.content.ContextCompat;
import android.support.v7.view.SupportMenuInflater;
import android.support.v7.widget.Toolbar;
import android.view.MenuItem;
import android.view.View;
import com.mimikko.mimikkoui.photo_process.album.fragment.CompatActivity;

/* compiled from: NoFragment.java */
/* loaded from: classes2.dex */
public class a extends Fragment {
    public static final int RESULT_CANCELED = 0;
    public static final int RESULT_OK = -1;
    private static final int cEy = -1;
    private CompatActivity cED;
    private CompatActivity.FragmentStackEntity cEE;
    private Toolbar mToolbar;

    public void a(int i, int i2, @Nullable Bundle bundle) {
    }

    public boolean aqB() {
        return false;
    }

    @Deprecated
    public static <T extends a> T a(Context context, Class<T> cls) {
        return (T) instantiate(context, cls.getName(), null);
    }

    @Deprecated
    public static <T extends a> T a(Context context, Class<T> cls, Bundle bundle) {
        return (T) instantiate(context, cls.getName(), bundle);
    }

    public final <T extends a> T Y(Class<T> cls) {
        return (T) instantiate(getContext(), cls.getName(), null);
    }

    public final <T extends a> T a(Class<T> cls, Bundle bundle) {
        return (T) instantiate(getContext(), cls.getName(), bundle);
    }

    protected final CompatActivity aqA() {
        return this.cED;
    }

    protected final <T extends Activity> void aa(Class<T> cls) {
        startActivity(new Intent((Context) this.cED, (Class<?>) cls));
    }

    protected final <T extends Activity> void ab(Class<T> cls) {
        startActivity(new Intent((Context) this.cED, (Class<?>) cls));
        this.cED.finish();
    }

    @Override // android.support.v4.app.Fragment
    public void onAttach(Context context) {
        super.onAttach(context);
        this.cED = (CompatActivity) context;
    }

    public void finish() {
        this.cED.onBackPressed();
    }

    public final void a(@NonNull Toolbar toolbar) {
        this.mToolbar = toolbar;
        onCreateOptionsMenu(this.mToolbar.getMenu(), new SupportMenuInflater(this.cED));
        this.mToolbar.setOnMenuItemClickListener(new Toolbar.OnMenuItemClickListener() { // from class: com.mimikko.mimikkoui.photo_process.album.fragment.a.1
            @Override // android.support.v7.widget.Toolbar.OnMenuItemClickListener
            public boolean onMenuItemClick(MenuItem menuItem) {
                return a.this.onOptionsItemSelected(menuItem);
            }
        });
    }

    public final void mO(@DrawableRes int i) {
        y(ContextCompat.getDrawable(this.cED, i));
    }

    public final void y(Drawable drawable) {
        this.mToolbar.setNavigationIcon(drawable);
        this.mToolbar.setNavigationOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.photo_process.album.fragment.a.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (a.this.aqB()) {
                    return;
                }
                a.this.finish();
            }
        });
    }

    @Nullable
    protected final Toolbar aqC() {
        return this.mToolbar;
    }

    protected void setTitle(CharSequence charSequence) {
        if (this.mToolbar != null) {
            this.mToolbar.setTitle(charSequence);
        }
    }

    protected void setTitle(int i) {
        if (this.mToolbar != null) {
            this.mToolbar.setTitle(i);
        }
    }

    protected void setSubtitle(CharSequence charSequence) {
        if (this.mToolbar != null) {
            this.mToolbar.setSubtitle(charSequence);
        }
    }

    protected void setSubtitle(int i) {
        if (this.mToolbar != null) {
            this.mToolbar.setSubtitle(i);
        }
    }

    protected final void setResult(int i) {
        this.cEE.resultCode = i;
    }

    protected final void b(int i, @NonNull Bundle bundle) {
        this.cEE.resultCode = i;
        this.cEE.result = bundle;
    }

    final void a(@NonNull CompatActivity.FragmentStackEntity fragmentStackEntity) {
        this.cEE = fragmentStackEntity;
    }

    public final <T extends a> void Z(Class<T> cls) {
        try {
            a((a) cls.newInstance(), true, -1);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public final <T extends a> void d(Class<T> cls, boolean z) {
        try {
            a(cls.newInstance(), z, -1);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public final <T extends a> void a(T t) {
        a((a) t, true, -1);
    }

    public final <T extends a> void a(T t, boolean z) {
        a(t, z, -1);
    }

    @Deprecated
    public final <T extends a> void b(Class<T> cls, int i) {
        c(cls, i);
    }

    @Deprecated
    public final <T extends a> void a(T t, int i) {
        b(t, i);
    }

    public final <T extends a> void c(Class<T> cls, int i) {
        try {
            a((a) cls.newInstance(), true, i);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public final <T extends a> void b(T t, int i) {
        a((a) t, true, i);
    }

    private <T extends a> void a(T t, boolean z, int i) {
        this.cED.a(this, t, z, i);
    }
}
