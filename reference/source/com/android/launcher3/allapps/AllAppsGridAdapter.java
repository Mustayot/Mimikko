package com.android.launcher3.allapps;

import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.support.animation.DynamicAnimation;
import android.support.animation.SpringAnimation;
import android.support.v4.view.accessibility.AccessibilityEventCompat;
import android.support.v4.view.accessibility.AccessibilityNodeInfoCompat;
import android.support.v4.view.accessibility.AccessibilityRecordCompat;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import android.widget.TextView;
import com.android.launcher3.BubbleTextView;
import com.android.launcher3.Launcher;
import com.android.launcher3.aa;
import com.android.launcher3.allapps.e;
import com.android.launcher3.ba;
import com.android.launcher3.bf;
import com.android.launcher3.discovery.AppDiscoveryItemView;
import com.android.launcher3.util.t;
import def.gr;
import java.util.List;

/* loaded from: classes.dex */
public class AllAppsGridAdapter extends RecyclerView.Adapter<d> {
    public static final int OA = 32;
    public static final int OB = 64;
    public static final int OC = 128;
    public static final int OD = 256;
    public static final int OE = 96;
    public static final int OG = 6;
    public static final int OH = 262;
    public static final int OI = 70;
    public static final int Ow = 2;
    public static final int Ox = 4;
    public static final int Oy = 8;
    public static final int Oz = 16;
    public static final String TAG = "AppsGridAdapter";
    private final e NW;
    private final GridLayoutManager OJ;
    private final c OK;
    private final View.OnClickListener OL;
    private final View.OnLongClickListener OM;
    private int OO;
    private b OP;
    private View.OnFocusChangeListener OQ;
    private String OT;
    private Intent OU;
    private gr<d> Of;
    private final LayoutInflater mLayoutInflater;
    private final Launcher pD;

    public interface b {
        void a(d dVar);
    }

    public static boolean x(int i, int i2) {
        return (i & i2) != 0;
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: d, reason: merged with bridge method [inline-methods] */
    public boolean onFailedToRecycleView(d dVar) {
        return true;
    }

    public static class d extends RecyclerView.ViewHolder {
        public d(View view) {
            super(view);
        }
    }

    public class AppsGridLayoutManager extends GridLayoutManager {
        public AppsGridLayoutManager(Context context) {
            super(context, 1, 1, false);
        }

        @Override // android.support.v7.widget.LinearLayoutManager, android.support.v7.widget.RecyclerView.LayoutManager
        public void onInitializeAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
            super.onInitializeAccessibilityEvent(accessibilityEvent);
            AccessibilityRecordCompat asRecord = AccessibilityEventCompat.asRecord(accessibilityEvent);
            asRecord.setItemCount(AllAppsGridAdapter.this.NW.oh());
            asRecord.setFromIndex(Math.max(0, asRecord.getFromIndex() - aL(asRecord.getFromIndex())));
            asRecord.setToIndex(Math.max(0, asRecord.getToIndex() - aL(asRecord.getToIndex())));
        }

        @Override // android.support.v7.widget.GridLayoutManager, android.support.v7.widget.RecyclerView.LayoutManager
        public int getRowCountForAccessibility(RecyclerView.Recycler recycler, RecyclerView.State state) {
            return super.getRowCountForAccessibility(recycler, state) - aL(AllAppsGridAdapter.this.NW.of().size() - 1);
        }

        @Override // android.support.v7.widget.GridLayoutManager, android.support.v7.widget.RecyclerView.LayoutManager
        public void onInitializeAccessibilityNodeInfoForItem(RecyclerView.Recycler recycler, RecyclerView.State state, View view, AccessibilityNodeInfoCompat accessibilityNodeInfoCompat) {
            super.onInitializeAccessibilityNodeInfoForItem(recycler, state, view, accessibilityNodeInfoCompat);
            ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
            AccessibilityNodeInfoCompat.CollectionItemInfoCompat collectionItemInfo = accessibilityNodeInfoCompat.getCollectionItemInfo();
            if (!(layoutParams instanceof GridLayoutManager.LayoutParams) || collectionItemInfo == null) {
                return;
            }
            accessibilityNodeInfoCompat.setCollectionItemInfo(AccessibilityNodeInfoCompat.CollectionItemInfoCompat.obtain(collectionItemInfo.getRowIndex() - aL(((GridLayoutManager.LayoutParams) layoutParams).getViewAdapterPosition()), collectionItemInfo.getRowSpan(), collectionItemInfo.getColumnIndex(), collectionItemInfo.getColumnSpan(), collectionItemInfo.isHeading(), collectionItemInfo.isSelected()));
        }

        private int aL(int i) {
            List<e.a> of = AllAppsGridAdapter.this.NW.of();
            int max = Math.max(i, AllAppsGridAdapter.this.NW.of().size() - 1);
            int i2 = 0;
            for (int i3 = 0; i3 <= max; i3++) {
                if (!AllAppsGridAdapter.x(of.get(i3).Qq, AllAppsGridAdapter.OH)) {
                    i2++;
                }
            }
            return i2;
        }
    }

