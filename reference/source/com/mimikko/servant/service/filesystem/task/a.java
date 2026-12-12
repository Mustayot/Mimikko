package com.mimikko.servant.service.filesystem.task;

import android.content.Context;
import android.content.Intent;
import android.support.annotation.NonNull;
import android.support.v4.content.LocalBroadcastManager;
import com.mimikko.servant.service.filesystem.FileManagerService;
import com.mimikko.servant.service.filesystem.task.FileTaskInfo;
import def.bgl;
import def.bla;
import def.blb;
import def.blc;

/* compiled from: AbstractFileTask.java */
/* loaded from: classes2.dex */
public abstract class a implements blc {
    private static final String TAG = "AbstractFileTask";
    private long djA = 0;
    private FileTaskInfo.Status djB = null;
    private final FileTaskInfo djz;
    protected Context mContext;

    protected void onDismissed() {
    }

    @Override // def.blc
    public void onStart() {
    }

    public a(@NonNull Context context, @NonNull FileTaskInfo fileTaskInfo) {
        this.mContext = context.getApplicationContext();
        this.djz = fileTaskInfo;
    }

    public final void start() {
        ayx();
    }

    public final void restart() {
        onStart();
    }

    public void pause() {
        if (this.djz.ayF() == FileTaskInfo.Status.PROGRESS) {
            onPause();
        }
    }

    public final void cancel() {
        onCancel();
    }

    @Override // def.blc
    public void ayx() {
        this.djz.a(FileTaskInfo.Status.PREPARE_BEGIN);
        ayy();
    }

    @Override // def.blc
    public void onPrepareComplete() {
        this.djz.a(FileTaskInfo.Status.PREPARE_COMPLETE);
        ayy();
    }

    @Override // def.blc
    public void y(long j, long j2) {
        if (this.djz.ayD() > j2) {
            j += this.djz.ayD() - j2;
        } else {
            this.djz.cP(j2);
        }
        this.djz.cQ(j);
        this.djz.a(FileTaskInfo.Status.PROGRESS);
        ayy();
    }

    @Override // def.blc
    public void onPause() {
        bgl.e(TAG, " onPause .");
        this.djz.a(FileTaskInfo.Status.PAUSE);
        ayy();
    }

    @Override // def.blc
    public void onComplete() {
        bgl.e(TAG, " onComplete .");
        if (this.djz.ayF() == FileTaskInfo.Status.ERROR) {
            return;
        }
        this.djz.a(FileTaskInfo.Status.COMPLETE);
        ayy();
        dismiss();
    }

    @Override // def.blc
    public void onCancel() {
        bgl.e(TAG, " onCancel .");
        this.djz.a(FileTaskInfo.Status.ERROR);
        ayy();
        dismiss();
    }

    @Override // def.blc
    public void onError(Throwable th) {
        bgl.e(TAG, " onError .", th);
        th.printStackTrace();
        this.djz.a(FileTaskInfo.Status.ERROR);
        ayy();
        dismiss();
    }

    private void dismiss() {
        onDismissed();
    }

    private void ayy() {
        long currentTimeMillis = System.currentTimeMillis();
        if (this.djz.ayF() != this.djB || currentTimeMillis - this.djA >= 200) {
            Intent intent = new Intent();
            intent.setAction(FileManagerService.dji);
            intent.putExtra(FileManagerService.djj, this.djz);
            LocalBroadcastManager.getInstance(this.mContext).sendBroadcast(intent);
            this.djA = currentTimeMillis;
            this.djB = this.djz.ayF();
        }
    }

    public static int i(@NonNull FileTaskInfo fileTaskInfo) {
        return (int) (((fileTaskInfo.ayE() * 1.0f) / (fileTaskInfo.ayD() > 0 ? fileTaskInfo.ayD() : 1L)) * 100.0f);
    }

    public FileTaskInfo ayz() {
        return this.djz;
    }

    /* compiled from: AbstractFileTask.java */
    /* renamed from: com.mimikko.servant.service.filesystem.task.a$a, reason: collision with other inner class name */
    public static class C0087a {
        private FileTaskInfo djC;
        private Context mContext;

        public C0087a(@NonNull Context context) {
            this.mContext = context;
        }

        public C0087a jK(@NonNull String str) {
            this.djC.setUrl(str);
            return this;
        }

        public C0087a jL(@NonNull String str) {
            this.djC.setTag(str);
            return this;
        }

        public C0087a jM(@NonNull String str) {
            this.djC.jN(str);
            return this;
        }

        public C0087a a(@NonNull FileTaskInfo.Type type) {
            this.djC.b(type);
            return this;
        }

        public C0087a j(FileTaskInfo fileTaskInfo) {
            this.djC = fileTaskInfo;
            return this;
        }

        public a ayA() {
            if (this.djC.getUrl() != null && this.djC.getTag() != null && this.djC.ayC() != null) {
                switch (this.djC.ayC()) {
                    case DOWNLOAD:
                        return new blb(this.mContext, this.djC);
                    case UNZIP:
                        return new bla(this.mContext, this.djC);
                }
            }
            return null;
        }
    }
}
