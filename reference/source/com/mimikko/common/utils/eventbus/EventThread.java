package com.mimikko.common.utils.eventbus;

import io.reactivex.Scheduler;
import io.reactivex.android.schedulers.AndroidSchedulers;

/* loaded from: classes.dex */
public enum EventThread {
    MAIN_THREAD,
    NEW_THREAD,
    IO,
    COMPUTATION,
    TRAMPOLINE;

    public static Scheduler getScheduler(EventThread eventThread) {
        switch (eventThread) {
        }
        return AndroidSchedulers.mainThread();
    }
}
