package com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu;

import android.content.Context;
import android.content.res.Resources;
import android.support.annotation.NonNull;
import android.support.v7.widget.RecyclerView;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import com.android.launcher3.ba;
import com.daimajia.swipe.SwipeLayout;
import def.bgl;
import def.wu;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: QuickMenuAdapter.java */
/* loaded from: classes2.dex */
public class a extends wu<d> implements SwipeLayout.f {
    public static final int cou = 6;
    private c coA;
    private InterfaceC0061a cov;
    private boolean cox;
    private b coz;
    private Context mContext;
    private ArrayList<com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.c> ciH = new ArrayList<>();
    private boolean cow = false;
    private List<String> coy = new ArrayList();

    /* compiled from: QuickMenuAdapter.java */
    /* renamed from: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.a$a, reason: collision with other inner class name */
    public interface InterfaceC0061a {
        void a(View view, com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.c cVar);
    }

    /* compiled from: QuickMenuAdapter.java */
    public interface b {
        void k(ViewGroup viewGroup);
    }

    /* compiled from: QuickMenuAdapter.java */
    public interface c {
        void k(ViewGroup viewGroup);

        void l(ViewGroup viewGroup);
    }

    @Override // com.daimajia.swipe.SwipeLayout.f
    public void a(SwipeLayout swipeLayout, float f, float f2) {
    }

    @Override // com.daimajia.swipe.SwipeLayout.f
    public void a(SwipeLayout swipeLayout, int i, int i2) {
    }

