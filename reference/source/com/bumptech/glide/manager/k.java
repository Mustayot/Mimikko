package com.bumptech.glide.manager;

import android.R;
import android.annotation.TargetApi;
import android.app.Activity;
import android.app.Application;
import android.app.FragmentManager;
import android.content.ComponentCallbacks;
import android.content.Context;
import android.content.ContextWrapper;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.VisibleForTesting;
import android.support.v4.app.Fragment;
import android.support.v4.app.FragmentActivity;
import android.support.v4.util.ArrayMap;
import android.util.Log;
import android.view.View;
import def.rx;
import def.rz;
import java.util.Collection;
import java.util.HashMap;
import java.util.Map;

/* compiled from: RequestManagerRetriever.java */
/* loaded from: classes.dex */
public class k implements Handler.Callback {
    private static final String TAG = "RMRetriever";

    @VisibleForTesting
    static final String aGX = "com.bumptech.glide.manager";
    private static final int aGY = 1;
    private static final int aGZ = 2;
    private static final String aHa = "key";
    private static final a aHi = new a() { // from class: com.bumptech.glide.manager.k.1
        @Override // com.bumptech.glide.manager.k.a
        @NonNull
        public com.bumptech.glide.l a(@NonNull com.bumptech.glide.d dVar, @NonNull h hVar, @NonNull l lVar, @NonNull Context context) {
            return new com.bumptech.glide.l(dVar, hVar, lVar, context);
        }
    };
    private volatile com.bumptech.glide.l aHb;
    private final a aHe;
    private final Handler handler;

    @VisibleForTesting
    final Map<FragmentManager, RequestManagerFragment> aHc = new HashMap();

    @VisibleForTesting
    final Map<android.support.v4.app.FragmentManager, n> aHd = new HashMap();
    private final ArrayMap<View, Fragment> aHf = new ArrayMap<>();
    private final ArrayMap<View, android.app.Fragment> aHg = new ArrayMap<>();
    private final Bundle aHh = new Bundle();

    /* compiled from: RequestManagerRetriever.java */
    public interface a {
        @NonNull
        com.bumptech.glide.l a(@NonNull com.bumptech.glide.d dVar, @NonNull h hVar, @NonNull l lVar, @NonNull Context context);
    }

    public k(@Nullable a aVar) {
        this.aHe = aVar == null ? aHi : aVar;
        this.handler = new Handler(Looper.getMainLooper(), this);
    }

    @NonNull
    private com.bumptech.glide.l bg(@NonNull Context context) {
        if (this.aHb == null) {
            synchronized (this) {
                if (this.aHb == null) {
                    this.aHb = this.aHe.a(com.bumptech.glide.d.aZ(context.getApplicationContext()), new b(), new g(), context.getApplicationContext());
                }
            }
        }
        return this.aHb;
    }

    @NonNull
    public com.bumptech.glide.l bh(@NonNull Context context) {
        if (context == null) {
            throw new IllegalArgumentException("You cannot start a load on a null Context");
        }
        if (rz.BH() && !(context instanceof Application)) {
            if (context instanceof FragmentActivity) {
                return b((FragmentActivity) context);
            }
            if (context instanceof Activity) {
                return g((Activity) context);
            }
            if (context instanceof ContextWrapper) {
                return bh(((ContextWrapper) context).getBaseContext());
            }
        }
        return bg(context);
    }

    @NonNull
    public com.bumptech.glide.l b(@NonNull FragmentActivity fragmentActivity) {
        if (rz.BI()) {
            return bh(fragmentActivity.getApplicationContext());
        }
        h(fragmentActivity);
        return a(fragmentActivity, fragmentActivity.getSupportFragmentManager(), (Fragment) null, j(fragmentActivity));
    }

    @NonNull
    public com.bumptech.glide.l b(@NonNull Fragment fragment) {
        rx.checkNotNull(fragment.getActivity(), "You cannot start a load on a fragment before it is attached or after it is destroyed");
        if (rz.BI()) {
            return bh(fragment.getActivity().getApplicationContext());
        }
        return a(fragment.getActivity(), fragment.getChildFragmentManager(), fragment, fragment.isVisible());
    }

