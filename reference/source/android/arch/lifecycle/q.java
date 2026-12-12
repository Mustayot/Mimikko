package android.arch.lifecycle;

import android.app.Application;
import android.support.annotation.MainThread;
import android.support.annotation.NonNull;
import java.lang.reflect.InvocationTargetException;

/* compiled from: ViewModelProvider.java */
/* loaded from: classes.dex */
public class q {
    private static final String bV = "android.arch.lifecycle.ViewModelProvider.DefaultKey";
    private final b bW;
    private final r mViewModelStore;

    /* compiled from: ViewModelProvider.java */
    public interface b {
        @NonNull
        <T extends p> T create(@NonNull Class<T> cls);
    }

    public q(@NonNull s sVar, @NonNull b bVar) {
        this(sVar.getViewModelStore(), bVar);
    }

    public q(@NonNull r rVar, @NonNull b bVar) {
        this.bW = bVar;
        this.mViewModelStore = rVar;
    }

    @NonNull
    @MainThread
    public <T extends p> T i(@NonNull Class<T> cls) {
        String canonicalName = cls.getCanonicalName();
        if (canonicalName == null) {
            throw new IllegalArgumentException("Local and anonymous classes can not be ViewModels");
        }
        return (T) b("android.arch.lifecycle.ViewModelProvider.DefaultKey:" + canonicalName, cls);
    }

    @NonNull
    @MainThread
    public <T extends p> T b(@NonNull String str, @NonNull Class<T> cls) {
        T t = (T) this.mViewModelStore.k(str);
        if (cls.isInstance(t)) {
            return t;
        }
        T t2 = (T) this.bW.create(cls);
        this.mViewModelStore.a(str, t2);
        return t2;
    }

    /* compiled from: ViewModelProvider.java */
    public static class c implements b {
        @Override // android.arch.lifecycle.q.b
        @NonNull
        public <T extends p> T create(@NonNull Class<T> cls) {
            try {
                return cls.newInstance();
            } catch (IllegalAccessException e) {
                throw new RuntimeException("Cannot create an instance of " + cls, e);
            } catch (InstantiationException e2) {
                throw new RuntimeException("Cannot create an instance of " + cls, e2);
            }
        }
    }

    /* compiled from: ViewModelProvider.java */
    public static class a extends c {
        private static a bX;
        private Application aX;

        @NonNull
        public static a a(@NonNull Application application) {
            if (bX == null) {
                bX = new a(application);
            }
            return bX;
        }

        public a(@NonNull Application application) {
            this.aX = application;
        }

        @Override // android.arch.lifecycle.q.c, android.arch.lifecycle.q.b
        @NonNull
        public <T extends p> T create(@NonNull Class<T> cls) {
            if (AndroidViewModel.class.isAssignableFrom(cls)) {
                try {
                    return cls.getConstructor(Application.class).newInstance(this.aX);
                } catch (IllegalAccessException e) {
                    throw new RuntimeException("Cannot create an instance of " + cls, e);
                } catch (InstantiationException e2) {
                    throw new RuntimeException("Cannot create an instance of " + cls, e2);
                } catch (NoSuchMethodException e3) {
                    throw new RuntimeException("Cannot create an instance of " + cls, e3);
                } catch (InvocationTargetException e4) {
                    throw new RuntimeException("Cannot create an instance of " + cls, e4);
                }
            }
            return (T) super.create(cls);
        }
    }
}
