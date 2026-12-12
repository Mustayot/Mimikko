package com.mimikko.mimikkoui.launcher3.customization.allapps;

import android.content.Intent;
import android.content.res.Resources;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.support.v7.widget.RecyclerView;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.widget.TextView;
import com.android.launcher3.BubbleTextView;
import com.android.launcher3.Launcher;
import com.android.launcher3.allapps.e;
import com.android.launcher3.ba;
import com.android.launcher3.util.t;
import com.mimikko.mimikkoui.launcher3.customization.allapps.PlainCellLayout;
import com.mimikko.mimikkoui.launcher3.customization.allapps.RadioContainer;
import com.mimikko.mimikkoui.launcher3.customization.overpanel.d;
import def.atf;
import def.ayr;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/* compiled from: MimikkoAppListAdapter.java */
/* loaded from: classes2.dex */
public class d extends RecyclerView.Adapter<a> implements d.a {
    private static final int clK = -1;
    private static final int clL = 35;
    public static final int clM = 4;
    public static final int clN = 8;
    public static final int clo = 1;
    public static final int clp = 2;
    private final View.OnClickListener OL;
    private final View.OnLongClickListener OM;
    private int OO;
    private View.OnFocusChangeListener OQ;
    private String OT;
    private Intent OU;
    private Paint clQ;
    private final com.mimikko.mimikkoui.launcher3.customization.overpanel.d clR;
    private int clS;
    private Drawable clV;
    private Drawable clW;
    private final c clh;
    private final LayoutInflater mLayoutInflater;
    private final Launcher pD;
    private int titleSize;
    private int clO = 1;
    private HashMap<String, PointF> clP = new HashMap<>();
    private Rect mTmpBounds = new Rect();
    private int clT = -1;
    private boolean clU = false;
    private List<com.mimikko.mimikkoui.launcher3.customization.apphider.b> clX = new ArrayList(4);
    private RadioContainer.a clY = new RadioContainer.a() { // from class: com.mimikko.mimikkoui.launcher3.customization.allapps.d.1
        @Override // com.mimikko.mimikkoui.launcher3.customization.allapps.RadioContainer.a
        public void a(boolean z, Object obj) {
            if (z) {
                if (d.this.clU) {
                    int size = (d.this.clS - d.this.clX.size()) - 1;
                    com.mimikko.common.utils.eventbus.a.XT().h(atf.bIi, Integer.valueOf(size < 0 ? 0 : size));
                    if (size < 0) {
                        return;
                    }
                }
                d.this.clX.add((com.mimikko.mimikkoui.launcher3.customization.apphider.b) obj);
                return;
            }
            d.this.clX.remove(obj);
            if (d.this.clU) {
                com.mimikko.common.utils.eventbus.a.XT().h(atf.bIi, Integer.valueOf(d.this.clS - d.this.clX.size()));
            }
        }

        @Override // com.mimikko.mimikkoui.launcher3.customization.allapps.RadioContainer.a
        public boolean ajq() {
            return d.this.clS - d.this.clX.size() >= 1;
        }
    };
    private int clZ = -1;

    @Override // com.mimikko.mimikkoui.launcher3.customization.overpanel.d.a
    public ViewGroup ajm() {
        return null;
    }

