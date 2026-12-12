/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bkn
 * 原始类名 : ScheduleFragment
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bkn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import com.mimikko.mimikkoui.schedule_library.beans.models.ScheduleEntity;
import com.mimikko.schedule.activity.ScheduleActivity;
import com.mimikko.schedule.adapters.ScheduleListAdapter;
import com.mimikko.schedule.c;
import com.mimikko.schedule.d;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;

/* compiled from: ScheduleFragment.java */
/* loaded from: classes3.dex */
public class ScheduleFragment extends BaseFragment implements TaskExecutor.a {
    private static final String TAG = "ScheduleFragment";
    public ScheduleListAdapter dds;
    private List<ScheduleEntity> ddt = new ArrayList();
    private int ddu;
    private ScheduleActivity ddv;

    @Override // def.bfv, android.support.v4.app.Fragment
    public void onAttach(Context context) {
        super.onAttach(context);
        this.ddv = (ScheduleActivity) getActivity();
    }

    @Override // com.mimikko.schedule.d.a
    public void bl(List<ScheduleEntity> list) {
        this.dds.replaceData(list);
        if (list.size() == 0) {
            this.dds.auv();
        }
    }

    @Override // android.support.v4.app.Fragment
    public void onCreate(@Nullable Bundle bundle) {
        super.onCreate(bundle);
        this.ddu = getArguments().getInt("index");
        ((ScheduleActivity) getActivity()).a(this, this.ddu);
        int i = this.ddu / 7;
        Calendar calendar = this.ddv.awO().get(i).get(this.ddu % 7);
        this.dds = new ScheduleListAdapter(getContext());
        this.dds.addAll(this.ddt);
        this.dds.fb(true);
        this.dds.i(calendar);
    }

    @Override // def.bfv
    protected int getLayoutId() {
        return c.l.fragment_schedule_list;
    }

    @Override // android.support.v4.app.Fragment
    public void onViewCreated(@NonNull View view, @Nullable Bundle bundle) {
        super.onViewCreated(view, bundle);
        RecyclerView recyclerView = (RecyclerView) view.findViewById(c.i.fragment_schedule_rcv);
        recyclerView.addItemDecoration(new CommonSpaceItemDecoration(bgt.dip2px(this.mContext, 10.0f)));
        recyclerView.setLayoutManager(new LinearLayoutManager(getContext()));
        recyclerView.setAdapter(this.dds);
        this.dds.b(new com.mimikko.mimikkoui.ui_toolkit_library.adapter.f());
        ((ScheduleActivity) getActivity()).aoW();
    }

    @Override // android.support.v4.app.Fragment
    public void setUserVisibleHint(boolean z) {
        super.setUserVisibleHint(z);
        if (z || this.dds == null) {
            return;
        }
        this.dds.Gc();
    }

    @Override // android.support.v4.app.Fragment
    public void onDestroy() {
        if (!isDestroyed()) {
            ((ScheduleActivity) getActivity()).b(this, this.ddu);
        }
        super.onDestroy();
    }

    public void Gc() {
        if (this.dds != null) {
            this.dds.Gc();
        }
    }
}
