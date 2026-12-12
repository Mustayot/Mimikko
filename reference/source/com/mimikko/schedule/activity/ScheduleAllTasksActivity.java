package com.mimikko.schedule.activity;

import android.content.res.ColorStateList;
import android.support.design.widget.FloatingActionButton;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import com.mimikko.mimikkoui.schedule_library.beans.models.ScheduleEntity;
import com.mimikko.mimikkoui.schedule_library.utils.ScheduleUtils;
import com.mimikko.mimikkoui.task.b;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.f;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.schedule.adapters.ScheduleListAdapter;
import com.mimikko.schedule.c;
import def.atr;
import def.bgl;
import def.bgm;
import def.bgt;
import def.bkq;
import def.bkr;
import def.bra;
import def.brc;
import def.ff;
import io.reactivex.Observer;
import io.reactivex.disposables.Disposable;
import io.requery.meta.n;
import io.requery.v;
import java.util.ArrayList;
import java.util.List;

@ff(path = "/schedule/alltasks")
/* loaded from: classes2.dex */
public class ScheduleAllTasksActivity extends BaseSkinActivity implements ScheduleListAdapter.a {
    private static final String TAG = "ScheduleAllTasksActivit";
    private bra<v> dbt;
    private FloatingActionButton dcj;
    private ScheduleListAdapter dcw;
    private List<ScheduleEntity> dcx = new ArrayList();
    private RecyclerView mRecyclerView;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        super.o(i, i2, i3, i4);
        this.dcj.setBackgroundTintList(ColorStateList.valueOf(i));
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return c.l.activity_schedule_all_tasks;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        super.abY();
        this.mRecyclerView = (RecyclerView) findViewById(c.i.schedule_all_tasks_rcv);
        this.dcj = (FloatingActionButton) findViewById(c.i.fab_new_schedule_task);
        eP(true);
        this.mRecyclerView.post(new Runnable() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleAllTasksActivity$2BpdMJ2B5mGwzLujXlJjIHOdU8U
            @Override // java.lang.Runnable
            public final void run() {
                ScheduleAllTasksActivity.this.acc();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void acc() {
        bkq.ak(this);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        super.aca();
        this.dcw = new ScheduleListAdapter(this);
        this.dcw.addAll(this.dcx);
        this.dcw.fb(false);
        this.dcw.a(this);
        this.dcw.b(new f());
        this.mRecyclerView.setLayoutManager(new LinearLayoutManager(this));
        this.mRecyclerView.addItemDecoration(new bgm(bgt.dip2px(this, 10.0f)));
        this.mRecyclerView.setAdapter(this.dcw);
        this.dbt = ScheduleUtils.getScheduleDataStore(this);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        super.acf();
        b(c.m.schedule_calendar, new View.OnClickListener() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleAllTasksActivity$M3OSTzygSZul33k-Gq_VMEevsLs
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ScheduleAllTasksActivity.this.aL(view);
            }
        });
        this.dcj.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleAllTasksActivity$rusZzaOpwAfijawRBAMedcWegBk
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ScheduleAllTasksActivity.this.aU(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aL(View view) {
        this.dcw.Gc();
        atr.XL().eA("/schedule/main").cn(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aU(View view) {
        this.dcw.Gc();
        atr.XL().eA("/schedule/newtask").cn(this);
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (b.asG().fJ(this)) {
            return;
        }
        super.onBackPressed();
    }

    private void aer() {
        ((brc) this.dbt.a(ScheduleEntity.class, new n[0]).get()).aJl().sorted(bkr.axh()).subscribe(new Observer<ScheduleEntity>() { // from class: com.mimikko.schedule.activity.ScheduleAllTasksActivity.1
            @Override // io.reactivex.Observer
            public void onSubscribe(Disposable disposable) {
                ScheduleAllTasksActivity.this.dcx.clear();
            }

            @Override // io.reactivex.Observer
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onNext(ScheduleEntity scheduleEntity) {
                if (scheduleEntity.getType().isVisible()) {
                    ScheduleAllTasksActivity.this.dcx.add(scheduleEntity);
                }
            }

            @Override // io.reactivex.Observer
            public void onError(Throwable th) {
                bgl.e(ScheduleAllTasksActivity.TAG, " loadData onError ", th);
            }

            @Override // io.reactivex.Observer
            public void onComplete() {
                ScheduleAllTasksActivity.this.dcw.replaceData(ScheduleAllTasksActivity.this.dcx);
                if (ScheduleAllTasksActivity.this.dcx.size() == 0) {
                    ScheduleAllTasksActivity.this.dcw.auv();
                }
            }
        });
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        this.dcw.axe();
        aer();
    }

    @Override // com.mimikko.schedule.adapters.ScheduleListAdapter.a
    public void awG() {
        aer();
    }
}
