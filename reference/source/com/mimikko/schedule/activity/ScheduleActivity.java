package com.mimikko.schedule.activity;

import android.content.res.ColorStateList;
import android.os.Build;
import android.os.Bundle;
import android.support.design.widget.FloatingActionButton;
import android.support.v4.app.Fragment;
import android.support.v4.app.FragmentPagerAdapter;
import android.support.v4.content.ContextCompat;
import android.support.v4.view.ViewPager;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.PagerSnapHelper;
import android.support.v7.widget.RecyclerView;
import android.util.SparseArray;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.TextView;
import com.mimikko.mimikkoui.schedule_library.beans.models.ScheduleEntity;
import com.mimikko.mimikkoui.schedule_library.utils.ScheduleUtils;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.schedule.adapters.ScheduleListAdapter;
import com.mimikko.schedule.adapters.ScheduleTabLayoutAdapter;
import com.mimikko.schedule.c;
import com.mimikko.schedule.d;
import def.atr;
import def.bgl;
import def.bgs;
import def.bhm;
import def.bja;
import def.bkn;
import def.bkr;
import def.bra;
import def.brc;
import def.ff;
import io.reactivex.Observer;
import io.reactivex.disposables.Disposable;
import io.requery.meta.n;
import io.requery.v;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;
import java.util.Locale;

@ff(path = "/schedule/main")
/* loaded from: classes2.dex */
public class ScheduleActivity extends BaseSkinActivity implements ScheduleListAdapter.a, ScheduleTabLayoutAdapter.a, d.b {
    private static final String TAG = "ScheduleActivity";
    public static final String dcb = "has_showed_hot_area";
    public static final int dcc = 7;
    private static final int dcd = 4;
    public static Calendar dcf;
    private ViewPager bYc;
    private RecyclerView dch;
    private ScheduleTabLayoutAdapter dci;
    private FloatingActionButton dcj;
    private TextView dck;
    private TextView dcl;
    private TextView dcm;
    private bra<v> dcn;
    private int dco;
    private Calendar dcp;
    private int dcq;
    private FragmentPagerAdapter dcr;
    private List<ScheduleEntity> dce = new ArrayList();
    private List<Calendar> dcg = new ArrayList();
    private List<SparseArray<Calendar>> dcs = new ArrayList();
    private SparseArray<bkn> dct = new SparseArray<>();
    private SparseArray<d.a> dcu = new SparseArray<>();

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int abX() {
        return 0;
    }

