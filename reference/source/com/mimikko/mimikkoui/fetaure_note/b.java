package com.mimikko.mimikkoui.fetaure_note;

import android.app.Activity;
import android.content.Context;
import android.support.annotation.NonNull;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import com.mimikko.mimikkoui.fetaure_note.c;
import com.mimikko.mimikkoui.fetaure_note.fragments.NoteMainFragment;
import com.mimikko.mimikkoui.launcher_info_assistent.providers.d;
import def.axs;
import def.bgl;
import def.bgx;

/* compiled from: NoteListPlugin.java */
/* loaded from: classes.dex */
public class b implements d {
    private static final String TAG = "NoteListPlugin";
    private static final String cfh = "fragment_note_list";
    private NoteMainFragment cfi;
    protected boolean cfj;
    private boolean cfk = false;
    private Activity mActivity;
    private ViewGroup mContainer;

    public b(@NonNull Context context, ViewGroup viewGroup) {
        bgl.d(TAG, " init");
        this.mActivity = (Activity) context;
        this.mContainer = (ViewGroup) LayoutInflater.from(context).inflate(c.l.layout_note_list_container, viewGroup, false);
    }

    public void agF() {
        if (this.cfi == null) {
            this.cfi = (NoteMainFragment) this.mActivity.getFragmentManager().findFragmentByTag(cfh);
        }
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistent.providers.d
    public View getView() {
        return this.mContainer;
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistent.providers.d
    public void agG() {
        bgl.d(TAG, "NoteListPlugin onShow mNoteListFragment=" + this.cfi);
        agF();
        this.mActivity.getWindow().setSoftInputMode(16);
        this.cfk = true;
        if (this.cfi != null) {
            this.cfi.setUserVisibleHint(true);
            axs.a(this.mActivity, this.cfi);
        }
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistent.providers.d
    public void onHide() {
        bgl.d(TAG, " onHide mNoteListFragment=" + this.cfi);
        this.cfk = false;
        this.mActivity.getWindow().setSoftInputMode(32);
        this.cfj = false;
        if (this.cfi != null) {
            this.cfi.aoJ();
            bgx.hide(this.mContainer);
            this.cfi.setUserVisibleHint(false);
            if (this.mActivity != null) {
                axs.w(this.mActivity);
            }
        }
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistent.providers.d
    public void aZ(float f) {
        agF();
        if (this.cfi == null || this.cfj || f <= 0.0f) {
            return;
        }
        bgl.d(TAG, "onDrawSlide slideOffset=" + f);
        this.cfj = true;
        this.cfi.aoM();
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistent.providers.d
    public void onResume() {
        bgl.d(TAG, "onResume mNoteListFragment=" + this.cfi);
        if (this.cfi != null && this.cfk) {
            this.cfi.setUserVisibleHint(true);
        }
        if (this.mActivity != null) {
            axs.v(this.mActivity);
        }
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistent.providers.d
    public boolean kR() {
        return this.cfi != null && this.cfi.kR();
    }
}
