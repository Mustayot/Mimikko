package com.android.launcher3;

import android.view.View;

/* compiled from: CheckLongPressHelper.java */
/* loaded from: classes.dex */
public class h {
    public static final int uA = 300;
    private int mLongPressTimeout = 300;
    View mView;
    View.OnLongClickListener uB;
    boolean uC;
    private a uD;

    /* compiled from: CheckLongPressHelper.java */
    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            boolean performLongClick;
            if (h.this.mView.getParent() == null || !h.this.mView.hasWindowFocus() || h.this.uC) {
                return;
            }
            if (h.this.uB != null) {
                performLongClick = h.this.uB.onLongClick(h.this.mView);
            } else {
                performLongClick = h.this.mView.performLongClick();
            }
            if (performLongClick) {
                h.this.mView.setPressed(false);
                h.this.uC = true;
            }
        }
    }

    public h(View view) {
        this.mView = view;
    }

    public h(View view, View.OnLongClickListener onLongClickListener) {
        this.mView = view;
        this.uB = onLongClickListener;
    }

    public void setLongPressTimeout(int i) {
        this.mLongPressTimeout = i;
    }

    public void hO() {
        this.uC = false;
        if (this.uD == null) {
            this.uD = new a();
        }
        this.mView.postDelayed(this.uD, this.mLongPressTimeout);
    }

    public void cancelLongPress() {
        this.uC = false;
        if (this.uD != null) {
            this.mView.removeCallbacks(this.uD);
            this.uD = null;
        }
    }

    public boolean hP() {
        return this.uC;
    }
}
