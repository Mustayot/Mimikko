package com.mimikko.mimikkoui.task;

import android.R;
import android.content.Context;
import android.content.DialogInterface;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import com.mimikko.mimikkoui.task.d;
import def.bfz;
import def.bgl;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: GuideTaskManager.java */
/* loaded from: classes2.dex */
public class b {
    private static final String TAG = "GuideTaskManager";
    private final List<TaskEvent> cOS = new ArrayList();
    private c cOT;
    private e cOU;

    /* compiled from: GuideTaskManager.java */
    private static class a {
        private static final b cOV = new b();

        private a() {
        }
    }

    public static b asG() {
        return a.cOV;
    }

    public boolean nt(int i) {
        return TaskType.hasSupportedTask(i);
    }

    public void a(e eVar) {
        this.cOU = eVar;
    }

    public void asH() {
        h.asN();
        this.cOS.clear();
    }

    private void asI() {
        h.asN();
        if (this.cOS.isEmpty()) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        for (TaskEvent taskEvent : this.cOS) {
            if (!taskEvent.isFinished() || !taskEvent.awardTask) {
                arrayList.add(taskEvent);
            }
        }
        if (arrayList.isEmpty()) {
            return;
        }
        bgl.d(TAG, "clearUnFinishedTask: " + arrayList);
        this.cOS.removeAll(arrayList);
    }

    @Nullable
    public TaskEvent a(String str, int i, boolean z) {
        TaskEvent taskEvent;
        h.asN();
        asI();
        TaskType fromId = TaskType.fromId(i);
        if (fromId != null) {
            taskEvent = new TaskEvent(str, fromId);
            this.cOS.add(taskEvent);
        } else {
            taskEvent = null;
        }
        if (taskEvent != null) {
            taskEvent.awardTask = z;
        }
        return taskEvent;
    }

    @Nullable
    public TaskEvent c(@Nullable TaskType taskType) {
        if (taskType == null) {
            return null;
        }
        if (h.asM()) {
            for (TaskEvent taskEvent : this.cOS) {
                if (taskEvent.taskId == taskType.taskId) {
                    return taskEvent;
                }
            }
            if (!taskType.showFirst || h.nw(taskType.taskId)) {
                return null;
            }
            bgl.d(TAG, "findTaskEvent auto shown guide taskId=" + taskType.taskId);
            TaskEvent taskEvent2 = new TaskEvent(taskType);
            taskEvent2.isAutoGuide = true;
            this.cOS.add(taskEvent2);
            return taskEvent2;
        }
        return g.c(taskType);
    }

    public boolean nu(int i) {
        TaskEvent c = c(TaskType.fromId(i));
        if (c == null) {
            return false;
        }
        return c.isFinished();
    }

    public boolean a(@Nullable TaskType taskType, int i) {
        if (asJ()) {
            bgl.e(TAG, "shouldShowTask: allready has taskEvent= " + this.cOT.asL());
            return false;
        }
        TaskEvent c = c(taskType);
        return c != null && c.progress + 1 == i;
    }

    public boolean a(@NonNull TaskType taskType, @Nullable Context context) {
        return a(c(taskType), context);
    }

    private boolean a(@Nullable TaskEvent taskEvent, @Nullable Context context) {
        if (taskEvent == null) {
            return false;
        }
        a(taskEvent);
        if (context != null) {
            return a(context, taskEvent);
        }
        return true;
    }

    public boolean d(@NonNull TaskType taskType) {
        TaskEvent c = c(taskType);
        if (c == null) {
            return false;
        }
        return a(c);
    }

    private boolean a(@NonNull TaskEvent taskEvent) {
        a(taskEvent, taskEvent.max + 1);
        return true;
    }

    public boolean a(@NonNull Context context, @NonNull TaskType taskType) {
        TaskEvent c = c(taskType);
        if (c == null) {
            return false;
        }
        return a(context, c);
    }

