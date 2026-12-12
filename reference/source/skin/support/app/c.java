package skin.support.app;

import android.app.Activity;
import android.content.Context;
import android.os.Build;
import android.support.annotation.NonNull;
import android.support.v4.view.LayoutInflaterFactory;
import android.support.v4.view.ViewCompat;
import android.support.v7.widget.VectorEnabledTintResources;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewParent;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;
import skin.support.widget.g;

/* compiled from: SkinCompatDelegate.java */
/* loaded from: classes2.dex */
public class c implements LayoutInflaterFactory {
    private d egB;
    private List<WeakReference<g>> egC = new ArrayList();
    private final Context mContext;

    private c(Context context) {
        this.mContext = context;
    }

    @Override // android.support.v4.view.LayoutInflaterFactory
    public View onCreateView(View view, String str, Context context, AttributeSet attributeSet) {
        View view2;
        try {
            view2 = createView(view, str, context, attributeSet);
        } catch (Exception unused) {
            view2 = null;
        }
        if (view2 == null) {
            return null;
        }
        if (view2 instanceof g) {
            this.egC.add(new WeakReference<>((g) view2));
        }
        return view2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public View createView(View view, String str, @NonNull Context context, @NonNull AttributeSet attributeSet) {
        boolean z = Build.VERSION.SDK_INT < 21;
        if (this.egB == null) {
            this.egB = new d();
        }
        return this.egB.createView(view, str, context, attributeSet, z && shouldInheritContext((ViewParent) view), z, true, VectorEnabledTintResources.shouldBeUsed());
    }

    private boolean shouldInheritContext(ViewParent viewParent) {
        if (viewParent == null || !(this.mContext instanceof Activity)) {
            return false;
        }
        View decorView = ((Activity) this.mContext).getWindow().getDecorView();
        while (viewParent != null) {
            if (viewParent == decorView || !(viewParent instanceof View) || ViewCompat.isAttachedToWindow((View) viewParent)) {
                return false;
            }
            viewParent = viewParent.getParent();
        }
        return true;
    }

    public static c hS(Context context) {
        return new c(context);
    }

    public void aeq() {
        if (this.egC == null || this.egC.isEmpty()) {
            return;
        }
        for (WeakReference<g> weakReference : this.egC) {
            if (weakReference != null && weakReference.get() != null) {
                weakReference.get().aeq();
            }
        }
    }
}