    @Override // com.daimajia.swipe.SwipeLayout.f
    public void c(SwipeLayout swipeLayout) {
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemCount() {
        return 6;
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public long getItemId(int i) {
        return i;
    }

    public a(Context context) {
        this.mContext = context;
        setHasStableIds(true);
    }

    public void setData(@NonNull List<com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.c> list) {
        this.ciH.clear();
        this.ciH.addAll(list);
        notifyDataSetChanged();
    }

    @NonNull
    public List<com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.c> getData() {
        return this.ciH;
    }

    public void dM(boolean z) {
        this.cow = z;
        for (SwipeLayout swipeLayout : Ge()) {
            swipeLayout.setSwipeEnabled(!z);
            swipeLayout.findViewById(ba.j.label).setVisibility(z ? 4 : 0);
        }
    }

    public InterfaceC0061a akr() {
        return this.cov;
    }

    public void a(InterfaceC0061a interfaceC0061a) {
        this.cov = interfaceC0061a;
    }

    public void a(int i, com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.c cVar) {
        if (i < 0 || i >= this.ciH.size()) {
            return;
        }
        this.ciH.set(i, cVar);
        this.coy.clear();
        Iterator<com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.c> it = this.ciH.iterator();
        while (it.hasNext()) {
            this.coy.add(it.next().id);
        }
        notifyDataSetChanged();
        f.akI().c(this.mContext, this.coy);
    }

    @Override // def.wu, android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: j, reason: merged with bridge method [inline-methods] */
    public d onCreateViewHolder(ViewGroup viewGroup, int i) {
        View inflate = LayoutInflater.from(viewGroup.getContext()).inflate(ba.m.item_quick_menu_icon, viewGroup, false);
        Resources resources = viewGroup.getResources();
        d dVar = new d(inflate);
        ViewGroup.LayoutParams layoutParams = dVar.Ua.getLayoutParams();
        int dimensionPixelOffset = resources.getDimensionPixelOffset(this.cox ? ba.g.quick_menu_item_image_preview_size : ba.g.quick_menu_item_image_size);
        layoutParams.width = dimensionPixelOffset;
        layoutParams.height = dimensionPixelOffset;
        int dimensionPixelOffset2 = resources.getDimensionPixelOffset(this.cox ? ba.g.quick_menu_item_preview_padding_size : ba.g.quick_menu_item_padding_size);
        dVar.coC.setPadding(dVar.coC.getPaddingLeft(), dimensionPixelOffset2, dVar.coC.getPaddingRight(), dimensionPixelOffset2);
        dVar.coB.a(new SwipeLayout.d() { // from class: com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.-$$Lambda$a$H6djuHEGgRFc5Yc6y0Ih6Ln-UXI
            @Override // com.daimajia.swipe.SwipeLayout.d
            public final boolean shouldDenySwipe(MotionEvent motionEvent) {
                boolean A;
                A = a.this.A(motionEvent);
                return A;
            }
        });
        bgl.d("QuickMenuAdapter", "onCreateViewHolder: mIsPreview=" + this.cox);
        return dVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean A(MotionEvent motionEvent) {
        return this.cox;
    }

    @Override // def.wu, android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onBindViewHolder(d dVar, int i) {
        com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.c lz = lz(i);
        if (lz != null) {
            dVar.Ua.setImageResource(lz.iconResId);
            dVar.coD.setText(lz.label);
        }
        this.aPB.h(dVar.coB, i);
    }

    @Override // def.wz
    public int ew(int i) {
        return ba.j.swipe;
    }

    public com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.c lz(int i) {
        if (i < 0 || i >= this.ciH.size()) {
            return null;
        }
        return this.ciH.get(i);
    }

    public int a(com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.c cVar) {
        return this.ciH.indexOf(cVar);
    }

    @Override // com.daimajia.swipe.SwipeLayout.f
    public void a(SwipeLayout swipeLayout) {
        swipeLayout.findViewById(ba.j.exchange).setVisibility(0);
    }

    @Override // com.daimajia.swipe.SwipeLayout.f
    public void b(SwipeLayout swipeLayout) {
        if (this.coz != null) {
            this.coz.k(swipeLayout);
        }
        if (this.coA != null) {
            this.coA.k(swipeLayout);
        }
    }

    @Override // com.daimajia.swipe.SwipeLayout.f
    public void d(SwipeLayout swipeLayout) {
        swipeLayout.findViewById(ba.j.exchange).setVisibility(8);
        if (this.coA != null) {
            this.coA.l(swipeLayout);
        }
    }

    public void setItemOperateCallback(b bVar) {
        this.coz = bVar;
    }

    public void a(c cVar) {
        this.coA = cVar;
    }

    public void setPreviewState(boolean z) {
        this.cox = z;
    }

    /* compiled from: QuickMenuAdapter.java */
    class d extends RecyclerView.ViewHolder implements View.OnClickListener {
        ImageView Ua;
        SwipeLayout coB;
        ViewGroup coC;
        TextView coD;

        public d(View view) {
            super(view);
            this.coB = (SwipeLayout) view.findViewById(ba.j.swipe);
            this.coC = (ViewGroup) view.findViewById(ba.j.surface);
            this.Ua = (ImageView) view.findViewById(ba.j.image);
            this.coD = (TextView) view.findViewById(ba.j.label);
            this.coB.a(a.this);
            view.findViewById(ba.j.surface).setOnClickListener(this);
            view.findViewById(ba.j.exchange).setOnClickListener(this);
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.quickmenu.c lz;
            int id = view.getId();
            int layoutPosition = getLayoutPosition();
            if (a.this.cox) {
                return;
            }
            if (id == ba.j.surface) {
                if (a.this.cow || this.coB.getOpenStatus() != SwipeLayout.Status.Close || (lz = a.this.lz(layoutPosition)) == null) {
                    return;
                }
                com.mimikko.mimikkoui.launcher3.customization.gesture.drawer.menubase.a.a(a.this.mContext, view, lz.path, lz.packageName, lz.className, lz.label);
                return;
            }
            if (id == ba.j.exchange) {
                a.this.Gc();
                if (a.this.cov != null) {
                    a.this.cov.a(this.coB, a.this.lz(layoutPosition));
                }
            }
        }
    }
}