    public class c extends GridLayoutManager.SpanSizeLookup {
        public c() {
            setSpanIndexCacheEnabled(true);
        }

        @Override // android.support.v7.widget.GridLayoutManager.SpanSizeLookup
        public int getSpanSize(int i) {
            if (AllAppsGridAdapter.aJ(AllAppsGridAdapter.this.NW.of().get(i).Qq)) {
                return 1;
            }
            return AllAppsGridAdapter.this.OO;
        }
    }

    public AllAppsGridAdapter(Launcher launcher, e eVar, View.OnClickListener onClickListener, View.OnLongClickListener onLongClickListener) {
        Resources resources = launcher.getResources();
        this.pD = launcher;
        this.NW = eVar;
        this.OT = resources.getString(ba.q.all_apps_loading_message);
        this.OK = new c();
        this.OJ = new AppsGridLayoutManager(launcher);
        this.OJ.setSpanSizeLookup(this.OK);
        this.mLayoutInflater = LayoutInflater.from(launcher);
        this.OL = onClickListener;
        this.OM = onLongClickListener;
        this.Of = new gr<>(0, new a());
    }

    public gr getSpringAnimationHandler() {
        return this.Of;
    }

    public static boolean aI(int i) {
        return x(i, 96);
    }

    public static boolean aJ(int i) {
        return x(i, 6);
    }

    public void aK(int i) {
        this.OO = i;
        this.OJ.setSpanCount(i);
    }

    public int nP() {
        return this.OO;
    }

    public void a(View.OnFocusChangeListener onFocusChangeListener) {
        this.OQ = onFocusChangeListener;
    }

    public void aE(String str) {
        this.OT = this.pD.getResources().getString(ba.q.all_apps_no_search_results, str);
        this.OU = t.q(this.pD, str);
    }

    public void a(b bVar) {
        this.OP = bVar;
    }