    @NonNull
    public com.bumptech.glide.l g(@NonNull Activity activity) {
        if (rz.BI()) {
            return bh(activity.getApplicationContext());
        }
        h(activity);
        return a(activity, activity.getFragmentManager(), (android.app.Fragment) null, j(activity));
    }

    @NonNull
    public com.bumptech.glide.l Y(@NonNull View view) {
        if (rz.BI()) {
            return bh(view.getContext().getApplicationContext());
        }
        rx.checkNotNull(view);
        rx.checkNotNull(view.getContext(), "Unable to obtain a request manager for a view without a Context");
        Activity bi = bi(view.getContext());
        if (bi == null) {
            return bh(view.getContext().getApplicationContext());
        }
        if (bi instanceof FragmentActivity) {
            Fragment a2 = a(view, (FragmentActivity) bi);
            return a2 != null ? b(a2) : g(bi);
        }
        android.app.Fragment a3 = a(view, bi);
        if (a3 == null) {
            return g(bi);
        }
        return d(a3);
    }

    private static void a(@Nullable Collection<Fragment> collection, @NonNull Map<View, Fragment> map) {
        if (collection == null) {
            return;
        }
        for (Fragment fragment : collection) {
            if (fragment != null && fragment.getView() != null) {
                map.put(fragment.getView(), fragment);
                a(fragment.getChildFragmentManager().getFragments(), map);
            }
        }
    }

    @Nullable
    private Fragment a(@NonNull View view, @NonNull FragmentActivity fragmentActivity) {
        this.aHf.clear();
        a(fragmentActivity.getSupportFragmentManager().getFragments(), this.aHf);
        View findViewById = fragmentActivity.findViewById(R.id.content);
        Fragment fragment = null;
        while (!view.equals(findViewById) && (fragment = this.aHf.get(view)) == null && (view.getParent() instanceof View)) {
            view = (View) view.getParent();
        }
        this.aHf.clear();
        return fragment;
    }

    @Nullable
    @Deprecated
    private android.app.Fragment a(@NonNull View view, @NonNull Activity activity) {
        this.aHg.clear();
        a(activity.getFragmentManager(), this.aHg);
        View findViewById = activity.findViewById(R.id.content);
        android.app.Fragment fragment = null;
        while (!view.equals(findViewById) && (fragment = this.aHg.get(view)) == null && (view.getParent() instanceof View)) {
            view = (View) view.getParent();
        }
        this.aHg.clear();
        return fragment;
    }

    @TargetApi(26)
    @Deprecated
    private void a(@NonNull FragmentManager fragmentManager, @NonNull ArrayMap<View, android.app.Fragment> arrayMap) {
        if (Build.VERSION.SDK_INT >= 26) {
            for (android.app.Fragment fragment : fragmentManager.getFragments()) {
                if (fragment.getView() != null) {
                    arrayMap.put(fragment.getView(), fragment);
                    a(fragment.getChildFragmentManager(), arrayMap);
                }
            }
            return;
        }
        b(fragmentManager, arrayMap);
    }

    @Deprecated
    private void b(@NonNull FragmentManager fragmentManager, @NonNull ArrayMap<View, android.app.Fragment> arrayMap) {
        int i = 0;
        while (true) {
            int i2 = i + 1;
            this.aHh.putInt(aHa, i);
            android.app.Fragment fragment = null;
            try {
                fragment = fragmentManager.getFragment(this.aHh, aHa);
            } catch (Exception unused) {
            }
            if (fragment == null) {
                return;
            }
            if (fragment.getView() != null) {
                arrayMap.put(fragment.getView(), fragment);
                if (Build.VERSION.SDK_INT >= 17) {
                    a(fragment.getChildFragmentManager(), arrayMap);
                }
            }
            i = i2;
        }
    }

    @Nullable
    private Activity bi(@NonNull Context context) {
        if (context instanceof Activity) {
            return (Activity) context;
        }
        if (context instanceof ContextWrapper) {
            return bi(((ContextWrapper) context).getBaseContext());
        }
        return null;
    }

    @TargetApi(17)
    private static void h(@NonNull Activity activity) {
        if (Build.VERSION.SDK_INT >= 17 && activity.isDestroyed()) {
            throw new IllegalArgumentException("You cannot start a load for a destroyed activity");
        }
    }

