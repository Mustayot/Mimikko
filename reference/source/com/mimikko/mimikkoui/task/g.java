package com.mimikko.mimikkoui.task;

import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;

/* compiled from: TaskResolver.java */
/* loaded from: classes2.dex */
public class g {
    public static Uri CONTENT_URI = null;
    public static final String EXTRA_INDEX = "index";
    public static final String EZ = "value";
    public static final String cPA = "method_update_task_event";
    public static final String cPB = "method_remove_task_event";
    public static final String cPy = "method_find_task_event";
    public static final String cPz = "method_update_task_event_step";
    public static Context mAppContext;

    public static void init(@NonNull Context context, String str) {
        mAppContext = context;
        CONTENT_URI = Uri.parse("content://" + str);
    }

    @Nullable
    static Bundle a(@NonNull Context context, String str, Bundle bundle) {
        try {
            return context.getContentResolver().call(CONTENT_URI, str, (String) null, bundle);
        } catch (Exception unused) {
            return null;
        }
    }

    static TaskEvent c(@NonNull TaskType taskType) {
        Bundle bundle = new Bundle();
        bundle.putInt("value", taskType.taskId);
        Bundle a = a(mAppContext, cPy, bundle);
        if (a == null) {
            return null;
        }
        a.setClassLoader(TaskEvent.class.getClassLoader());
        return (TaskEvent) a.getParcelable("value");
    }

    static boolean b(@NonNull TaskEvent taskEvent, int i) {
        Bundle bundle = new Bundle();
        bundle.putInt("value", taskEvent.taskId);
        bundle.putInt("index", i);
        Bundle a = a(mAppContext, cPz, bundle);
        if (a == null) {
            return false;
        }
        boolean z = a.getBoolean("value");
        if (z) {
            taskEvent.progress = i;
        }
        return z;
    }

    static boolean b(@NonNull TaskEvent taskEvent) {
        Bundle bundle = new Bundle();
        bundle.setClassLoader(TaskEvent.class.getClassLoader());
        bundle.putParcelable("value", taskEvent);
        Bundle a = a(mAppContext, cPA, bundle);
        if (a != null) {
            return a.getBoolean("value");
        }
        return false;
    }

    static boolean e(@NonNull TaskEvent taskEvent) {
        Bundle bundle = new Bundle();
        bundle.setClassLoader(TaskEvent.class.getClassLoader());
        bundle.putParcelable("value", taskEvent);
        Bundle a = a(mAppContext, cPB, bundle);
        if (a != null) {
            return a.getBoolean("value");
        }
        return false;
    }
}
