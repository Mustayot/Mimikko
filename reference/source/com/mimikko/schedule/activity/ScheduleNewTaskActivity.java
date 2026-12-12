package com.mimikko.schedule.activity;

import android.R;
import android.content.Intent;
import android.os.Bundle;
import android.support.v4.content.ContextCompat;
import android.support.v7.widget.GridLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import android.view.animation.AnimationUtils;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.mimikko.mimikkoui.schedule_library.enums.ScheduleType;
import com.mimikko.mimikkoui.schedule_library.utils.ScheduleUtils;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.f;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.schedule.adapters.ScheduleNewTaskListAdapter;
import com.mimikko.schedule.b;
import com.mimikko.schedule.c;
import def.atr;
import def.bja;
import def.bkq;
import def.ff;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

@ff(path = "/schedule/newtask")
/* loaded from: classes2.dex */
public class ScheduleNewTaskActivity extends BaseSkinActivity {
    private static final int ddf = 2233;
    private List<ScheduleType> czc;
    private ScheduleNewTaskListAdapter dde;
    private RecyclerView mRecyclerView;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(Bundle bundle) {
        super.o(bundle);
        eP(true);
        this.mRecyclerView = (RecyclerView) findViewById(c.i.schedule_new_task_rcv);
        this.mRecyclerView.addItemDecoration(new b());
        this.mRecyclerView.setLayoutManager(new GridLayoutManager(this, 3));
        this.mRecyclerView.post(new Runnable() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleNewTaskActivity$VH44zup9kYp1VDL9PWp3GYdhby0
            @Override // java.lang.Runnable
            public final void run() {
                ScheduleNewTaskActivity.this.acc();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void acc() {
        bkq.b(this, this.mRecyclerView);
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (com.mimikko.mimikkoui.task.b.asG().fJ(this)) {
            return;
        }
        super.onBackPressed();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        super.aca();
        this.czc = new ArrayList(Arrays.asList((ScheduleType[]) Arrays.copyOf(ScheduleType.values(), 12)));
        this.dde = new ScheduleNewTaskListAdapter(this.czc);
        this.dde.b(new f());
        this.mRecyclerView.setAdapter(this.dde);
        if (bja.auY().avd()) {
            this.mRecyclerView.setBackgroundColor(ContextCompat.getColor(this, R.color.transparent));
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        super.abY();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        super.acf();
        this.dde.setOnItemClickListener(new BaseQuickAdapter.OnItemClickListener() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleNewTaskActivity$N8wwlNQBJZNGr68gbkokxCg41cI
            @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
            public final void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
                ScheduleNewTaskActivity.this.j(baseQuickAdapter, view, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void j(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        view.findViewById(c.i.new_task_image).clearAnimation();
        view.findViewById(c.i.new_task_image).setAnimation(AnimationUtils.loadAnimation(this, c.a.zoom_out));
        atr.XL().eA("/schedule/edit").c("schedule", ScheduleUtils.produceSchedule(this, (ScheduleType) baseQuickAdapter.getData().get(i))).g("initSchedule", true).o(this, ddf);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        super.o(i, i2, i3, i4);
        this.mRecyclerView.setBackgroundColor(ContextCompat.getColor(this, c.f.toolbarBackgroundCustom));
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, skin.support.widget.g
    public void aeq() {
        super.aeq();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return c.l.activity_schedule_new_task;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        this.dde.replaceData(this.czc);
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (i == ddf && i2 == -1) {
            finish();
        }
    }
}
