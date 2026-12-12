package com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities;

import android.R;
import android.annotation.SuppressLint;
import android.os.Bundle;
import android.support.annotation.DrawableRes;
import android.support.annotation.IdRes;
import android.support.annotation.LayoutRes;
import android.support.annotation.Nullable;
import android.support.annotation.StringRes;
import android.support.v7.app.ActionBar;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import com.mimikko.mimikkoui.ui_toolkit_library.widget.MToolbar;
import com.trello.rxlifecycle2.components.support.RxAppCompatActivity;
import def.ahz;
import def.bfq;
import def.bgl;
import def.bgo;
import def.bhe;
import def.bhm;
import def.bic;
import io.reactivex.Observable;
import io.reactivex.ObservableSource;
import io.reactivex.functions.Consumer;
import io.reactivex.functions.Function;
import io.reactivex.functions.Predicate;
import java.util.concurrent.TimeUnit;

/* loaded from: classes.dex */
public abstract class BaseActivity extends RxAppCompatActivity implements View.OnClickListener {
    protected static final int bJM = 500;
    protected final String cYK = getClass().getSimpleName();
    protected MToolbar cvU;

    public boolean abT() {
        return true;
    }

    protected boolean anw() {
        return true;
    }

    protected boolean avs() {
        return false;
    }

    protected void avu() {
    }

    @LayoutRes
    protected abstract int getLayoutId();

    public void onClick(View view) {
    }