    private boolean a(@NonNull final Context context, @NonNull TaskEvent taskEvent) {
        if (!taskEvent.isFinished() || taskEvent.isAutoGuide || taskEvent.isTiped) {
            return false;
        }
        taskEvent.isTiped = true;
        if (!h.asM()) {
            g.b(taskEvent);
        }
        if (taskEvent.awardTask) {
            new bfz.a(context).nR(d.h.ic_prompt_success_100dp).n("恭喜您完成该任务，去领取奖励吧！").b(R.string.cancel, (DialogInterface.OnClickListener) null).a(R.string.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.mimikkoui.task.-$$Lambda$b$N7FVkYFRNnN4QNapiHTyw2otpkw
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    b.this.c(context, dialogInterface, i);
                }
            }).atN();
        } else {
            new bfz.a(context).nR(d.h.ic_prompt_success_100dp).n("恭喜您复习完该任务，是否回到任务中心？").b(R.string.cancel, (DialogInterface.OnClickListener) null).a(R.string.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.mimikkoui.task.-$$Lambda$b$VlztRNvrSFchGeoHokw4S1WeE-I
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    b.this.b(context, dialogInterface, i);
                }
            }).atN();
            d(taskEvent);
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(Context context, DialogInterface dialogInterface, int i) {
        if (this.cOU != null) {
            this.cOU.goTaskCenter(context);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(Context context, DialogInterface dialogInterface, int i) {
        if (this.cOU != null) {
            this.cOU.goTaskCenter(context);
        }
    }

    public boolean a(@Nullable TaskEvent taskEvent, int i) {
        if (taskEvent == null) {
            return false;
        }
        taskEvent.progress = i;
        if (!h.asM()) {
            return g.b(taskEvent, i);
        }
        if (!taskEvent.isFinished() || !taskEvent.isAutoGuide) {
            return true;
        }
        d(taskEvent);
        bgl.d(TAG, "updateTaskEventProgress auto shown guide remove taskEvent=" + taskEvent);
        h.nx(taskEvent.taskId);
        return true;
    }

    public boolean b(TaskEvent taskEvent) {
        h.asN();
        TaskEvent c = c(TaskType.fromId(taskEvent.taskId));
        if (c == null) {
            bgl.d(TAG, "updateTaskEvent: can not find taskEvent = " + taskEvent);
            return false;
        }
        c.progress = taskEvent.progress;
        c.isTiped = taskEvent.isTiped;
        c.missionId = taskEvent.missionId;
        c.max = taskEvent.max;
        c.awardTask = taskEvent.awardTask;
        c.path = taskEvent.path;
        return true;
    }

    private boolean c(@NonNull TaskEvent taskEvent) {
        return taskEvent.progress == taskEvent.max;
    }

    public boolean b(@NonNull TaskType taskType, Context context) {
        TaskEvent c = c(taskType);
        if (c == null || !c(c)) {
            return false;
        }
        return a(c, context);
    }

    public boolean e(@NonNull TaskType taskType) {
        TaskEvent c = c(taskType);
        if (c != null) {
            return c(c);
        }
        return false;
    }

    public boolean d(TaskEvent taskEvent) {
        bgl.d(TAG, "removeTask TaskEvent=" + taskEvent);
        if (h.asM()) {
            return this.cOS.remove(taskEvent);
        }
        return g.e(taskEvent);
    }

    public void hT(String str) {
        TaskEvent taskEvent;
        h.asN();
        Iterator<TaskEvent> it = this.cOS.iterator();
        while (true) {
            if (!it.hasNext()) {
                taskEvent = null;
                break;
            } else {
                taskEvent = it.next();
                if (TextUtils.equals(taskEvent.missionId, str)) {
                    break;
                }
            }
        }
        d(taskEvent);
    }

    public boolean asJ() {
        return this.cOT != null;
    }

    public boolean fJ(Context context) {
        return this.cOT != null && this.cOT.getContext() == context;
    }

    public c fK(Context context) {
        if (fJ(context)) {
            return this.cOT;
        }
        return null;
    }

    public void a(c cVar) {
        this.cOT = cVar;
    }

    public void b(c cVar) {
        if (cVar == this.cOT) {
            this.cOT = null;
        }
    }
}
