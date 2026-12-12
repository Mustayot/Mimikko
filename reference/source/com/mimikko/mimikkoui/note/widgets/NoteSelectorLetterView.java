package com.mimikko.mimikkoui.note.widgets;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.v4.view.PagerAdapter;
import android.support.v7.widget.DefaultItemAnimator;
import android.support.v7.widget.RecyclerView;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.mimikkoui.note.adapter.NoteLetterAdapter;
import com.mimikko.mimikkoui.toolkit.widget.NoScrollableViewPager;
import def.bat;
import def.bav;
import def.bay;
import def.bbe;
import def.bhs;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes2.dex */
public class NoteSelectorLetterView extends FrameLayout implements View.OnClickListener {
    RecyclerView cCE;
    RecyclerView cCF;
    TextView cCG;
    TextView cCH;
    List<View> cCI;
    b cCJ;
    NoteLetterAdapter cCK;
    NoteLetterAdapter cCL;
    private bav cCM;
    List<bav> cCN;
    List<bav> cCO;
    a cCP;
    NoScrollableViewPager ciQ;
    bat czX;
    boolean czd;
    LayoutInflater mInflater;
    private int themeColor;

    public interface a {
        void onChangedLetter(boolean z);
    }

    public NoteSelectorLetterView(@NonNull Context context, int i, boolean z) {
        super(context);
        this.cCI = new ArrayList(2);
        this.cCN = new ArrayList();
        this.cCO = new ArrayList();
        this.themeColor = i;
        this.czd = z;
        this.mInflater = LayoutInflater.from(context);
        cB(context);
        eZ(context);
        apS();
    }

    private void cB(Context context) {
        View inflate = this.mInflater.inflate(bbe.l.layout_note_choose_letter, (ViewGroup) this, false);
        this.cCG = (TextView) inflate.findViewById(bbe.i.tv_note_letter_normal);
        this.cCH = (TextView) inflate.findViewById(bbe.i.tv_note_letter_vip);
        this.ciQ = (NoScrollableViewPager) inflate.findViewById(bbe.i.vp_note_letter);
        addView(inflate);
        View inflate2 = this.mInflater.inflate(bbe.l.layout_note_letter_list, (ViewGroup) this.ciQ, false);
        this.cCE = (RecyclerView) inflate2.findViewById(bbe.i.rlv_note_letter_list);
        View inflate3 = this.mInflater.inflate(bbe.l.layout_note_letter_list, (ViewGroup) this.ciQ, false);
        this.cCF = (RecyclerView) inflate3.findViewById(bbe.i.rlv_note_letter_list);
        this.cCI.add(inflate2);
        this.cCI.add(inflate3);
    }

    private void eZ(Context context) {
        this.czX = bat.aof();
        this.ciQ.setIsScrollable(false);
        this.cCF.setHasFixedSize(true);
        this.cCE.setHasFixedSize(true);
        this.cCF.setItemAnimator(new DefaultItemAnimator());
        this.cCE.setItemAnimator(new DefaultItemAnimator());
        this.cCM = this.czX.H(context, bay.eQ(getContext()));
        for (bav bavVar : this.czX.eO(context)) {
            bavVar.czx = TextUtils.equals(bavVar.id, this.cCM.id);
            if (bavVar.aoq()) {
                this.cCN.add(bavVar);
            } else {
                this.cCO.add(bavVar);
            }
        }
        this.cCK = new NoteLetterAdapter(this.cCO, this.themeColor, this.czd);
        this.cCL = new NoteLetterAdapter(this.cCN, this.themeColor, this.czd);
        this.cCJ = new b(this.cCI);
        if (!this.czd) {
            this.cCL.addHeaderView(this.mInflater.inflate(bbe.l.layout_note_letter_vip_head, (ViewGroup) this.ciQ, false));
        }
        this.cCF.setAdapter(this.cCL);
        this.cCE.setAdapter(this.cCK);
        this.ciQ.setAdapter(this.cCJ);
        eo(this.cCM.aoq());
        if (this.cCM.aoq()) {
            int indexOf = this.cCN.indexOf(this.czX.H(context, this.cCM.id));
            RecyclerView recyclerView = this.cCF;
            if (indexOf <= 0) {
                indexOf = 0;
            }
            recyclerView.scrollToPosition(indexOf);
            return;
        }
        int indexOf2 = this.cCO.indexOf(this.czX.H(context, this.cCM.id));
        RecyclerView recyclerView2 = this.cCE;
        if (indexOf2 <= 0) {
            indexOf2 = 0;
        }
        recyclerView2.scrollToPosition(indexOf2);
    }

