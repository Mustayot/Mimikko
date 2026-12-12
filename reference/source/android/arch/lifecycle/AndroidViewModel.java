package android.arch.lifecycle;

import android.annotation.SuppressLint;
import android.app.Application;
import android.support.annotation.NonNull;

/* loaded from: classes.dex */
public class AndroidViewModel extends p {

    @SuppressLint({"StaticFieldLeak"})
    private Application aX;

    public AndroidViewModel(@NonNull Application application) {
        this.aX = application;
    }

    @NonNull
    public <T extends Application> T getApplication() {
        return (T) this.aX;
    }
}
