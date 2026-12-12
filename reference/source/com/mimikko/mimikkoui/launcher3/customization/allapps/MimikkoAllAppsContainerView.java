package com.mimikko.mimikkoui.launcher3.customization.allapps;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.util.AttributeSet;
import android.util.Property;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import com.android.launcher3.BaseContainerView;
import com.android.launcher3.BubbleTextView;
import com.android.launcher3.DeleteDropTarget;
import com.android.launcher3.Launcher;
import com.android.launcher3.aa;
import com.android.launcher3.az;
import com.android.launcher3.ba;
import com.android.launcher3.dragndrop.b;
import com.android.launcher3.folder.Folder;
import com.android.launcher3.k;
import com.android.launcher3.l;
import com.android.launcher3.m;
import com.android.launcher3.util.u;
import com.android.launcher3.w;
import com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppRecyclerView;
import com.mimikko.mimikkoui.launcher3.customization.workspace.MimikkoWorkspace;
import def.ayd;
import def.aye;
import def.ayf;
import def.azk;
import def.bhk;
import def.bjm;
import def.bjp;
import def.hl;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.List;
import java.util.Set;

/* loaded from: classes2.dex */
public class MimikkoAllAppsContainerView extends BaseContainerView implements View.OnLongClickListener, l, w, ayd {
    private static final String TAG = "MimikkoAllAppsContainer";
    private static final int cln = 4;
    public static final int clo = 1;
    public static final int clp = 2;
    public static final int clq = 4;
    public static final int clr = 8;
    public static final int clt = 16;
    private static Property<ImageView, Float> clu = new Property<ImageView, Float>(Float.TYPE, "alpha") { // from class: com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppsContainerView.1
        @Override // android.util.Property
        /* renamed from: f, reason: merged with bridge method [inline-methods] */
        public Float get(ImageView imageView) {
            return Float.valueOf(imageView.getAlpha());
        }

        @Override // android.util.Property
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void set(ImageView imageView, Float f) {
            imageView.setAlpha(f.floatValue());
        }
    };
    private LinearLayoutManager NY;
    private int Od;
    private int Oe;
    private int ckw;
    private LinearLayout clA;
    private int clB;
    private Canvas clC;
    private Bitmap clD;
    private Bitmap clE;
    private Bitmap clF;
    private SlideBar clg;
    private c clh;
    private ayf clv;
    private d clw;
    private MimikkoAllAppRecyclerView clx;
    private MimikkoSearchBar cly;
    private ImageView clz;
    private Launcher pD;
    private Paint paint;

    public interface a {
        void av(List<com.mimikko.mimikkoui.launcher3.customization.apphider.b> list);

        void aw(List<com.mimikko.mimikkoui.launcher3.customization.apphider.b> list);

        void b(String str, List<com.mimikko.mimikkoui.launcher3.customization.apphider.b> list);
    }

    @Retention(RetentionPolicy.SOURCE)
    /* loaded from: classes.dex */
    public @interface b {
    }

    @Override // com.android.launcher3.BaseContainerView
    protected void a(int i, int i2, int i3, int i4) {
    }

    @Override // def.he.a
    public void a(View view, aa aaVar, hl.f fVar, hl.f fVar2) {
    }

    @Override // com.android.launcher3.l
    public boolean ip() {
        return true;
    }

    @Override // com.android.launcher3.l
    public boolean iq() {
        return false;
    }

    @Override // def.ayd
    public void setAppListBlurRadius(int i) {
    }

    @Override // def.ayd
    public void setIconsCountPerPage(int i, int i2) {
    }

    public MimikkoAllAppsContainerView(Context context) {
        this(context, null);
    }