    public d(Launcher launcher, c cVar, View.OnClickListener onClickListener, View.OnLongClickListener onLongClickListener) {
        Resources resources = launcher.getResources();
        this.pD = launcher;
        this.clh = cVar;
        this.OT = resources.getString(ba.q.all_apps_loading_message);
        this.mLayoutInflater = LayoutInflater.from(launcher);
        this.OL = onClickListener;
        this.OM = onLongClickListener;
        this.clQ = new Paint();
        this.clQ.setTextSize(resources.getDimensionPixelSize(ba.g.all_apps_grid_section_text_size));
        this.clQ.setAntiAlias(true);
        this.clR = new com.mimikko.mimikkoui.launcher3.customization.overpanel.d();
        this.clR.lK(35);
        this.clR.a(this);
        this.clV = resources.getDrawable(ba.h.ic_line_all_apps_seleted);
        this.clW = resources.getDrawable(ba.h.ic_line_all_apps_unselected);
        this.titleSize = launcher.getResources().getDimensionPixelSize(ba.g.mimikko_default_app_list_title_size);
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: g, reason: merged with bridge method [inline-methods] */
    public a onCreateViewHolder(ViewGroup viewGroup, int i) {
        View inflate = this.mLayoutInflater.inflate(ba.m.mimikko_all_apps_section, viewGroup, false);
        TextView textView = (TextView) inflate.findViewById(ba.j.section_name);
        PlainCellLayout plainCellLayout = (PlainCellLayout) inflate.findViewById(ba.j.section_container);
        a aVar = new a(inflate);
        aVar.cmb = textView;
        aVar.cmc = plainCellLayout;
        return aVar;
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onBindViewHolder(a aVar, int i) {
        List<e.a> le = this.clh.le(i);
        e.b bVar = this.clh.ajj().get(i);
        aVar.cmc.setColumnPerRow(this.OO);
        for (int i2 = 0; i2 < le.size(); i2++) {
            RadioContainer radioContainer = (RadioContainer) this.clR.alO();
            a(radioContainer, le.get(i2).Qu);
            aVar.cmc.addView(radioContainer);
        }
        a(aVar.cmb, (RadioContainer) aVar.cmc.getChildAt(0), bVar.Qr);
        aVar.cmb.setTextColor(this.clT);
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.clh.ajj().size();
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onViewRecycled(a aVar) {
        super.onViewRecycled(aVar);
        int childCount = aVar.cmc.getChildCount();
        for (int i = 0; i < childCount; i++) {
            this.clR.bp(aVar.cmc.getChildAt(i));
        }
        aVar.cmc.removeAllViews();
    }

    @Override // com.mimikko.mimikkoui.launcher3.customization.overpanel.d.a
    public View ajl() {
        return this.mLayoutInflater.inflate(ba.m.mimikko_radio_container, (ViewGroup) null);
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public void onDetachedFromRecyclerView(RecyclerView recyclerView) {
        super.onDetachedFromRecyclerView(recyclerView);
        this.clR.clear();
        this.clP.clear();
    }

    private void a(RadioContainer radioContainer, com.android.launcher3.e eVar) {
        BubbleTextView icon = radioContainer.getIcon();
        icon.setTextColor(this.clT);
        icon.setOnClickListener(this.OL);
        icon.setOnLongClickListener(this.OM);
        icon.setLongPressTimeout(ViewConfiguration.getLongPressTimeout());
        icon.setOnFocusChangeListener(this.OQ);
        icon.b(eVar);
        PlainCellLayout.LayoutParams layoutParams = new PlainCellLayout.LayoutParams(-2, this.pD.gT().vW);
        layoutParams.gravity = 17;
        radioContainer.setLayoutParams(layoutParams);
        radioContainer.setSelelctedBackground(this.clV);
        radioContainer.setUnSelectedBackground(this.clW);
        radioContainer.setCallback(this.clY);
        if (this.clO == 1 || this.clO == 2) {
            radioContainer.setRadioState(1);
        } else if (this.clX.contains(eVar)) {
            radioContainer.setRadioState(3);
        } else {
            radioContainer.setRadioState(2);
        }
        radioContainer.setTag(eVar);
    }

    private PointF gt(String str) {
        PointF pointF = this.clP.get(str);
        if (pointF != null) {
            return pointF;
        }
        this.clQ.getTextBounds(str, 0, str.length(), this.mTmpBounds);
        PointF pointF2 = new PointF(this.clQ.measureText(str), this.mTmpBounds.height());
        this.clP.put(str, pointF2);
        return pointF2;
    }

    private void a(TextView textView, RadioContainer radioContainer, String str) {
        if (this.clO == 2) {
            textView.setVisibility(4);
            return;
        }
        textView.setText(str);
        textView.setVisibility(0);
        if (radioContainer == null) {
            return;
        }
        if (this.clZ == -1) {
            int makeMeasureSpec = View.MeasureSpec.makeMeasureSpec(this.pD.gT().vW, 0);
            radioContainer.measure(makeMeasureSpec, makeMeasureSpec);
            this.clZ = radioContainer.getIconPaddingTop();
        }
        textView.setPadding(textView.getPaddingLeft(), ((this.pD.gT().wa / 2) - ((int) (gt(str).y + 0.5f))) + this.clZ, textView.getPaddingRight(), textView.getPaddingBottom());
    }

    public void aE(String str) {
        this.OT = this.pD.getResources().getString(ba.q.all_apps_no_search_results, str);
        this.OU = t.q(this.pD, str);
    }

    public void aK(int i) {
        if (this.OO == i) {
            return;
        }
        this.OO = i;
    }

    public void a(View.OnFocusChangeListener onFocusChangeListener) {
        this.OQ = onFocusChangeListener;
    }

    public List<com.mimikko.mimikkoui.launcher3.customization.apphider.b> ajn() {
        ArrayList arrayList = new ArrayList(this.clX);
        ajo();
        return arrayList;
    }

    public void ajo() {
        this.clX.clear();
    }

    public void lh(int i) {
        this.clO = i;
        this.clU = false;
        if ((i & 4) != 0) {
            if ((i & 8) != 0) {
                this.clS = ayr.alr().als();
                this.clU = true;
            } else {
                this.clS = Integer.MAX_VALUE;
            }
            this.clO = 4;
        }
        notifyDataSetChanged();
    }

    public boolean ajp() {
        return this.clO == 2;
    }

    public void setTitleColor(int i) {
        this.clT = i;
    }

    public void li(int i) {
        this.titleSize = i;
    }

    /* compiled from: MimikkoAppListAdapter.java */
    public static class a extends RecyclerView.ViewHolder {
        TextView cmb;
        PlainCellLayout cmc;

        public a(View view) {
            super(view);
        }
    }
}
