package com.bumptech.glide.manager;

import android.annotation.SuppressLint;
import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.VisibleForTesting;
import android.support.v4.app.Fragment;
import android.support.v4.app.FragmentActivity;
import android.util.Log;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

/* compiled from: SupportRequestManagerFragment.java */
/* loaded from: classes.dex */
public class n extends Fragment {
    private static final String TAG = "SupportRMFragment";
    private final com.bumptech.glide.manager.a aGR;
    private final l aGS;
    private final Set<n> aGT;

    @Nullable
    private n aHm;

    @Nullable
    private Fragment aHn;

    @Nullable
    private com.bumptech.glide.l auM;

    public n() {
        this(new com.bumptech.glide.manager.a());
    }

    @VisibleForTesting
    @SuppressLint({"ValidFragment"})
    public n(@NonNull com.bumptech.glide.manager.a aVar) {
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

    private void a(n nVar) {
        this.aGT.add(nVar);
    }

    private void b(n nVar) {
        this.aGT.remove(nVar);
    }

    @NonNull
    Set<n> zT() {
        if (this.aHm == null) {
            return Collections.emptySet();
        }
        if (equals(this.aHm)) {
            return Collections.unmodifiableSet(this.aGT);
        }
        HashSet hashSet = new HashSet();
        for (n nVar : this.aHm.zT()) {
            if (d(nVar.zY())) {
                hashSet.add(nVar);
            }
        }
        return Collections.unmodifiableSet(hashSet);
    }

    void c(@Nullable Fragment fragment) {
        this.aHn = fragment;
        if (fragment == null || fragment.getActivity() == null) {
            return;
        }
        d(fragment.getActivity());
    }

    @Nullable
    private Fragment zY() {
        Fragment parentFragment = getParentFragment();
        return parentFragment != null ? parentFragment : this.aHn;
    }

    private boolean d(@NonNull Fragment fragment) {
        Fragment zY = zY();
        while (true) {
            Fragment parentFragment = fragment.getParentFragment();
            if (parentFragment == null) {
                return false;
            }
            if (parentFragment.equals(zY)) {
                return true;
            }
            fragment = fragment.getParentFragment();
        }
    }

    private void d(@NonNull FragmentActivity fragmentActivity) {
        zV();
        this.aHm = com.bumptech.glide.d.aZ(fragmentActivity).vN().c(fragmentActivity);
        if (equals(this.aHm)) {
            return;
        }
        this.aHm.a(this);
    }

    private void zV() {
        if (this.aHm != null) {
            this.aHm.b(this);
            this.aHm = null;
        }
    }

    @Override // android.support.v4.app.Fragment
    public void onAttach(Context context) {
        super.onAttach(context);
        try {
            d(getActivity());
        } catch (IllegalStateException e) {
            if (Log.isLoggable(TAG, 5)) {
                Log.w(TAG, "Unable to register fragment with root", e);
            }
        }
    }

    @Override // android.support.v4.app.Fragment
    public void onDetach() {
        super.onDetach();
        this.aHn = null;
        zV();
    }

    @Override // android.support.v4.app.Fragment
    public void onStart() {
        super.onStart();
        this.aGR.onStart();
    }

    @Override // android.support.v4.app.Fragment
    public void onStop() {
        super.onStop();
        this.aGR.onStop();
    }

    @Override // android.support.v4.app.Fragment
    public void onDestroy() {
        super.onDestroy();
        this.aGR.onDestroy();
        zV();
    }

    @Override // android.support.v4.app.Fragment
    public String toString() {
        return super.toString() + "{parent=" + zY() + com.alipay.sdk.util.i.d;
    }

    /* compiled from: SupportRequestManagerFragment.java */
    private class a implements l {
        a() {
        }

        @Override // com.bumptech.glide.manager.l
        @NonNull
        public Set<com.bumptech.glide.l> zP() {
            Set<n> zT = n.this.zT();
            HashSet hashSet = new HashSet(zT.size());
            for (n nVar : zT) {
                if (nVar.zR() != null) {
                    hashSet.add(nVar.zR());
                }
            }
            return hashSet;
        }

        public String toString() {
            return super.toString() + "{fragment=" + n.this + com.alipay.sdk.util.i.d;
        }
    }
}
