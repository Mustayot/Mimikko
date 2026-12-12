package com.android.launcher3;

import android.appwidget.AppWidgetHost;
import android.appwidget.AppWidgetHostView;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.util.SparseArray;
import android.view.LayoutInflater;
import android.widget.Toast;
import com.android.launcher3.al;
import com.android.launcher3.ba;
import java.util.ArrayList;
import java.util.Iterator;

/* compiled from: LauncherAppWidgetHost.java */
/* loaded from: classes.dex */
public class ae extends AppWidgetHost {
    public static final int BL = 1024;
    private final ArrayList<a> BM;
    private final SparseArray<LauncherAppWidgetHostView> BN;
    private final Context mContext;

    /* compiled from: LauncherAppWidgetHost.java */
    public interface a {
        void kf();
    }

    public ae(Context context) {
        super(context, 1024);
        this.BM = new ArrayList<>();
        this.BN = new SparseArray<>();
        this.mContext = context;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.appwidget.AppWidgetHost
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public LauncherAppWidgetHostView onCreateView(Context context, int i, AppWidgetProviderInfo appWidgetProviderInfo) {
        LauncherAppWidgetHostView launcherAppWidgetHostView = new LauncherAppWidgetHostView(context);
        this.BN.put(i, launcherAppWidgetHostView);
        return launcherAppWidgetHostView;
    }

    @Override // android.appwidget.AppWidgetHost
    public void startListening() {
        try {
            super.startListening();
        } catch (Exception e) {
            if (!bf.b(e)) {
                throw new RuntimeException(e);
            }
        }
    }

    @Override // android.appwidget.AppWidgetHost
    public void stopListening() {
        super.stopListening();
    }

    @Override // android.appwidget.AppWidgetHost
    public int allocateAppWidgetId() {
        return super.allocateAppWidgetId();
    }

    public void a(a aVar) {
        this.BM.add(aVar);
    }

    public void b(a aVar) {
        this.BM.remove(aVar);
    }

    @Override // android.appwidget.AppWidgetHost
    protected void onProvidersChanged() {
        if (this.BM.isEmpty()) {
            return;
        }
        Iterator it = new ArrayList(this.BM).iterator();
        while (it.hasNext()) {
            ((a) it.next()).kf();
        }
    }

    public AppWidgetHostView a(Context context, int i, LauncherAppWidgetProviderInfo launcherAppWidgetProviderInfo) {
        if (launcherAppWidgetProviderInfo.Cs) {
            LauncherAppWidgetHostView launcherAppWidgetHostView = new LauncherAppWidgetHostView(context);
            ((LayoutInflater) context.getSystemService("layout_inflater")).inflate(launcherAppWidgetProviderInfo.initialLayout, launcherAppWidgetHostView);
            launcherAppWidgetHostView.setAppWidget(0, launcherAppWidgetProviderInfo);
            launcherAppWidgetHostView.kF();
            return launcherAppWidgetHostView;
        }
        try {
            return super.createView(context, i, launcherAppWidgetProviderInfo);
        } catch (Exception e) {
            if (!bf.b(e)) {
                throw new RuntimeException(e);
            }
            LauncherAppWidgetHostView launcherAppWidgetHostView2 = this.BN.get(i);
            if (launcherAppWidgetHostView2 == null) {
                launcherAppWidgetHostView2 = onCreateView(this.mContext, i, (AppWidgetProviderInfo) launcherAppWidgetProviderInfo);
            }
            launcherAppWidgetHostView2.setAppWidget(i, launcherAppWidgetProviderInfo);
            launcherAppWidgetHostView2.kH();
            return launcherAppWidgetHostView2;
        }
    }

    @Override // android.appwidget.AppWidgetHost
    protected void onProviderChanged(int i, AppWidgetProviderInfo appWidgetProviderInfo) {
        LauncherAppWidgetProviderInfo a2 = LauncherAppWidgetProviderInfo.a(this.mContext, appWidgetProviderInfo);
        super.onProviderChanged(i, a2);
        a2.W(this.mContext);
    }

    @Override // android.appwidget.AppWidgetHost
    public void deleteAppWidgetId(int i) {
        super.deleteAppWidgetId(i);
        this.BN.remove(i);
    }

    @Override // android.appwidget.AppWidgetHost
    protected void clearViews() {
        super.clearViews();
        this.BN.clear();
    }

    public void a(BaseActivity baseActivity, int i, AppWidgetProviderInfo appWidgetProviderInfo, int i2) {
        Intent intent;
        if (bf.Jv) {
            intent = new Intent("android.appwidget.action.APPWIDGET_BIND").putExtra(al.d.EH, i).putExtra(al.d.EI, appWidgetProviderInfo.provider).putExtra("appWidgetProviderProfile", appWidgetProviderInfo.getProfile());
        } else if (bf.Jw) {
            Intent intent2 = new Intent("android.appwidget.action.APPWIDGET_BIND");
            intent2.putExtra(al.d.EH, i);
            intent2.putExtra(al.d.EI, appWidgetProviderInfo.provider);
            com.android.launcher3.compat.b.am(this.mContext).a(null).a(intent2, "appWidgetProviderProfile");
            intent = intent2;
        } else {
            throw new IllegalArgumentException("Not Support below 4.4");
        }
        baseActivity.startActivityForResult(intent, i2);
    }

    public void a(BaseActivity baseActivity, int i, int i2, LauncherAppWidgetProviderInfo launcherAppWidgetProviderInfo) {
        if (bf.Jv) {
            try {
                startAppWidgetConfigureActivityForResult(baseActivity, i, 0, i2, null);
                return;
            } catch (ActivityNotFoundException | SecurityException unused) {
                Toast.makeText(baseActivity, ba.q.activity_not_found, 0).show();
                a(baseActivity, i2);
                return;
            }
        }
        if (launcherAppWidgetProviderInfo != null) {
            Intent intent = new Intent("android.appwidget.action.APPWIDGET_CONFIGURE");
            intent.setComponent(launcherAppWidgetProviderInfo.configure);
            intent.putExtra(al.d.EH, i);
            bf.b(baseActivity, intent, i2);
        }
    }

    private void a(final BaseActivity baseActivity, final int i) {
        new Handler().post(new Runnable() { // from class: com.android.launcher3.ae.1
            @Override // java.lang.Runnable
            public void run() {
                baseActivity.onActivityResult(i, 0, null);
            }
        });
    }
}