    @Override // com.mimikko.schedule.adapters.ScheduleListAdapter.a
    public void awG() {
        awL();
        aoW();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return c.l.activity_schedule;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void abY() {
        super.abY();
        awH();
        bkr.a(this, dcb, c.i.activity_main, c.h.schedule_hot_area_bg, c.f.toolbarBackgroundCustom);
        this.dcl = (TextView) findViewById(c.i.schedule_year_and_month);
        this.dck = (TextView) findViewById(c.i.schedule_day);
        this.dcm = (TextView) findViewById(c.i.schedule_week_day);
        this.dcj = (FloatingActionButton) findViewById(c.i.schedule_fab);
        this.dch = (RecyclerView) findViewById(c.i.rcv_tab_layout);
        this.dch.setItemAnimator(null);
        this.dch.setLayoutManager(new LinearLayoutManager(this, 0, false));
        this.bYc = (ViewPager) findViewById(c.i.viewPager);
    }

    private void awH() {
        View findViewById = findViewById(c.i.schedule_toolbar);
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) findViewById.getLayoutParams();
        marginLayoutParams.setMargins(marginLayoutParams.leftMargin, bhm.fn(this), marginLayoutParams.rightMargin, marginLayoutParams.bottomMargin);
        findViewById.setLayoutParams(marginLayoutParams);
        if (Build.VERSION.SDK_INT >= 21) {
            Window window = getWindow();
            window.addFlags(Integer.MIN_VALUE);
            window.setStatusBarColor(bja.auY().avd() ? ContextCompat.getColor(this, c.f.toolbarBackgroundCustom) : bja.auY().getSkinThemeColor());
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(int i, int i2, int i3, int i4) {
        super.o(i, i2, i3, i4);
        this.dcj.setBackgroundTintList(ColorStateList.valueOf(i));
        if (bja.auY().avd()) {
            findViewById(c.i.schedule_toolbar).setBackgroundColor(ContextCompat.getColor(this, c.f.toolbarBackgroundCustom));
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void aca() {
        awK();
        this.dcn = ScheduleUtils.getScheduleDataStore(this);
        dcf = Calendar.getInstance();
        dcf.setTime(this.dcp.getTime());
        this.dcg = bkr.a(dcf, 28);
        awL();
        awJ();
        awI();
        new PagerSnapHelper().attachToRecyclerView(this.dch);
        ot(g(dcf));
    }

    private void awI() {
        this.dcs.add(bkr.j(this.dcp));
        for (int i = 1; i < 4; i++) {
            Calendar calendar = Calendar.getInstance();
            calendar.setTime(this.dcs.get(i - 1).get(6).getTime());
            calendar.set(6, calendar.get(6) + 1);
            this.dcs.add(bkr.j(calendar));
        }
        this.dci = new ScheduleTabLayoutAdapter(this, this.dcs, this.dce);
        this.dci.a(this);
        this.dch.setAdapter(this.dci);
        this.dch.setLayoutManager(new LinearLayoutManager(this, 0, false));
    }

    private void awJ() {
        this.dcr = new FragmentPagerAdapter(getSupportFragmentManager()) { // from class: com.mimikko.schedule.activity.ScheduleActivity.1
            @Override // android.support.v4.view.PagerAdapter
            public int getCount() {
                return 28;
            }

            @Override // android.support.v4.app.FragmentPagerAdapter
            public Fragment getItem(int i) {
                bkn bknVar = new bkn();
                Bundle bundle = new Bundle();
                bundle.putInt("index", i);
                bknVar.setArguments(bundle);
                ScheduleActivity.this.dct.append(i, bknVar);
                bgl.d(ScheduleActivity.TAG, "fragment " + bknVar + " , position " + i);
                return bknVar;
            }
        };
        this.bYc.setAdapter(this.dcr);
        this.bYc.setCurrentItem(this.dcp.get(7) - 1);
        this.dcq = this.dcp.get(7) - 1;
    }

    private void awK() {
        this.dcp = Calendar.getInstance(Locale.getDefault());
        this.dcp.set(11, 0);
        this.dcp.set(12, 0);
        this.dcp.set(13, 0);
        this.dcp.set(14, 0);
    }

    private void awL() {
        ((brc) this.dcn.a(ScheduleEntity.class, new n[0]).get()).aJl().sorted(bkr.axh()).subscribe(new Observer<ScheduleEntity>() { // from class: com.mimikko.schedule.activity.ScheduleActivity.2
            @Override // io.reactivex.Observer
            public void onComplete() {
            }

            @Override // io.reactivex.Observer
            public void onError(Throwable th) {
            }

            @Override // io.reactivex.Observer
            public void onSubscribe(Disposable disposable) {
                ScheduleActivity.this.dce.clear();
            }

            @Override // io.reactivex.Observer
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onNext(ScheduleEntity scheduleEntity) {
                if (scheduleEntity.getType().isVisible()) {
                    ScheduleActivity.this.dce.add(scheduleEntity);
                }
            }
        });
    }

    private int g(Calendar calendar) {
        int i = this.dcp.get(7);
        if (calendar.getTimeInMillis() > this.dcp.getTimeInMillis()) {
            return (bgs.b(calendar, this.dcp) + i) - 1;
        }
        return calendar.get(7) - 1;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        super.acf();
        findViewById(c.i.schedule_go_back_to_list).setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleActivity$GJaNisZ0AbpDkCzff8yPopY-Hio
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ScheduleActivity.this.bI(view);
            }
        });
        this.dcj.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleActivity$Dvr_X9fXkSqZj0Str4qcbsOfiJc
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ScheduleActivity.this.aL(view);
            }
        });
        this.bYc.addOnPageChangeListener(new ViewPager.OnPageChangeListener() { // from class: com.mimikko.schedule.activity.ScheduleActivity.3
            @Override // android.support.v4.view.ViewPager.OnPageChangeListener
            public void onPageScrollStateChanged(int i) {
            }

            @Override // android.support.v4.view.ViewPager.OnPageChangeListener
            public void onPageScrolled(int i, float f, int i2) {
            }

            @Override // android.support.v4.view.ViewPager.OnPageChangeListener
            public void onPageSelected(int i) {
                if (ScheduleActivity.this.dcq != i) {
                    ScheduleActivity.dcf.set(6, ScheduleActivity.dcf.get(6) - (ScheduleActivity.this.dcq - i));
                    ScheduleActivity.this.ot(i);
                }
            }
        });
        findViewById(c.i.schedule_hot_key).setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.schedule.activity.-$$Lambda$ScheduleActivity$BLWRlbHFf1ZzHDOVQvJraBSxblU
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ScheduleActivity.this.aU(view);
            }
        });
        this.dch.addOnScrollListener(new RecyclerView.OnScrollListener() { // from class: com.mimikko.schedule.activity.ScheduleActivity.4
            @Override // android.support.v7.widget.RecyclerView.OnScrollListener
            public void onScrollStateChanged(RecyclerView recyclerView, int i) {
                int findFirstCompletelyVisibleItemPosition;
                if (i != 0 || (findFirstCompletelyVisibleItemPosition = ((LinearLayoutManager) recyclerView.getLayoutManager()).findFirstCompletelyVisibleItemPosition()) < 0) {
                    return;
                }
                ScheduleActivity.this.dco = findFirstCompletelyVisibleItemPosition;
                ScheduleActivity.this.dci.notifyDataSetChanged();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bI(View view) {
        this.dct.get(this.bYc.getCurrentItem()).Gc();
        finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aL(View view) {
        awN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aU(View view) {
        awM();
    }

    private void awM() {
        if (bkr.f(dcf, this.dcp)) {
            return;
        }
        dcf.setTime(this.dcp.getTime());
        ot(g(dcf));
    }

    private void awN() {
        atr.XL().eA("/schedule/newtask").cn(this);
    }

    public void a(d.a aVar, int i) {
        this.dcu.put(i, aVar);
    }

    public void b(d.a aVar, int i) {
        if (this.dcu.get(i) != null) {
            this.dcu.remove(i);
        }
    }

    @Override // com.mimikko.schedule.d.b
    public void aoW() {
        for (int i = 0; i < this.dcu.size(); i++) {
            int keyAt = this.dcu.keyAt(i);
            this.dcu.get(keyAt).bl(bkr.a(this.dcg.get(keyAt), this.dce));
        }
    }

    @Override // com.mimikko.schedule.adapters.ScheduleTabLayoutAdapter.a
    public void h(Calendar calendar) {
        dcf.setTime(calendar.getTime());
        ot(g(calendar));
    }

    public void ot(int i) {
        this.dcl.setText(String.format(Locale.CHINA, "%d,%s月", Integer.valueOf(dcf.get(1)), bkr.oB(dcf.get(2) + 1)));
        this.dck.setText(bkr.oB(dcf.get(5)));
        this.dcm.setText(bkr.m(dcf));
        int i2 = i / 7;
        if (i2 != this.dco) {
            this.dco = i2;
            this.dch.scrollToPosition(i2);
        }
        this.dcq = i;
        this.dci.notifyDataSetChanged();
        this.bYc.setCurrentItem(i);
    }

    public List<SparseArray<Calendar>> awO() {
        return this.dcs;
    }
}