    @NonNull
    @TargetApi(17)
    @Deprecated
    public com.bumptech.glide.l d(@NonNull android.app.Fragment fragment) {
        if (fragment.getActivity() == null) {
            throw new IllegalArgumentException("You cannot start a load on a fragment before it is attached");
        }
        if (rz.BI() || Build.VERSION.SDK_INT < 17) {
            return bh(fragment.getActivity().getApplicationContext());
        }
        return a(fragment.getActivity(), fragment.getChildFragmentManager(), fragment, fragment.isVisible());
    }

    @NonNull
    @Deprecated
    RequestManagerFragment i(Activity activity) {
        return a(activity.getFragmentManager(), (android.app.Fragment) null, j(activity));
    }

    @NonNull
    private RequestManagerFragment a(@NonNull FragmentManager fragmentManager, @Nullable android.app.Fragment fragment, boolean z) {
        RequestManagerFragment requestManagerFragment = (RequestManagerFragment) fragmentManager.findFragmentByTag(aGX);
        if (requestManagerFragment == null && (requestManagerFragment = this.aHc.get(fragmentManager)) == null) {
            requestManagerFragment = new RequestManagerFragment();
            requestManagerFragment.b(fragment);
            if (z) {
                requestManagerFragment.zQ().onStart();
            }
            this.aHc.put(fragmentManager, requestManagerFragment);
            fragmentManager.beginTransaction().add(requestManagerFragment, aGX).commitAllowingStateLoss();
            this.handler.obtainMessage(1, fragmentManager).sendToTarget();
        }
        return requestManagerFragment;
    }

    @NonNull
    @Deprecated
    private com.bumptech.glide.l a(@NonNull Context context, @NonNull FragmentManager fragmentManager, @Nullable android.app.Fragment fragment, boolean z) {
        RequestManagerFragment a2 = a(fragmentManager, fragment, z);
        com.bumptech.glide.l zR = a2.zR();
        if (zR != null) {
            return zR;
        }
        com.bumptech.glide.l a3 = this.aHe.a(com.bumptech.glide.d.aZ(context), a2.zQ(), a2.zS(), context);
        a2.c(a3);
        return a3;
    }

    @NonNull
    n c(FragmentActivity fragmentActivity) {
        return a(fragmentActivity.getSupportFragmentManager(), (Fragment) null, j(fragmentActivity));
    }

    private static boolean j(Activity activity) {
        return !activity.isFinishing();
    }

    @NonNull
    private n a(@NonNull android.support.v4.app.FragmentManager fragmentManager, @Nullable Fragment fragment, boolean z) {
        n nVar = (n) fragmentManager.findFragmentByTag(aGX);
        if (nVar == null && (nVar = this.aHd.get(fragmentManager)) == null) {
            nVar = new n();
            nVar.c(fragment);
            if (z) {
                nVar.zQ().onStart();
            }
            this.aHd.put(fragmentManager, nVar);
            fragmentManager.beginTransaction().add(nVar, aGX).commitAllowingStateLoss();
            this.handler.obtainMessage(2, fragmentManager).sendToTarget();
        }
        return nVar;
    }

    @NonNull
    private com.bumptech.glide.l a(@NonNull Context context, @NonNull android.support.v4.app.FragmentManager fragmentManager, @Nullable Fragment fragment, boolean z) {
        n a2 = a(fragmentManager, fragment, z);
        com.bumptech.glide.l zR = a2.zR();
        if (zR != null) {
            return zR;
        }
        com.bumptech.glide.l a3 = this.aHe.a(com.bumptech.glide.d.aZ(context), a2.zQ(), a2.zS(), context);
        a2.c(a3);
        return a3;
    }

    @Override // android.os.Handler.Callback
    public boolean handleMessage(Message message) {
        ComponentCallbacks remove;
        Object obj = null;
        boolean z = true;
        switch (message.what) {
            case 1:
                obj = (FragmentManager) message.obj;
                remove = this.aHc.remove(obj);
                break;
            case 2:
                obj = (android.support.v4.app.FragmentManager) message.obj;
                remove = this.aHd.remove(obj);
                break;
            default:
                z = false;
                remove = null;
                break;
        }
        if (z && remove == null && Log.isLoggable(TAG, 5)) {
            Log.w(TAG, "Failed to remove expected request manager fragment, manager: " + obj);
        }
        return z;
    }
}
