package com.mimikko.mimikkoui.launcher3.customization.apphider;

import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.Drawable;
import android.support.v4.content.ContextCompat;
import android.support.v7.widget.DividerItemDecoration;
import android.support.v7.widget.RecyclerView;
import android.support.v7.widget.SimpleItemAnimator;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Toast;
import com.android.launcher3.ad;
import com.android.launcher3.ba;
import com.android.launcher3.compat.i;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.yanzhenjie.recyclerview.swipe.SwipeItemClickListener;
import com.yanzhenjie.recyclerview.swipe.SwipeMenu;
import com.yanzhenjie.recyclerview.swipe.SwipeMenuBridge;
import com.yanzhenjie.recyclerview.swipe.SwipeMenuCreator;
import com.yanzhenjie.recyclerview.swipe.SwipeMenuItem;
import com.yanzhenjie.recyclerview.swipe.SwipeMenuItemClickListener;
import com.yanzhenjie.recyclerview.swipe.SwipeMenuRecyclerView;
import def.atf;
import def.bhk;
import def.bik;
import def.biy;
import def.bja;
import def.bjm;
import def.ff;
import java.util.ArrayList;
import java.util.List;

@ff(path = "/apphider/main")
/* loaded from: classes2.dex */
public class AppHiderActivity extends BaseSkinActivity {
    private static final String TAG = "AppHiderActivity";
    private SwipeMenuRecyclerView cno;
    private a cnp;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return ba.m.activity_app_hider;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void ajP() {
        biy biyVar = (biy) bja.auY().avi();
        if (biyVar == null) {
            return;
        }
        biyVar.a(new biy.a() { // from class: com.mimikko.mimikkoui.launcher3.customization.apphider.-$$Lambda$AppHiderActivity$lmzUr0OSYhosFrlENad6ZOhv-rM
            @Override // def.biy.a
            public final View createView(Context context, String str, AttributeSet attributeSet) {
                View a2;
                a2 = AppHiderActivity.a(context, str, attributeSet);
                return a2;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ View a(Context context, String str, AttributeSet attributeSet) {
        if (str.equals("com.yanzhenjie.recyclerview.swipe.SwipeMenuRecyclerView")) {
            return new SkinSwipeMenuRecyclerView(context, attributeSet, 0);
        }
        return null;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        eP(true);
        this.cno = (SwipeMenuRecyclerView) kf(ba.j.list);
        DividerItemDecoration dividerItemDecoration = new DividerItemDecoration(this, 1);
        Drawable drawable = ContextCompat.getDrawable(this, ba.h.preference_divider);
        if (drawable != null) {
            dividerItemDecoration.setDrawable(drawable);
        }
        this.cno.addItemDecoration(dividerItemDecoration);
        this.cno.setSwipeMenuCreator(new SwipeMenuCreator() { // from class: com.mimikko.mimikkoui.launcher3.customization.apphider.-$$Lambda$AppHiderActivity$53SkyMFqOKEapAoPut67FnyLX9c
            @Override // com.yanzhenjie.recyclerview.swipe.SwipeMenuCreator
            public final void onCreateMenu(SwipeMenu swipeMenu, SwipeMenu swipeMenu2, int i) {
                AppHiderActivity.this.a(swipeMenu, swipeMenu2, i);
            }
        });
        c(ba.h.ic_add_white_20dp, new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.apphider.-$$Lambda$AppHiderActivity$rx_PkdAO2SMoKpItG_K4M3mSwDM
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AppHiderActivity.this.bn(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(SwipeMenu swipeMenu, SwipeMenu swipeMenu2, int i) {
        swipeMenu2.addMenuItem(ajQ());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bn(View view) {
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bIg, (Object) 8);
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bIj, (Object) false);
        finish();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        final List<b> aiA = ad.T(getApplicationContext()).kx().alw().aiA();
        this.cno.setSwipeItemClickListener(new SwipeItemClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.apphider.-$$Lambda$AppHiderActivity$gOTXwp__3ffoX1WX47nvzUOYGck
            @Override // com.yanzhenjie.recyclerview.swipe.SwipeItemClickListener
            public final void onItemClick(View view, int i) {
                AppHiderActivity.this.a(aiA, view, i);
            }
        });
        this.cno.setSwipeMenuItemClickListener(new SwipeMenuItemClickListener() { // from class: com.mimikko.mimikkoui.launcher3.customization.apphider.-$$Lambda$AppHiderActivity$99QyQVgzVO6Y_XU5sss9_sskPuo
            @Override // com.yanzhenjie.recyclerview.swipe.SwipeMenuItemClickListener
            public final void onItemClick(SwipeMenuBridge swipeMenuBridge) {
                AppHiderActivity.this.a(aiA, swipeMenuBridge);
            }
        });
        ((SimpleItemAnimator) this.cno.getItemAnimator()).setSupportsChangeAnimations(false);
        this.cnp = new a(this, aiA);
        this.cno.setAdapter(this.cnp);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(List list, View view, int i) {
        if (i < 0 || i >= list.size()) {
            return;
        }
        b((b) list.get(i));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(List list, SwipeMenuBridge swipeMenuBridge) {
        swipeMenuBridge.closeMenu();
        int adapterPosition = swipeMenuBridge.getAdapterPosition();
        if (adapterPosition < 0 || adapterPosition >= list.size()) {
            return;
        }
        b bVar = (b) list.get(adapterPosition);
        this.cnp.remove(adapterPosition);
        ad.T(getApplicationContext()).kx().a(bVar);
    }

    private void b(b bVar) {
        if (bVar == null || bVar.getComponentName() == null) {
            bjm.d(TAG, "startActivitySafely appInfo=" + bVar);
            return;
        }
        Intent flags = new Intent("android.intent.action.MAIN").addCategory("android.intent.category.LAUNCHER").setComponent(bVar.getComponentName()).setFlags(270532608);
        try {
            if (bVar.getUser() != null) {
                i.an(this).a(flags.getComponent(), bVar.getUser(), flags.getSourceBounds(), null);
            } else {
                startActivity(flags);
            }
            gq(bVar.getComponentName().getPackageName());
        } catch (Exception unused) {
            Toast.makeText(this, ba.q.activity_not_found, 0).show();
        }
    }

    private SwipeMenuItem ajQ() {
        SwipeMenuItem swipeMenuItem = new SwipeMenuItem(this);
        swipeMenuItem.setBackgroundColor(-48060);
        swipeMenuItem.setText(ba.q.app_hider_app_delete);
        swipeMenuItem.setTextSize(13);
        swipeMenuItem.setTextColor(-1);
        swipeMenuItem.setHeight(-1);
        swipeMenuItem.setWidth(getResources().getDimensionPixelSize(ba.g.app_hider_slide_menu_width));
        return swipeMenuItem;
    }

    public void az(List<b> list) {
        this.cnp.setNewData(list);
    }

    public void gq(String str) {
        if (com.mimikko.mimikkoui.servant_library.utils.b.isAppSilent()) {
            return;
        }
        com.mimikko.mimikkoui.servant_library.utils.b.Q(this, str);
    }

    class a extends RecyclerView.Adapter<bik> {
        int clB;
        List<b> mData = new ArrayList();

        public a(Context context, List<b> list) {
            this.mData.addAll(list);
            this.clB = bhk.gl(context);
        }

        public void setNewData(List<b> list) {
            this.mData.clear();
            this.mData.addAll(list);
            notifyDataSetChanged();
        }

        @Override // android.support.v7.widget.RecyclerView.Adapter
        /* renamed from: h, reason: merged with bridge method [inline-methods] */
        public bik onCreateViewHolder(ViewGroup viewGroup, int i) {
            View inflate = LayoutInflater.from(viewGroup.getContext()).inflate(ba.m.item_app_hider, viewGroup, false);
            ViewGroup.LayoutParams layoutParams = inflate.getLayoutParams();
            layoutParams.width = this.clB;
            inflate.setLayoutParams(layoutParams);
            return new bik(inflate);
        }

        @Override // android.support.v7.widget.RecyclerView.Adapter
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void onBindViewHolder(bik bikVar, int i) {
            b bVar = this.mData.get(i);
            bikVar.a(ba.j.app_image, bVar.getIconBitmap()).c(ba.j.app_name, bVar.getTitle());
        }

        @Override // android.support.v7.widget.RecyclerView.Adapter
        public int getItemCount() {
            return this.mData.size();
        }

        public void remove(int i) {
            this.mData.remove(i);
            notifyItemRemoved(i);
            if (this.mData.size() == 0) {
                notifyDataSetChanged();
            }
            notifyItemRangeChanged(i, this.mData.size() - i);
        }
    }
}