    public GridLayoutManager nQ() {
        return this.OJ;
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public d onCreateViewHolder(ViewGroup viewGroup, int i) {
        if (i == 2 || i == 4) {
            BubbleTextView bubbleTextView = (BubbleTextView) this.mLayoutInflater.inflate(ba.m.all_apps_icon, viewGroup, false);
            bubbleTextView.setOnClickListener(this.OL);
            bubbleTextView.setOnLongClickListener(this.OM);
            bubbleTextView.setLongPressTimeout(ViewConfiguration.getLongPressTimeout());
            bubbleTextView.setOnFocusChangeListener(this.OQ);
            bubbleTextView.getLayoutParams().height = this.pD.gT().vW;
            return new d(bubbleTextView);
        }
        if (i == 8) {
            return new d(this.mLayoutInflater.inflate(ba.m.all_apps_empty_search, viewGroup, false));
        }
        if (i == 16) {
            View inflate = this.mLayoutInflater.inflate(ba.m.all_apps_search_market, viewGroup, false);
            inflate.setOnClickListener(new View.OnClickListener() { // from class: com.android.launcher3.allapps.AllAppsGridAdapter.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    AllAppsGridAdapter.this.pD.a(view, AllAppsGridAdapter.this.OU, (aa) null);
                }
            });
            return new d(inflate);
        }
        if (i == 32 || i == 64) {
            return new d(this.mLayoutInflater.inflate(ba.m.all_apps_divider, viewGroup, false));
        }
        if (i == 128) {
            return new d(this.mLayoutInflater.inflate(ba.m.all_apps_discovery_loading_divider, viewGroup, false));
        }
        if (i == 256) {
            AppDiscoveryItemView appDiscoveryItemView = (AppDiscoveryItemView) this.mLayoutInflater.inflate(ba.m.all_apps_discovery_item, viewGroup, false);
            appDiscoveryItemView.a(this.OL, this.pD.gU(), this.OM);
            return new d(appDiscoveryItemView);
        }
        throw new RuntimeException("Unexpected view type");
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onBindViewHolder(d dVar, int i) {
        int itemViewType = dVar.getItemViewType();
        if (itemViewType == 2 || itemViewType == 4) {
            ((BubbleTextView) dVar.itemView).b(this.NW.of().get(i).Qu);
        } else {
            if (itemViewType == 8) {
                TextView textView = (TextView) dVar.itemView;
                textView.setText(this.OT);
                textView.setGravity(this.NW.oj() ? 17 : 8388627);
            } else if (itemViewType == 16) {
                TextView textView2 = (TextView) dVar.itemView;
                if (this.OU != null) {
                    textView2.setVisibility(0);
                } else {
                    textView2.setVisibility(8);
                }
            } else if (itemViewType == 128) {
                int i2 = this.NW.or() ? 0 : 8;
                int i3 = this.NW.or() ? 8 : 0;
                dVar.itemView.findViewById(ba.j.loadingProgressBar).setVisibility(i2);
                dVar.itemView.findViewById(ba.j.loadedDivider).setVisibility(i3);
            } else if (itemViewType == 256) {
                ((AppDiscoveryItemView) dVar.itemView).a((com.android.launcher3.discovery.a) this.NW.of().get(i).Qu);
            }
        }
        if (this.OP != null) {
            this.OP.a(dVar);
        }
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public void onViewAttachedToWindow(d dVar) {
        if (x(dVar.getItemViewType(), 70)) {
            this.Of.a(dVar.itemView, (View) dVar);
        }
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: c, reason: merged with bridge method [inline-methods] */
    public void onViewDetachedFromWindow(d dVar) {
        if (x(dVar.getItemViewType(), 70)) {
            this.Of.remove(dVar.itemView);
        }
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.NW.of().size();
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemViewType(int i) {
        return this.NW.of().get(i).Qq;
    }

    private class a implements gr.a<d> {
        private static final float OW = 100.0f;
        private static final float OX = -100.0f;
        private static final float OY = 0.55f;
        private static final float OZ = 580.0f;
        private static final float Pa = 900.0f;
        private static final float Pb = 50.0f;

        private int d(int i, int i2, int i3) {
            if (i < i2) {
                return i;
            }
            return (i + (i3 - i2)) - (i2 == 0 ? 0 : 1);
        }

        private a() {
        }

        @Override // def.gr.a
        /* renamed from: e, reason: merged with bridge method [inline-methods] */
        public SpringAnimation q(d dVar) {
            return gr.a(dVar.itemView, DynamicAnimation.TRANSLATION_Y, 0.0f);
        }

        @Override // def.gr.a
        public void a(SpringAnimation springAnimation, d dVar) {
            int d = d(dVar.getAdapterPosition(), Math.min(AllAppsGridAdapter.this.OO, AllAppsGridAdapter.this.NW.kW().size()), AllAppsGridAdapter.this.OO);
            int i = d % AllAppsGridAdapter.this.OO;
            int i2 = d / AllAppsGridAdapter.this.OO;
            int og = AllAppsGridAdapter.this.NW.og() - 1;
            if (i2 > og / 2) {
                i2 = Math.abs(og - i2);
            }
            a(springAnimation, i2, i);
        }

        @Override // def.gr.a
        public void a(SpringAnimation springAnimation) {
            a(springAnimation, 0, AllAppsGridAdapter.this.OO / 2);
        }

        private void a(SpringAnimation springAnimation, int i, int i2) {
            float y = ((i + 1) * 0.5f) + y(i2, AllAppsGridAdapter.this.OO);
            float f = OX * y;
            springAnimation.setMinValue(f).setMaxValue(y * OW).getSpring().setStiffness(bf.b(Pa - (i * 50.0f), OZ, Pa)).setDampingRatio(OY);
        }

        private float y(int i, int i2) {
            float f = i2 / 2;
            float f2 = i;
            int abs = (int) Math.abs(f2 - f);
            if ((i2 % 2 == 0) && f2 < f) {
                abs--;
            }
            float f3 = 0.0f;
            while (abs > 0) {
                f3 += abs == 1 ? 0.2f : 0.1f;
                abs--;
            }
            return f3;
        }
    }
}
