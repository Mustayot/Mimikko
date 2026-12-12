package com.jungle.mediaplayer.recorder;

/* loaded from: classes.dex */
public interface RecorderListener {

    public enum Error {
        StartFailed,
        RecordInternalFailed,
        NoRecordPermission,
        NoAudioOutputFile
    }

    void Qu();

    void Qv();

    void a(Error error);
}
