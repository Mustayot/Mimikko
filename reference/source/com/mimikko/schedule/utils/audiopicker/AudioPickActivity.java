package com.mimikko.schedule.utils.audiopicker;

import android.content.DialogInterface;
import android.content.Intent;
import android.support.v4.widget.SwipeRefreshLayout;
import android.support.v7.widget.AppCompatRadioButton;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.text.TextUtils;
import android.view.View;
import android.widget.FrameLayout;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.schedule.c;
import def.bfz;
import def.bgt;
import def.bja;
import def.ff;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

@ff(path = "/schedule/audiopicker")
/* loaded from: classes2.dex */
public class AudioPickActivity extends BaseSkinActivity {
    private b ddO;
    private SwipeRefreshLayout ddP;
    private View ddS;
    private RecyclerView mRecyclerView;
    private ArrayList<AudioFile> ddQ = new ArrayList<>();
    private int ddR = -1;
    private String ddT = null;

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void m(DialogInterface dialogInterface, int i) {
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return c.l.activity_audio_pick;
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        setResult(0);
        super.onBackPressed();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        eP(true);
        this.ddP = (SwipeRefreshLayout) findViewById(c.i.audio_pick_swipe_refresh);
        this.ddP.setColorSchemeColors(bja.auY().getSkinThemeColor());
        this.ddP.setRefreshing(true);
        this.mRecyclerView = (RecyclerView) findViewById(c.i.rv_audio_pick);
        this.mRecyclerView.setLayoutManager(new LinearLayoutManager(this));
        this.mRecyclerView.addItemDecoration(new c(bgt.dip2px(this, 1.0f)));
        this.ddO = new b(this);
        this.mRecyclerView.setAdapter(this.ddO);
        this.ddO.b(new com.mimikko.mimikkoui.ui_toolkit_library.adapter.d());
        this.ddT = getIntent().getStringExtra(d.ddY);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        f.a(this, new $$Lambda$AudioPickActivity$yrKERIGGf8H1qKy6BczVvja1gjE(this));
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        super.acf();
        b(c.m.ok, new View.OnClickListener() { // from class: com.mimikko.schedule.utils.audiopicker.-$$Lambda$AudioPickActivity$r2ITzNhtCKXXFfL00AamDtraISQ
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AudioPickActivity.this.aL(view);
            }
        });
        this.ddP.setOnRefreshListener(new SwipeRefreshLayout.OnRefreshListener() { // from class: com.mimikko.schedule.utils.audiopicker.-$$Lambda$AudioPickActivity$WaToNctDAkVRlik_nIXXhGHAxRA
            @Override // android.support.v4.widget.SwipeRefreshLayout.OnRefreshListener
            public final void onRefresh() {
                AudioPickActivity.this.axk();
            }
        });
        this.ddO.setOnItemClickListener(new BaseQuickAdapter.OnItemClickListener() { // from class: com.mimikko.schedule.utils.audiopicker.-$$Lambda$AudioPickActivity$NDwwuA-MfYfFPi3GcXR_QZd050s
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
            public final void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                AudioPickActivity.this.k(baseQuickAdapter, view, i);
            }
        });
        this.ddO.setOnItemChildClickListener(new BaseQuickAdapter.OnItemChildClickListener() { // from class: com.mimikko.schedule.utils.audiopicker.-$$Lambda$AudioPickActivity$qF4EisfQP37RhypyOj9YGM1mZTQ
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemChildClickListener
            public final void onItemChildClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                AudioPickActivity.this.k(baseQuickAdapter, view, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aL(View view) {
        if (this.ddQ.size() == 0) {
            new bfz.a(this).nM(c.m.schedule_tip).n(getString(c.m.schedule_audio_picker_at_least_one)).a(getString(c.m.ok), new DialogInterface.OnClickListener() { // from class: com.mimikko.schedule.utils.audiopicker.-$$Lambda$AudioPickActivity$8PBPAU4TA8TF1P4FKw99Lo2FcIQ
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    AudioPickActivity.m(dialogInterface, i);
                }
            }).atN();
            return;
        }
        Intent intent = new Intent();
        intent.putParcelableArrayListExtra(d.dea, this.ddQ);
        setResult(-1, intent);
        finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void axk() {
        this.ddP.setRefreshing(true);
        f.a(this, new $$Lambda$AudioPickActivity$yrKERIGGf8H1qKy6BczVvja1gjE(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void k(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        if (this.ddR == i) {
            return;
        }
        this.ddQ.clear();
        int childCount = this.mRecyclerView.getChildCount();
        if (this.ddR > -1 && this.ddR < childCount) {
            ((AppCompatRadioButton) this.mRecyclerView.getChildAt(this.ddR).findViewById(c.i.cbx)).setChecked(false);
            ((AudioFile) baseQuickAdapter.getData().get(this.ddR)).setSelected(false);
        }
        if (this.ddS != null) {
            if (this.ddS instanceof FrameLayout) {
                ((AppCompatRadioButton) this.ddS.findViewById(c.i.cbx)).setChecked(false);
            } else {
                ((AppCompatRadioButton) this.ddS).setChecked(false);
            }
        }
        boolean z = view instanceof FrameLayout;
        if (z) {
            ((AppCompatRadioButton) view.findViewById(c.i.cbx)).setChecked(true);
        }
        if (z || (view instanceof AppCompatRadioButton)) {
            this.ddS = view;
        }
        ((AudioFile) baseQuickAdapter.getData().get(i)).setSelected(true);
        if (this.ddR != -1) {
            ((AudioFile) baseQuickAdapter.getData().get(this.ddR)).setSelected(false);
        }
        this.ddQ.add((AudioFile) baseQuickAdapter.getData().get(i));
        this.ddR = i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aR(List<e<AudioFile>> list) {
        boolean isEmpty = TextUtils.isEmpty(this.ddT);
        ArrayList arrayList = new ArrayList();
        Iterator<e<AudioFile>> it = list.iterator();
        int i = 0;
        while (it.hasNext()) {
            for (AudioFile audioFile : it.next().getFiles()) {
                if (audioFile.getDuration() > 0) {
                    arrayList.add(audioFile);
                    if (!isEmpty && audioFile.getPath().equals(this.ddT)) {
                        this.ddR = i;
                        audioFile.setSelected(true);
                        this.ddQ.clear();
                        this.ddQ.add(audioFile);
                    }
                    i++;
                }
            }
        }
        this.ddO.replaceData(arrayList);
        if (arrayList.size() == 0) {
            this.ddO.auv();
        }
        if (this.ddP.isRefreshing()) {
            this.ddP.setRefreshing(false);
        }
    }
}
