package com.bumptech.glide.manager;

import android.annotation.SuppressLint;
import android.annotation.TargetApi;
import android.app.Activity;
import android.app.Fragment;
import android.os.Build;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.VisibleForTesting;
import android.util.Log;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

@Deprecated
/* loaded from: classes.dex */
public class RequestManagerFragment extends Fragment {
    private static final String TAG = "RMFragment";
    private final com.bumptech.glide.manager.a aGR;
    private final l aGS;
    private final Set<RequestManagerFragment> aGT;

    @Nullable
    private RequestManagerFragment aGU;

    @Nullable
    private Fragment aGV;

    @Nullable
    private com.bumptech.glide.l auM;

    public RequestManagerFragment() {
        this(new com.bumptech.glide.manager.a());
    }

    @VisibleForTesting
    @SuppressLint({"ValidFragment"})
    RequestManagerFragment(@NonNull com.bumptech.glide.manager.a aVar) {
        this.aGS = new a();
        this.aGT = new HashSet();
        this.aGR = aVar;
    }

    public void c(@Nullable com.bumptech.glide.l lVar) {
        this.auM = lVar;
    }

    @NonNull
    com.bumptech.glide.manager.a zQ() {
        return this.aGR;
    }

    @Nullable
    public com.bumptech.glide.l zR() {
        return this.auM;
    }

    @NonNull
    public l zS() {
        return this.aGS;
    }

    private void a(RequestManagerFragment requestManagerFragment) {
        this.aGT.add(requestManagerFragment);
    }

    private void b(RequestManagerFragment requestManagerFragment) {
        this.aGT.remove(requestManagerFragment);
    }

    @NonNull
    @TargetApi(17)
    Set<RequestManagerFragment> zT() {
        if (equals(this.aGU)) {
            return Collections.unmodifiableSet(this.aGT);
        }
        if (this.aGU == null || Build.VERSION.SDK_INT < 17) {
            return Collections.emptySet();
        }
        HashSet hashSet = new HashSet();
        for (RequestManagerFragment requestManagerFragment : this.aGU.zT()) {
            if (c(requestManagerFragment.getParentFragment())) {
                hashSet.add(requestManagerFragment);
            }
        }
        return Collections.unmodifiableSet(hashSet);
    }

    void b(@Nullable Fragment fragment) {
        this.aGV = fragment;
        if (fragment == null || fragment.getActivity() == null) {
            return;
        }
        f(fragment.getActivity());
    }

    @TargetApi(17)
    @Nullable
    private Fragment zU() {
        Fragment parentFragment = Build.VERSION.SDK_INT >= 17 ? getParentFragment() : null;
        return parentFragment != null ? parentFragment : this.aGV;
    }

    @TargetApi(17)
    private boolean c(@NonNull Fragment fragment) {
        Fragment parentFragment = getParentFragment();
        while (true) {
            Fragment parentFragment2 = fragment.getParentFragment();
            if (parentFragment2 == null) {
                return false;
            }
            if (parentFragment2.equals(parentFragment)) {
                return true;
            }
            fragment = fragment.getParentFragment();
        }
    }

    private void f(@NonNull Activity activity) {
        zV();
        this.aGU = com.bumptech.glide.d.aZ(activity).vN().i(activity);
        if (equals(this.aGU)) {
            return;
        }
        this.aGU.a(this);
    }

    private void zV() {
        if (this.aGU != null) {
            this.aGU.b(this);
            this.aGU = null;
        }
    }

    @Override // android.app.Fragment
    public void onAttach(Activity activity) {
        super.onAttach(activity);
        try {
            f(activity);
        } catch (IllegalStateException e) {
            if (Log.isLoggable(TAG, 5)) {
                Log.w(TAG, "Unable to register fragment with root", e);
            }
        }
    }

    @Override // android.app.Fragment
    public void onDetach() {
        super.onDetach();
        zV();
    }

    @Override // android.app.Fragment
    public void onStart() {
        super.onStart();
        this.aGR.onStart();
    }

    @Override // android.app.Fragment
    public void onStop() {
        super.onStop();
        this.aGR.onStop();
    }

    @Override // android.app.Fragment
    public void onDestroy() {
        super.onDestroy();
        this.aGR.onDestroy();
        zV();
    }

    @Override // android.app.Fragment
    public String toString() {
        return super.toString() + "{parent=" + zU() + com.alipay.sdk.util.i.d;
    }

    private class a implements l {
        a() {
        }

        @Override // com.bumptech.glide.manager.l
        @NonNull
        public Set<com.bumptech.glide.l> zP() {
            Set<RequestManagerFragment> zT = RequestManagerFragment.this.zT();
            HashSet hashSet = new HashSet(zT.size());
            for (RequestManagerFragment requestManagerFragment : zT) {
                if (requestManagerFragment.zR() != null) {
                    hashSet.add(requestManagerFragment.zR());
                }
            }
            return hashSet;
        }

        public String toString() {
            return super.toString() + "{fragment=" + RequestManagerFragment.this + com.alipay.sdk.util.i.d;
        }
    }
}
