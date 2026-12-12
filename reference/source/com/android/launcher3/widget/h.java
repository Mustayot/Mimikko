package com.android.launcher3.widget;

import android.content.Context;
import android.support.v7.widget.RecyclerView;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import com.android.launcher3.Launcher;
import com.android.launcher3.ba;
import com.android.launcher3.bh;
import com.android.launcher3.model.l;
import com.android.launcher3.model.p;
import com.android.launcher3.util.r;
import com.android.launcher3.util.u;
import com.android.launcher3.widget.g;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/* compiled from: WidgetsListAdapter.java */
/* loaded from: classes.dex */
public class h extends RecyclerView.Adapter<i> {
    private static final boolean DEBUG = false;
    private static final String TAG = "WidgetsListAdapter";
    private final View.OnClickListener OL;
    private final View.OnLongClickListener OM;
    private final com.android.launcher3.compat.a Qm;
    private final bh aoS;
    private final int aps;
    private ArrayList<f> apt = new ArrayList<>();
    private final g apu;
    private final com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.c apv;
    private final Context context;
    private final LayoutInflater mLayoutInflater;

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public boolean onFailedToRecycleView(i iVar) {
        return true;
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public long getItemId(int i) {
        return i;
    }

    public h(Context context, LayoutInflater layoutInflater, bh bhVar, com.android.launcher3.compat.a aVar, View.OnClickListener onClickListener, View.OnLongClickListener onLongClickListener, g gVar) {
        this.mLayoutInflater = layoutInflater;
        this.aoS = bhVar;
        this.apv = new com.mimikko.mimikkoui.launcher3.customization.widget.appwidgets.c(context, Launcher.S(context).gT().uT);
        this.Qm = aVar;
        this.OL = onClickListener;
        this.OM = onLongClickListener;
        this.aps = context.getResources().getDimensionPixelSize(ba.g.widget_section_indent);
        this.apu = gVar;
        this.context = context;
    }

    public void tC() {
        this.apu.a(new g.a() { // from class: com.android.launcher3.widget.h.1
            @Override // com.android.launcher3.widget.g.a
            public void notifyDataSetChanged() {
                h.this.notifyDataSetChanged();
            }

            @Override // com.android.launcher3.widget.g.a
            public void notifyItemChanged(int i) {
                h.this.notifyItemChanged(i);
            }

            @Override // com.android.launcher3.widget.g.a
            public void notifyItemInserted(int i) {
                h.this.notifyItemInserted(i);
            }

            @Override // com.android.launcher3.widget.g.a
            public void notifyItemRemoved(int i) {
                h.this.notifyItemRemoved(i);
            }
        });
    }

    public void setWidgets(r<l, p> rVar) {
        ArrayList<f> arrayList = new ArrayList<>();
        e eVar = new e();
        boolean om = om();
        for (Map.Entry<l, p> entry : rVar.entrySet()) {
            f fVar = new f(entry.getKey(), (List) entry.getValue());
            fVar.apf = this.Qm.b(fVar.apd.title, om);
            Collections.sort(fVar.ape, eVar);
            arrayList.add(fVar);
        }
        a aVar = new a();
        Collections.sort(arrayList, aVar);
        List<f> lO = this.apv.lO(0);
        try {
            this.apu.a(this.apt, arrayList, aVar);
        } catch (Exception unused) {
            this.apt = arrayList;
        }
        for (int i = 0; i < lO.size(); i++) {
            this.apt.add(i, lO.get(i));
        }
    }

    protected boolean om() {
        Locale locale = this.context.getResources().getConfiguration().locale;
        return locale.equals(Locale.SIMPLIFIED_CHINESE) || locale.getCountry() == Locale.SIMPLIFIED_CHINESE.getCountry() || locale.getCountry().toUpperCase().contains("HK") || locale.getCountry().toUpperCase().contains("TW") || locale.getCountry().toUpperCase().contains("MO");
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.apt.size();
    }

    public String bN(int i) {
        return this.apt.get(i).apf;
    }

    public List<p> f(u uVar) {
        Iterator<f> it = this.apt.iterator();
        while (it.hasNext()) {
            f next = it.next();
            if (next.apd.packageName.equals(uVar.mPackageName)) {
                ArrayList arrayList = new ArrayList(next.ape);
                Iterator it2 = arrayList.iterator();
                while (it2.hasNext()) {
                    if (!((p) it2.next()).yl.equals(uVar.xA)) {
                        it2.remove();
                    }
                }
                if (arrayList.isEmpty()) {
                    return null;
                }
                return arrayList;
            }
        }
        return null;
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onBindViewHolder(i iVar, int i) {
        f fVar = this.apt.get(i);
        List<p> list = fVar.ape;
        ViewGroup viewGroup = iVar.apy;
        int size = list.size() + Math.max(0, list.size() - 1);
        int childCount = viewGroup.getChildCount();
        if (size > childCount) {
            while (childCount < size) {
                if ((childCount & 1) == 1) {
                    this.mLayoutInflater.inflate(ba.m.widget_list_divider, viewGroup);
                } else {
                    WidgetCell widgetCell = (WidgetCell) this.mLayoutInflater.inflate(ba.m.widget_cell, viewGroup, false);
                    widgetCell.setOnClickListener(this.OL);
                    widgetCell.setOnLongClickListener(this.OM);
                    viewGroup.addView(widgetCell);
                }
                childCount++;
            }
        } else if (size < childCount) {
            while (size < childCount) {
                viewGroup.getChildAt(size).setVisibility(8);
                size++;
            }
        }
        iVar.apz.a(fVar.apd);
        for (int i2 = 0; i2 < list.size(); i2++) {
            int i3 = i2 * 2;
            WidgetCell widgetCell2 = (WidgetCell) viewGroup.getChildAt(i3);
            widgetCell2.a(list.get(i2), this.aoS);
            widgetCell2.pF();
            widgetCell2.setVisibility(0);
            if (i2 > 0) {
                viewGroup.getChildAt(i3 - 1).setVisibility(0);
            }
        }
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: c, reason: merged with bridge method [inline-methods] */
    public i onCreateViewHolder(ViewGroup viewGroup, int i) {
        ViewGroup viewGroup2 = (ViewGroup) this.mLayoutInflater.inflate(ba.m.widgets_list_row_view, viewGroup, false);
        viewGroup2.findViewById(ba.j.widgets_cell_list).setPaddingRelative(this.aps, 0, 1, 0);
        return new i(viewGroup2);
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onViewRecycled(i iVar) {
        int childCount = iVar.apy.getChildCount();
        for (int i = 0; i < childCount; i += 2) {
            ((WidgetCell) iVar.apy.getChildAt(i)).clear();
        }
    }

    /* compiled from: WidgetsListAdapter.java */
    public static class a implements Comparator<f> {
        private final com.android.launcher3.util.l apx = new com.android.launcher3.util.l();

        @Override // java.util.Comparator
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(f fVar, f fVar2) {
            return this.apx.compare(fVar.apd.title.toString(), fVar2.apd.title.toString());
        }
    }
}
