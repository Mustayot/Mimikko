package com.mimikko.schedule.utils.audiopicker;

import android.support.v4.app.FragmentActivity;

/* compiled from: FileFilter.java */
/* loaded from: classes2.dex */
class f {
    f() {
    }

    static void a(FragmentActivity fragmentActivity, h<AudioFile> hVar) {
        fragmentActivity.getSupportLoaderManager().initLoader(2, null, new g(fragmentActivity, hVar, 2));
    }
}
