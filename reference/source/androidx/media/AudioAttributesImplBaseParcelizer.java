package androidx.media;

import android.support.annotation.RestrictTo;
import android.support.v4.media.AudioAttributesImplBase;
import androidx.versionedparcelable.e;

@RestrictTo({RestrictTo.Scope.LIBRARY})
/* loaded from: classes.dex */
public final class AudioAttributesImplBaseParcelizer {
    public static AudioAttributesImplBase read(e eVar) {
        AudioAttributesImplBase audioAttributesImplBase = new AudioAttributesImplBase();
        audioAttributesImplBase.mUsage = eVar.readInt(audioAttributesImplBase.mUsage, 1);
        audioAttributesImplBase.mContentType = eVar.readInt(audioAttributesImplBase.mContentType, 2);
        audioAttributesImplBase.mFlags = eVar.readInt(audioAttributesImplBase.mFlags, 3);
        audioAttributesImplBase.mLegacyStream = eVar.readInt(audioAttributesImplBase.mLegacyStream, 4);
        return audioAttributesImplBase;
    }

    public static void write(AudioAttributesImplBase audioAttributesImplBase, e eVar) {
        eVar.b(false, false);
        eVar.c(audioAttributesImplBase.mUsage, 1);
        eVar.c(audioAttributesImplBase.mContentType, 2);
        eVar.c(audioAttributesImplBase.mFlags, 3);
        eVar.c(audioAttributesImplBase.mLegacyStream, 4);
    }
}
