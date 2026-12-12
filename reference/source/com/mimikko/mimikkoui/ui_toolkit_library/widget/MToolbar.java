package com.mimikko.mimikkoui.ui_toolkit_library.widget;

import android.R;
import android.app.Activity;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.support.annotation.DrawableRes;
import android.support.annotation.Nullable;
import android.support.v4.content.ContextCompat;
import android.support.v7.widget.Toolbar;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.View;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.TextView;
import def.bgo;
import def.bhm;
import def.bhs;
import def.bic;
import def.bja;
import skin.support.widget.g;

/* loaded from: classes2.dex */
public class MToolbar extends Toolbar implements g {
    private static final String TAG = "MToolbar";
    public static final boolean cZb = false;
    protected ImageView bRZ;
    protected ImageView cZc;
    protected TextView cZd;
    protected TextView cZe;
    private boolean cZf;
    private boolean cZg;
    private boolean cZh;
    protected EditText ciP;
    private Drawable mStatusBarBackground;
    protected TextView mTitleTextView;

    public interface a {
        void doSearch(@Nullable String str);
    }

    public MToolbar(Context context) {
        this(context, null);
    }

    public MToolbar(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public MToolbar(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, new int[]{R.attr.background}, i, 0);
        int color = obtainStyledAttributes.getColor(bic.o.MToolbar_android_background, 0);
        obtainStyledAttributes.recycle();
        this.cZf = color == ContextCompat.getColor(context, bic.f.colorPrimary);
        this.cZg = color == -1;
        this.cZh = context instanceof g;
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.mTitleTextView = (TextView) findViewById(bic.i.title);
        this.bRZ = (ImageView) findViewById(bic.i.home);
        this.cZd = (TextView) findViewById(bic.i.menuText);
        this.cZc = (ImageView) findViewById(bic.i.right_picture);
        this.ciP = (EditText) findViewById(bic.i.search_editor);
        this.cZe = (TextView) findViewById(bic.i.cancel);
        aeq();
    }

    @Override // android.support.v7.widget.Toolbar
    public void setTitle(CharSequence charSequence) {
        if (this.mTitleTextView != null) {
            this.mTitleTextView.setText(charSequence);
        } else {
            super.setTitle(charSequence);
        }
    }

    @Override // android.support.v7.widget.Toolbar
    public void setNavigationIcon(@Nullable Drawable drawable) {
        if (this.bRZ != null) {
            this.bRZ.setImageDrawable(drawable);
            setNavigationIconVisible(drawable != null);
        } else {
            super.setNavigationIcon(drawable);
        }
    }

    @Override // android.support.v7.widget.Toolbar
    public void setNavigationOnClickListener(View.OnClickListener onClickListener) {
        if (this.bRZ != null) {
            this.bRZ.setOnClickListener(onClickListener);
        } else {
            super.setNavigationOnClickListener(onClickListener);
        }
    }

    public void setNavigationIconVisible(boolean z) {
        if (this.bRZ != null) {
            this.bRZ.setVisibility(z ? 0 : 8);
        }
    }

    public void setMenuText(int i) {
        setMenuText(getResources().getString(i));
    }

    public void setMenuText(CharSequence charSequence) {
        if (this.cZd != null) {
            this.cZd.setText(charSequence);
            this.cZd.setVisibility(charSequence != null ? 0 : 8);
        }
    }

    public void setMenuIcon(@DrawableRes int i) {
        setMenuIcon(i != 0 ? bgo.getDrawable(getContext(), i) : null);
    }

    public void setMenuIcon(@Nullable Drawable drawable) {
        if (this.cZc != null) {
            this.cZc.setImageDrawable(drawable);
            this.cZc.setVisibility(drawable != null ? 0 : 8);
        }
    }

    public void setMenuOnClickListener(View.OnClickListener onClickListener) {
        View view = (this.cZc == null || this.cZc.getVisibility() != 0) ? this.cZd : this.cZc;
        if (view != null) {
            view.setOnClickListener(onClickListener);
        }
    }

    public void setCancelOnClickListener(View.OnClickListener onClickListener) {
        if (this.cZe != null) {
            this.cZe.setOnClickListener(onClickListener);
        }
    }

    public void setSearchActionListener(final a aVar) {
        if (this.ciP == null) {
            return;
        }
        this.ciP.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.mimikko.mimikkoui.ui_toolkit_library.widget.-$$Lambda$MToolbar$Rx1qiL-LPNyntNoMIngTUIn_gko
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                boolean a2;
                a2 = MToolbar.this.a(aVar, textView, i, keyEvent);
                return a2;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean a(a aVar, TextView textView, int i, KeyEvent keyEvent) {
        if (i != 3 || aVar == null) {
            return false;
        }
        aVar.doSearch(this.ciP.getText().toString().trim());
        return true;
    }

    public ImageView getHomeImageView() {
        return this.bRZ;
    }

    public ImageView getMenuImageView() {
        return this.cZc;
    }

    public TextView getMenuTextView() {
        return this.cZd;
    }

    public EditText getSearchEditText() {
        return this.ciP;
    }

    public TextView getCancelTextView() {
        return this.cZe;
    }

    @Override // skin.support.widget.g
    public void aeq() {
        int skinThemeColor;
        if (this.cZh) {
            boolean avd = bja.auY().avd();
            if (this.cZf) {
                if (avd) {
                    skinThemeColor = ContextCompat.getColor(getContext(), bic.f.toolbarBackgroundCustom);
                } else {
                    skinThemeColor = bja.auY().getSkinThemeColor();
                }
                setBackgroundColor(skinThemeColor);
            } else if (this.cZg) {
                setBackgroundColor(avd ? ContextCompat.getColor(getContext(), bic.f.toolbarBackgroundCustom) : -1);
            }
            if (this.cZg) {
                if (this.ciP != null) {
                    int skinThemeColor2 = bja.auY().getSkinThemeColor();
                    int color = ContextCompat.getColor(getContext(), !avd ? bic.f.textColorGray : R.color.white);
                    this.ciP.setTextColor(skinThemeColor2);
                    bhs.a(this.ciP, color);
                    this.ciP.setBackgroundResource(avd ? bic.h.search_layout_bg : bic.h.search_layout_bg_white);
                }
                int color2 = ContextCompat.getColor(getContext(), avd ? bic.f.toolbar_white_icon_color_tint_custom : bic.f.toolbar_white_icon_color_tint);
                if (this.bRZ != null) {
                    bhs.a(this.bRZ, color2);
                }
                if (this.cZc != null) {
                    bhs.a(this.cZc, color2);
                }
            }
            if (!bhm.h((Activity) getContext(), this.cZg && !avd) && this.cZg && !avd) {
                this.mStatusBarBackground = new ColorDrawable(ContextCompat.getColor(getContext(), bic.f.toolbar_white_icon_status_bar_color_mask));
            } else {
                this.mStatusBarBackground = null;
            }
            setWillNotDraw(this.mStatusBarBackground == null);
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (this.mStatusBarBackground != null) {
            this.mStatusBarBackground.setBounds(0, 0, getWidth(), getPaddingTop());
            this.mStatusBarBackground.draw(canvas);
        }
    }
}