    private void apS() {
        this.cCG.setOnClickListener(this);
        this.cCH.setOnClickListener(this);
        this.cCK.setOnItemClickListener(new BaseQuickAdapter.OnItemClickListener() { // from class: com.mimikko.mimikkoui.note.widgets.-$$Lambda$NoteSelectorLetterView$HSa-gHHgtovNway3bKiIaSuryYQ
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
            public final void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                NoteSelectorLetterView.this.i(baseQuickAdapter, view, i);
            }
        });
        this.cCL.setOnItemClickListener(new BaseQuickAdapter.OnItemClickListener() { // from class: com.mimikko.mimikkoui.note.widgets.-$$Lambda$NoteSelectorLetterView$KM7Enn320wmXcBwVo6YX8iliizU
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
            public final void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                NoteSelectorLetterView.this.h(baseQuickAdapter, view, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void i(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        c(this.cCK.getData().get(i));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void h(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        c(this.cCL.getData().get(i));
    }

    private void c(bav bavVar) {
        if (bavVar.aoq() && this.cCM.aoq()) {
            for (bav bavVar2 : this.cCN) {
                bavVar2.czx = TextUtils.equals(bavVar2.id, bavVar.id);
            }
            this.cCL.notifyDataSetChanged();
        } else if (!bavVar.aoq() && !this.cCM.aoq()) {
            for (bav bavVar3 : this.cCO) {
                bavVar3.czx = TextUtils.equals(bavVar3.id, bavVar.id);
            }
            this.cCK.notifyDataSetChanged();
        } else {
            for (bav bavVar4 : this.cCN) {
                bavVar4.czx = TextUtils.equals(bavVar4.id, bavVar.id);
            }
            this.cCL.notifyDataSetChanged();
            for (bav bavVar5 : this.cCO) {
                bavVar5.czx = TextUtils.equals(bavVar5.id, bavVar.id);
            }
            this.cCK.notifyDataSetChanged();
        }
        this.cCM = bavVar;
    }

    public bav getSelectedLetter() {
        return this.cCM;
    }

    public void setLetterChangedListener(a aVar) {
        this.cCP = aVar;
    }

    public void eo(boolean z) {
        int color = getContext().getResources().getColor(bbe.f.textSizeSelectColor);
        this.cCH.setTextColor(z ? this.themeColor : color);
        this.cCG.setTextColor(z ? color : this.themeColor);
        TextView textView = this.cCH;
        if (z) {
            color = this.themeColor;
        }
        bhs.a(textView, color);
        this.ciQ.setCurrentItem(z ? 1 : 0);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        int id = view.getId();
        if (this.cCP != null) {
            this.cCP.onChangedLetter(id == bbe.i.tv_note_letter_vip);
        }
        if (id == bbe.i.tv_note_letter_normal) {
            eo(false);
        } else if (id == bbe.i.tv_note_letter_vip) {
            eo(true);
        }
    }

    public class b extends PagerAdapter {
        private List<View> cCI;

        @Override // android.support.v4.view.PagerAdapter
        public boolean isViewFromObject(@NonNull View view, @NonNull Object obj) {
            return view == obj;
        }

        public b(List<View> list) {
            this.cCI = list;
        }

        @Override // android.support.v4.view.PagerAdapter
        public int getCount() {
            return this.cCI.size();
        }

        @Override // android.support.v4.view.PagerAdapter
        public Object instantiateItem(ViewGroup viewGroup, int i) {
            View view = this.cCI.get(i);
            viewGroup.addView(view);
            return view;
        }

        @Override // android.support.v4.view.PagerAdapter
        public void destroyItem(ViewGroup viewGroup, int i, Object obj) {
            viewGroup.removeView(this.cCI.get(i));
        }
    }
}