    @Override // com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    protected void onCreate(@Nullable Bundle bundle) {
        if (anw()) {
            overridePendingTransition(bic.a.activity_open_enter, bic.a.activity_open_exit_stay);
        }
        super.onCreate(bundle);
        bgl.i(this.cYK, "on onCreate...");
        int layoutId = getLayoutId();
        if (layoutId != 0) {
            setContentView(layoutId);
        }
        avr();
        avu();
    }

    protected void avr() {
        this.cvU = (MToolbar) findViewById(bic.i.toolbar);
        if (this.cvU == null && abX() != 0) {
            ViewGroup viewGroup = (ViewGroup) findViewById(R.id.content);
            this.cvU = (MToolbar) LayoutInflater.from(this).inflate(abX(), viewGroup, false);
            MToolbar mToolbar = this.cvU;
            mToolbar.setPadding(0, bhm.fn(this), 0, 0);
            mToolbar.measure(0, 0);
            View childAt = (viewGroup == null || viewGroup.getChildCount() <= 0) ? null : viewGroup.getChildAt(0);
            if (childAt != null && abT()) {
                setMainViewPaddingTop(childAt);
            }
            if (childAt != null && !avs()) {
                ((ViewGroup.MarginLayoutParams) childAt.getLayoutParams()).topMargin = mToolbar.getMeasuredHeight();
            }
            if (viewGroup != null) {
                viewGroup.addView(mToolbar);
            }
        }
        if (this.cvU != null) {
            this.cvU.setTitle(getTitle());
            setSupportActionBar(this.cvU);
            this.cvU.setNavigationOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.-$$Lambda$BaseActivity$dyQNiOaEC4d6r-iU0iummExZPM8
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    BaseActivity.this.cj(view);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void cj(View view) {
        onBackPressed();
    }

    @LayoutRes
    protected int abX() {
        return bic.l.common_toolbar;
    }

    protected void avt() {
        ActionBar supportActionBar = getSupportActionBar();
        if (supportActionBar != null) {
            supportActionBar.hide();
        }
    }

    @Override // com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        bgl.i(this.cYK, "on onDestroy..");
        super.onDestroy();
    }

    @Override // android.app.Activity
    public void setTitle(CharSequence charSequence) {
        super.setTitle(charSequence);
        if (this.cvU != null) {
            this.cvU.setTitle(charSequence);
        }
    }

    public void b(@StringRes int i, View.OnClickListener onClickListener) {
        if (this.cvU != null) {
            this.cvU.setMenuText(i);
            this.cvU.setMenuOnClickListener(onClickListener);
        }
    }

    public void oi(@StringRes int i) {
        b(i, null);
    }

    public void c(@DrawableRes int i, View.OnClickListener onClickListener) {
        if (this.cvU != null) {
            this.cvU.setMenuIcon(i);
            this.cvU.setMenuOnClickListener(onClickListener);
        }
    }

    public void d(@DrawableRes int i, View.OnClickListener onClickListener) {
        if (this.cvU != null) {
            this.cvU.setNavigationIconVisible(true);
            this.cvU.setNavigationIcon(bgo.getDrawable(this, i));
            this.cvU.setNavigationOnClickListener(onClickListener);
        }
    }

    public void eP(boolean z) {
        if (this.cvU != null) {
            this.cvU.setNavigationIconVisible(true);
        }
    }

    public <T extends View> T kf(@IdRes int i) {
        return (T) super.findViewById(i);
    }

    public boolean oj(@IdRes int i) {
        return cg(kf(i));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(View view, View view2) {
        onClick(view);
    }

    public boolean cg(final View view) {
        if (view == null) {
            return false;
        }
        a(view, new View.OnClickListener() { // from class: com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.-$$Lambda$BaseActivity$fzRed5bDmoAOQmxlYiuqXL8xwP0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                BaseActivity.this.c(view, view2);
            }
        });
        return true;
    }

    @SuppressLint({"CheckResult"})
    protected void a(@Nullable final View view, @Nullable final View.OnClickListener onClickListener) {
        if (onClickListener == null || view == null) {
            return;
        }
        Observable.just(view).flatMap(new Function() { // from class: com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.-$$Lambda$BaseActivity$qR29fn00jkmWBKhBweTYkYAZbBY
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                ObservableSource ci;
                ci = BaseActivity.ci((View) obj);
                return ci;
            }
        }).subscribe(new Consumer() { // from class: com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.-$$Lambda$BaseActivity$ITzqwhwESg_VMn0oyHJTmcaWqdE
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                onClickListener.onClick(view);
            }
        }, new Consumer() { // from class: com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                ((Throwable) obj).printStackTrace();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ ObservableSource ci(View view) throws Exception {
        return ahz.af(view).throttleFirst(500L, TimeUnit.MILLISECONDS);
    }

    protected void e(@IdRes int i, @Nullable View.OnClickListener onClickListener) {
        a(findViewById(i), onClickListener);
    }

    public Observable<Object> kg(@IdRes int i) {
        return Observable.just(Integer.valueOf(i)).filter(new Predicate() { // from class: com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.-$$Lambda$BaseActivity$q_inlXM53jH9156zyhLOwgxnwBQ
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean p;
                p = BaseActivity.this.p((Integer) obj);
                return p;
            }
        }).flatMap(new Function() { // from class: com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.-$$Lambda$BaseActivity$2xwCX6xl8JoRvrxUT4WDhiiLMGw
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                ObservableSource o;
                o = BaseActivity.this.o((Integer) obj);
                return o;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean p(Integer num) throws Exception {
        return kf(num.intValue()) != null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ ObservableSource o(Integer num) throws Exception {
        return ahz.af(kf(num.intValue())).throttleFirst(500L, TimeUnit.MILLISECONDS);
    }

    public Observable<Object> aX(View view) {
        return Observable.just(view).filter(new Predicate() { // from class: com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.-$$Lambda$pf0zORs76nEvaOhBIjgWm9MoUFI
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                return bhe.nonNull((View) obj);
            }
        }).flatMap(new Function() { // from class: com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.-$$Lambda$BaseActivity$kPQmMrsQr-2Z17SerXZ34AmdgYI
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                ObservableSource ch;
                ch = BaseActivity.ch((View) obj);
                return ch;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ ObservableSource ch(View view) throws Exception {
        return ahz.af(view).throttleFirst(500L, TimeUnit.MILLISECONDS);
    }

    @Override // android.app.Activity
    public void finish() {
        super.finish();
        if (anw()) {
            overridePendingTransition(bic.a.activity_close_enter_stay, bic.a.activity_close_exit);
        }
    }

    @Override // com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        bgl.i(this.cYK, "on resume...");
        super.onResume();
        bfq.atz().onResume(this);
    }

    @Override // com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        bgl.i(this.cYK, "on pause...");
        super.onPause();
        bfq.atz().onPause(this);
    }

    public void setMainViewPaddingTop(View view) {
        view.setPadding(view.getLeft(), getResources().getDimensionPixelOffset(bic.g.item_line_space), view.getPaddingRight(), view.getPaddingBottom());
        if (view instanceof ViewGroup) {
            ((ViewGroup) view).setClipToPadding(false);
        }
    }
}
