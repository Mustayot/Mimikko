package com.mimikko.schedule.adapters;

import android.support.annotation.Nullable;
import com.chad.library.adapter.base.BaseViewHolder;
import com.mimikko.mimikkoui.schedule_library.enums.ScheduleType;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.BaseRecyclerAdapter;
import com.mimikko.schedule.c;
import java.util.List;

/* loaded from: classes2.dex */
public class ScheduleNewTaskListAdapter extends BaseRecyclerAdapter<ScheduleType> {
    public ScheduleNewTaskListAdapter(@Nullable List<ScheduleType> list) {
        super(c.l.item_schedule_new_task, list);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.chad.library.adapter.base.BaseQuickAdapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void convert(BaseViewHolder baseViewHolder, ScheduleType scheduleType) {
        baseViewHolder.setImageResource(c.i.new_task_image, scheduleType.getIconResId()).setText(c.i.new_task_description, scheduleType.getLabelResId());
    }
}
