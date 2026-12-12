package com.android.launcher3.qsb;

import android.app.Activity;
import android.app.Fragment;
import android.app.SearchManager;
import android.appwidget.AppWidgetHost;
import android.appwidget.AppWidgetHostView;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.graphics.Rect;
import android.os.Bundle;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.android.launcher3.AppWidgetResizeFrame;
import com.android.launcher3.ad;
import com.android.launcher3.al;
import com.android.launcher3.ba;
import com.android.launcher3.bf;
import com.android.launcher3.y;

/* loaded from: classes.dex */
public class QsbContainerView extends FrameLayout {
    public QsbContainerView(Context context) {
        super(context);
    }

    public QsbContainerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public QsbContainerView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    @Override // android.view.View
    public void setPadding(int i, int i2, int i3, int i4) {
        super.setPadding(0, 0, 0, 0);
    }

    public static class QsbFragment extends Fragment implements View.OnClickListener {
        private static final int aiQ = 1;
        private static final String aiR = "qsb_widget_id";
        private a aiS;
        private AppWidgetProviderInfo aiT;
        private QsbWidgetHostView aiU;
        private FrameLayout aiV;
        private int mOrientation;

        private void sm() {
        }

        @Override // android.app.Fragment
        public void onCreate(Bundle bundle) {
            super.onCreate(bundle);
            this.aiS = new a(getActivity());
            if (bf.Jt) {
                this.mOrientation = getContext().getResources().getConfiguration().orientation;
            } else {
                this.mOrientation = getActivity().getResources().getConfiguration().orientation;
            }
        }

        @Override // android.app.Fragment
        public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
            this.aiV = new FrameLayout(getActivity());
            return this.aiV;
        }

        private View c(ViewGroup viewGroup) {
            boolean bindAppWidgetIdIfAllowed;
            Activity activity = getActivity();
            this.aiT = QsbContainerView.aL(activity);
            if (this.aiT == null) {
                return QsbWidgetHostView.d(viewGroup);
            }
            AppWidgetManager appWidgetManager = AppWidgetManager.getInstance(activity);
            y U = ad.U(activity);
            Bundle bundle = new Bundle();
            Rect a = AppWidgetResizeFrame.a(activity, U.numColumns, 1, (Rect) null);
            bundle.putInt("appWidgetMinWidth", a.left);
            bundle.putInt("appWidgetMinHeight", a.top);
            bundle.putInt("appWidgetMaxWidth", a.right);
            bundle.putInt("appWidgetMaxHeight", a.bottom);
            int i = bf.getPrefs(activity).getInt(aiR, -1);
            AppWidgetProviderInfo appWidgetInfo = appWidgetManager.getAppWidgetInfo(i);
            boolean z = appWidgetInfo != null && appWidgetInfo.provider.equals(this.aiT.provider);
            if (!z) {
                if (i > -1) {
                    this.aiS.deleteHost();
                }
                int allocateAppWidgetId = this.aiS.allocateAppWidgetId();
                if (bf.Jv) {
                    bindAppWidgetIdIfAllowed = appWidgetManager.bindAppWidgetIdIfAllowed(allocateAppWidgetId, this.aiT.getProfile(), this.aiT.provider, bundle);
                } else {
                    bindAppWidgetIdIfAllowed = appWidgetManager.bindAppWidgetIdIfAllowed(allocateAppWidgetId, this.aiT.provider);
                }
                z = bindAppWidgetIdIfAllowed;
                if (!z) {
                    this.aiS.deleteAppWidgetId(allocateAppWidgetId);
                    allocateAppWidgetId = -1;
                }
                if (i != allocateAppWidgetId) {
                    by(allocateAppWidgetId);
                }
                i = allocateAppWidgetId;
            }
            if (z) {
                this.aiU = (QsbWidgetHostView) this.aiS.createView(activity, i, this.aiT);
                this.aiU.setId(ba.j.qsb_widget);
                if (!bf.a(AppWidgetManager.getInstance(activity).getAppWidgetOptions(i), bundle)) {
                    this.aiU.updateAppWidgetOptions(bundle);
                }
                this.aiU.setPadding(0, 0, 0, 0);
                this.aiS.startListening();
                return this.aiU;
            }
            View d = QsbWidgetHostView.d(viewGroup);
            View findViewById = d.findViewById(ba.j.btn_qsb_setup);
            findViewById.setVisibility(0);
            findViewById.setOnClickListener(this);
            return d;
        }

        private void by(int i) {
            bf.getPrefs(getActivity()).edit().putInt(aiR, i).apply();
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            Intent intent = new Intent("android.appwidget.action.APPWIDGET_BIND");
            intent.putExtra(al.d.EH, this.aiS.allocateAppWidgetId());
            intent.putExtra(al.d.EI, this.aiT.provider);
            startActivityForResult(intent, 1);
        }

        @Override // android.app.Fragment
        public void onActivityResult(int i, int i2, Intent intent) {
            if (i == 1) {
                if (i2 == -1) {
                    by(intent.getIntExtra(al.d.EH, -1));
                    sm();
                } else {
                    this.aiS.deleteHost();
                }
            }
        }

        @Override // android.app.Fragment
        public void onResume() {
            super.onResume();
            if (this.aiU == null || !this.aiU.ab(this.mOrientation)) {
                return;
            }
            sm();
        }

        @Override // android.app.Fragment
        public void onDestroy() {
            this.aiS.stopListening();
            super.onDestroy();
        }
    }

    public static AppWidgetProviderInfo aL(Context context) {
        ComponentName globalSearchActivity = ((SearchManager) context.getSystemService("search")).getGlobalSearchActivity();
        AppWidgetProviderInfo appWidgetProviderInfo = null;
        if (globalSearchActivity == null) {
            return null;
        }
        String packageName = globalSearchActivity.getPackageName();
        for (AppWidgetProviderInfo appWidgetProviderInfo2 : AppWidgetManager.getInstance(context).getInstalledProviders()) {
            if (appWidgetProviderInfo2.provider.getPackageName().equals(packageName) && appWidgetProviderInfo2.configure == null) {
                if ((appWidgetProviderInfo2.widgetCategory & 4) != 0) {
                    return appWidgetProviderInfo2;
                }
                if (appWidgetProviderInfo == null) {
                    appWidgetProviderInfo = appWidgetProviderInfo2;
                }
            }
        }
        return appWidgetProviderInfo;
    }

    private static class a extends AppWidgetHost {
        private static final int aiW = 1026;

        public a(Context context) {
            super(context, aiW);
        }

        @Override // android.appwidget.AppWidgetHost
        protected AppWidgetHostView onCreateView(Context context, int i, AppWidgetProviderInfo appWidgetProviderInfo) {
            return new QsbWidgetHostView(context);
        }
    }
}
