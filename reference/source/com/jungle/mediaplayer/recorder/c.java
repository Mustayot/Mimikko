package com.jungle.mediaplayer.recorder;

import android.app.Activity;
import android.content.Context;
import android.media.MediaRecorder;
import android.support.v4.content.ContextCompat;
import android.text.TextUtils;
import com.jungle.mediaplayer.recorder.RecorderListener;
import com.jungle.mediaplayer.recorder.b;
import java.io.File;

/* compiled from: SystemImplAudioRecorder.java */
/* loaded from: classes.dex */
public class c extends a implements b.a {
    protected MediaRecorder brv;
    protected boolean brw;

    public c(RecorderListener recorderListener) {
        super(recorderListener, null);
        this.brw = false;
    }

    public c(RecorderListener recorderListener, b bVar) {
        super(recorderListener, bVar);
        this.brw = false;
    }

    @Override // com.jungle.mediaplayer.recorder.a
    public boolean bv(Context context) {
        if ((context instanceof Activity) && ContextCompat.checkSelfPermission((Activity) context, "android.permission.RECORD_AUDIO") != 0 && this.brt != null) {
            this.brt.a(new String[]{"android.permission.RECORD_AUDIO"}, this);
            return true;
        }
        return Qw();
    }

    @Override // com.jungle.mediaplayer.recorder.b.a
    public void Qt() {
        Qw();
    }

    private void dk(String str) {
        try {
            new File(str).delete();
        } catch (Throwable th) {
            th.printStackTrace();
        }
    }

    private boolean Qw() {
        if (TextUtils.isEmpty(this.brr)) {
            this.brs.a(RecorderListener.Error.NoAudioOutputFile);
            return false;
        }
        try {
            Qx();
            this.brw = false;
            dk(this.brr);
            this.brv.setOutputFile(this.brr);
            try {
                this.brv.prepare();
                this.brv.start();
                this.brw = true;
                if (this.brs != null) {
                    this.brs.Qu();
                }
                return true;
            } catch (Exception e) {
                e.printStackTrace();
                if (this.brs != null) {
                    this.brs.a(RecorderListener.Error.StartFailed);
                }
                return false;
            }
        } catch (Exception e2) {
            e2.printStackTrace();
            if (this.brs != null) {
                this.brs.a(RecorderListener.Error.StartFailed);
            }
            return false;
        }
    }

    private void Qx() {
        if (this.brv != null) {
            this.brv.release();
        }
        this.brv = new MediaRecorder();
        this.brv.setOnErrorListener(new MediaRecorder.OnErrorListener() { // from class: com.jungle.mediaplayer.recorder.c.1
            @Override // android.media.MediaRecorder.OnErrorListener
            public void onError(MediaRecorder mediaRecorder, int i, int i2) {
                c.this.brw = false;
                if (c.this.brs != null) {
                    c.this.brs.a(RecorderListener.Error.RecordInternalFailed);
                }
            }
        });
        Qy();
    }

    protected void Qy() {
        this.brv.setAudioSource(1);
        this.brv.setOutputFormat(2);
        this.brv.setAudioEncoder(3);
        this.brv.setAudioChannels(1);
        this.brv.setAudioSamplingRate(16000);
        this.brv.setAudioEncodingBitRate(44100);
    }

    @Override // com.jungle.mediaplayer.recorder.a
    public boolean Qs() {
        if (this.brv != null) {
            try {
                this.brv.stop();
            } catch (Exception e) {
                e.printStackTrace();
            }
            this.brv = null;
        }
        this.brw = false;
        if (this.brs == null) {
            return true;
        }
        this.brs.Qv();
        return true;
    }

    @Override // com.jungle.mediaplayer.recorder.a
    public boolean Qr() {
        return this.brw;
    }

    @Override // com.jungle.mediaplayer.recorder.a
    public void destroy() {
        if (this.brw) {
            Qs();
        }
        if (this.brv != null) {
            try {
                this.brv.stop();
                this.brv.reset();
                this.brv.release();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
