package com.mimikko.mimikkoui.fetaure_note.activities;

import android.app.ActivityManager;
import android.app.Fragment;
import android.os.Build;
import android.os.Bundle;
import android.support.annotation.Nullable;
import android.support.annotation.RequiresApi;
import com.mimikko.mimikkoui.fetaure_note.c;
import com.mimikko.mimikkoui.note.base.BaseActivity;
import com.mimikko.mimikkoui.note.ui.edit.NoteEditFragment;
import def.bgl;
import def.bhm;

/* loaded from: classes.dex */
public class NoteEditActivity extends BaseActivity {
    private static final String TAG = "NoteEditActivity";
    private static final String cfl = "NoteEditor";
    private NoteEditFragment cfm;

    @Override // com.mimikko.mimikkoui.note.base.BaseActivity
    protected void aca() {
    }

    @Override // com.mimikko.mimikkoui.note.base.BaseActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    protected void onCreate(@Nullable Bundle bundle) {
        overridePendingTransition(c.a.note_open_enter, 0);
        super.onCreate(bundle);
    }

    @Override // com.mimikko.mimikkoui.note.base.BaseActivity
    protected int getLayoutId() {
        return c.l.activity_base_fragment;
    }

    @Override // com.mimikko.mimikkoui.note.base.BaseActivity
    protected void abY() {
        bhm.ac(this);
        bhm.ad(this);
        Fragment findFragmentByTag = getFragmentManager().findFragmentByTag(cfl);
        if (findFragmentByTag instanceof NoteEditFragment) {
            this.cfm = (NoteEditFragment) findFragmentByTag;
        } else {
            this.cfm = new NoteEditFragment();
            getFragmentManager().beginTransaction().add(c.i.fl_base_container, this.cfm, cfl).commit();
        }
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (this.cfm != null) {
            this.cfm.onBackPressed();
        } else {
            super.onBackPressed();
        }
    }

    @Override // android.app.Activity
    @RequiresApi(api = 21)
    public void finish() {
        if (Build.VERSION.SDK_INT >= 21) {
            setExcludeFromRecents(true);
        }
        super.finish();
        overridePendingTransition(0, c.a.note_close_exit);
    }

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
    }

    @RequiresApi(api = 21)
    public void setExcludeFromRecents(boolean z) {
        try {
            int taskId = getTaskId();
            ActivityManager activityManager = (ActivityManager) getSystemService("activity");
            if (activityManager == null) {
                return;
            }
            for (ActivityManager.AppTask appTask : activityManager.getAppTasks()) {
                try {
                    if (appTask.getTaskInfo().id == taskId) {
                        appTask.setExcludeFromRecents(z);
                    }
                } catch (RuntimeException e) {
                    bgl.e(TAG, "setExcludeFromRecents RuntimeException:\n", e);
                }
            }
        } catch (Exception e2) {
            bgl.e(TAG, "setExcludeFromRecents error", e2);
        }
    }
}