    public MimikkoAllAppsContainerView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public MimikkoAllAppsContainerView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.Od = 4;
        this.Oe = 4;
        a(context, attributeSet, i);
    }

    @Override // com.android.launcher3.BaseContainerView
    protected void a(Context context, AttributeSet attributeSet, int i) {
        this.pD = Launcher.S(context);
        this.clh = new c(context);
        this.NY = new LinearLayoutManager(context);
        this.clw = new d(this.pD, this.clh, this.pD, this);
        this.clh.b(this.clw);
        this.clC = new Canvas();
        this.paint = new Paint();
        this.paint.setAntiAlias(true);
        this.paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_OVER));
        this.clB = bhk.gl(getContext());
        this.ckw = bhk.gm(getContext());
    }

    @Override // com.android.launcher3.BaseContainerView, android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.clx = (MimikkoAllAppRecyclerView) findViewById(ba.j.mimikko_all_apps_recyclerview);
        this.clx.setApps(this.clh);
        this.clx.setLayoutManager(this.NY);
        this.clx.setAdapter(this.clw);
        this.clx.setHasFixedSize(true);
        this.clx.setItemAnimator(null);
        this.clx.a(this.clw);
        this.clg = (SlideBar) findViewById(ba.j.slide_bar);
        this.clx.setSlideBar(this.clg);
        this.cly = (MimikkoSearchBar) findViewById(ba.j.mimikko_search_bar);
        this.cly.a(this.clh, this.clx);
        this.clz = (ImageView) findViewById(ba.j.mimikko_all_apps_blur_bg);
        this.clz.setVisibility(4);
        this.clA = (LinearLayout) findViewById(ba.j.app_list_container_bg);
        this.clv = new ayf(this, (com.mimikko.mimikkoui.launcher3.customization.a) Launcher.S(getContext()));
        ajh();
        this.clx.setOnScrollEventListener(new MimikkoAllAppRecyclerView.a() { // from class: com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppsContainerView.2
            @Override // com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppRecyclerView.a
            public void a(RecyclerView recyclerView, int i) {
                if (i != 0 || ((d) recyclerView.getAdapter()).ajp()) {
                    return;
                }
                azk.a(MimikkoAllAppsContainerView.this.getContext(), MimikkoAllAppsContainerView.this.clg);
            }

            @Override // com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppRecyclerView.a
            public void b(boolean z, float f) {
                if (z) {
                    return;
                }
                azk.b(MimikkoAllAppsContainerView.this.getContext(), MimikkoAllAppsContainerView.this.cly.findViewById(ba.j.batch_add_icon));
            }
        });
    }

    @Override // com.android.launcher3.BaseContainerView, android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        bjm.d(TAG, "onAttachedToWindow...hashCode=" + hashCode());
        super.onAttachedToWindow();
        this.clv.ajF();
        e.ajr().a(this);
    }

    @Override // com.android.launcher3.BaseContainerView, android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        bjm.d(TAG, "onDetachedFromWindow..." + hashCode());
        super.onDetachedFromWindow();
        this.clv.onDetachedFromWindow();
        e.ajr().ajs();
    }

    @Override // com.android.launcher3.BaseContainerView
    protected void a(boolean z, int i, int i2, int i3, int i4) {
        View touchDelegateTargetView = getTouchDelegateTargetView();
        if (touchDelegateTargetView != null) {
            this.ro.setBounds(touchDelegateTargetView.getLeft() - rl.left, touchDelegateTargetView.getTop() - rl.top, touchDelegateTargetView.getRight() + rl.right, touchDelegateTargetView.getBottom() + rl.bottom);
        }
    }

    @Override // android.widget.FrameLayout, android.view.View
    protected void onMeasure(int i, int i2) {
        this.pD.gT().ia();
        this.clh.A(this.Od, this.Oe);
        this.clw.aK(this.Od);
        this.clx.setNumAppsPerRow(this.pD.gT(), this.Od);
        super.onMeasure(i, i2);
    }

    @Override // android.view.View.OnLongClickListener
    public boolean onLongClick(final View view) {
        if (!this.cly.ajw() || !this.pD.jM() || this.pD.jt().mV() || !this.pD.je() || this.pD.jC().isDragging()) {
            return false;
        }
        final com.android.launcher3.dragndrop.b jC = this.pD.jC();
        jC.a(new b.a() { // from class: com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppsContainerView.3
            @Override // com.android.launcher3.dragndrop.b.a
            public void a(m.a aVar, com.android.launcher3.dragndrop.d dVar) {
                view.setVisibility(4);
            }

            @Override // com.android.launcher3.dragndrop.b.a
            public void hk() {
                view.setVisibility(0);
                jC.b(this);
            }
        });
        this.pD.jt().a(view, this, new com.android.launcher3.dragndrop.d());
        return false;
    }

    @Override // com.android.launcher3.l
    public void a(View view, m.a aVar, boolean z, boolean z2) {
        if (z || !z2 || (view != this.pD.jt() && !(view instanceof DeleteDropTarget) && !(view instanceof Folder))) {
            this.pD.a(true, 500, (Runnable) null);
        }
        this.pD.ae(false);
        if (z2) {
            return;
        }
        aVar.wq = false;
    }

    @Override // com.android.launcher3.l
    public float getIntrinsicIconScaleFactor() {
        k gT = this.pD.gT();
        return gT.wa / gT.vy;
    }

    @Override // com.android.launcher3.BaseContainerView
    public View getTouchDelegateTargetView() {
        return this.clx;
    }

    @Override // com.android.launcher3.w
    public void setInsets(Rect rect) {
        k gT = this.pD.gT();
        this.clx.setPadding(this.clx.getPaddingLeft(), this.clx.getPaddingTop(), this.clx.getPaddingRight(), rect.bottom);
        if (gT.ih()) {
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) getLayoutParams();
            marginLayoutParams.leftMargin = rect.left;
            marginLayoutParams.topMargin = rect.top;
            marginLayoutParams.rightMargin = rect.right;
            setLayoutParams(marginLayoutParams);
            return;
        }
        this.cly.setPadding(this.cly.getPaddingLeft(), rect.top, this.cly.getPaddingRight(), this.cly.getPaddingBottom());
    }

    @Override // def.ayd
    public void setAppListMode(int i) {
        this.clw.lh(i);
    }

    public void setApps(List<com.android.launcher3.e> list) {
        this.clh.setApps(list);
    }

    public void l(List<com.android.launcher3.e> list) {
        this.clh.l(list);
        this.cly.ot();
    }

    public void setPredictedApps(List<com.android.launcher3.util.c<com.android.launcher3.e>> list) {
        this.clh.setPredictedApps(list);
    }

    public void k(List<com.android.launcher3.e> list) {
        this.clh.k(list);
        this.cly.ot();
    }

    public void b(az azVar) {
        int childCount = this.clx.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = this.clx.getChildAt(i);
            if ((childAt instanceof BubbleTextView) && childAt.getTag() == azVar) {
                ((BubbleTextView) childAt).N(azVar.level);
            }
        }
    }

    public void c(Set<u> set) {
        u uVar = new u(null, null);
        int childCount = this.clx.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = ((ViewGroup) this.clx.getChildAt(i)).getChildAt(0);
            if ((childAt instanceof BubbleTextView) && (childAt.getTag() instanceof aa)) {
                aa aaVar = (aa) childAt.getTag();
                if (uVar.v(aaVar) && set.contains(uVar)) {
                    ((BubbleTextView) childAt).a(aaVar, true);
                }
            }
        }
    }

    private Bitmap getCurrentLauncherBackground() {
        if (e.ajr().aju() == 0) {
            return null;
        }
        int avq = (int) (this.clB * bjp.avq());
        int avq2 = (int) (this.ckw * bjp.avq());
        ajg();
        this.clD = Bitmap.createBitmap(avq, avq2, Bitmap.Config.ARGB_8888);
        this.clE = Bitmap.createBitmap(avq, avq2, Bitmap.Config.ARGB_8888);
        return bjp.a(this.clC, this.paint, this.clE, this.clD, this.pD, avq, avq2, ((MimikkoWorkspace) this.pD.jt()).getCurrentX(), e.ajr().aju());
    }

    public void reset() {
        this.clx.nR();
        this.cly.reset();
    }

    public void getCurrentLauncherBackgroundWithoutSelf() {
        this.clF = getCurrentLauncherBackground();
    }

    public void setBlurBitmap(Bitmap bitmap) {
        this.clF = bitmap;
    }

    public View getAppListContainer() {
        return this.clA;
    }

    public View getBlurBackgroundView() {
        return this.clz;
    }

    public Animator dJ(boolean z) {
        ObjectAnimator ofFloat = ObjectAnimator.ofFloat(this.clz, clu, z ? 0.0f : 1.0f, z ? 1.0f : 0.0f);
        if (z) {
            ofFloat.addListener(new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppsContainerView.4
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationStart(Animator animator) {
                    Bitmap bitmap = MimikkoAllAppsContainerView.this.clF;
                    if (bitmap == null) {
                        MimikkoAllAppsContainerView.this.clz.setBackground(null);
                        return;
                    }
                    BitmapDrawable bitmapDrawable = new BitmapDrawable(MimikkoAllAppsContainerView.this.getResources(), bitmap);
                    MimikkoAllAppsContainerView.this.clz.setAlpha(0.0f);
                    MimikkoAllAppsContainerView.this.clz.setVisibility(0);
                    MimikkoAllAppsContainerView.this.clz.setBackground(null);
                    MimikkoAllAppsContainerView.this.clz.setBackground(bitmapDrawable);
                }

                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    MimikkoAllAppsContainerView.this.clF = null;
                }
            });
        } else {
            ofFloat.addListener(new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppsContainerView.5
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    MimikkoAllAppsContainerView.this.ajf();
                }
            });
        }
        return ofFloat;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void ajf() {
        this.clz.setVisibility(4);
        ajg();
        if (this.clz.getBackground() != null) {
            this.clz.getBackground().setCallback(null);
        }
        this.clz.setBackground(null);
    }

    private void ajg() {
        if (this.clD != null) {
            this.clD.recycle();
            this.clD = null;
        }
        if (this.clE != null) {
            this.clE.recycle();
            this.clE = null;
        }
    }

    @Override // def.ayd
    public aye getSearchBar() {
        return this.cly;
    }

    public void setAppListSelectedCallback(a aVar) {
        this.clv.setAppListSelectedCallback(aVar);
    }

    @Override // def.ayd
    public List<com.mimikko.mimikkoui.launcher3.customization.apphider.b> getSelectedInfos() {
        return this.clw.ajn();
    }

    @Override // def.ayd
    public String getNewFolderTitle() {
        return this.cly.getNewFolderTitle();
    }

    @Override // def.ayd
    public void setColumnsPerRow(int i) {
        this.Od = i;
        this.Oe = i;
        requestLayout();
    }

    @Override // def.ayd
    public void setIconsCountPerPage(int i) {
        requestLayout();
        this.clw.notifyDataSetChanged();
    }

    @Override // def.ayd
    public void setAppListBackgroundColor(int i) {
        this.clz.setBackgroundColor(i);
        this.clF = null;
    }

    @Override // def.ayd
    public int getRecyclerViewHeight() {
        return this.clx.getMeasuredHeight();
    }

    @Override // def.ayd
    public void setAppListIconTextColor(int i) {
        this.clw.setTitleColor(i);
        this.clw.notifyDataSetChanged();
    }

    @Override // def.ayd
    public void setAppListTextSize(int i) {
        this.clw.li(i);
        this.clw.notifyDataSetChanged();
    }

    private void ajh() {
        this.clw.setTitleColor(e.ajr().getAppListIconTextColor());
        if (e.ajr().aju() == 0) {
            this.clz.setBackgroundColor(e.ajr().getAppListBackgroundColor());
        }
    }

    public void aji() {
        this.clw.notifyDataSetChanged();
    }

    @Override // def.ayd
    public k getProfile() {
        return this.pD.gT();
    }
}
