package com.mimikko.mimikkoui.feature_launcher_init.activity;

import android.annotation.SuppressLint;
import android.content.ComponentName;
import android.content.Context;
import android.content.ServiceConnection;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.IBinder;
import android.os.RemoteException;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.content.ContextCompat;
import android.support.v4.view.PagerAdapter;
import android.support.v4.view.ViewPager;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import com.mimikko.mimikkoui.feature_launcher_init.activity.NewFeaturesActivity;
import com.mimikko.mimikkoui.servant_library.utils.b;
import com.mimikko.mimikkoui.servant_service.IInitCallBack;
import com.mimikko.mimikkoui.servant_service.IServantControllerService;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity;
import def.atr;
import def.awf;
import def.bgl;
import def.bhj;
import def.bhm;
import def.bjl;
import def.fc;
import def.ff;
import def.ib;
import def.ij;
import def.is;
import io.reactivex.functions.Consumer;
import java.util.ArrayList;
import java.util.List;
import me.relex.circleindicator.CircleIndicator;

@ff(path = "/launcher_init/new_features")
/* loaded from: classes.dex */
public class NewFeaturesActivity extends BaseActivity {
    private static final String TAG = "NewFeaturesActivity";
    private ViewPager bYf;
    private CircleIndicator bYg;
    private ProgressBar bYh;
    private LinearLayout bYi;
    private Button bYj;
    private Button bYk;

    @fc(name = "routerPath")
    String bYl;
    private IInitCallBack bYm = new AnonymousClass1();
    private ServiceConnection bYn = new ServiceConnection() { // from class: com.mimikko.mimikkoui.feature_launcher_init.activity.NewFeaturesActivity.2
        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            try {
                IServantControllerService.Stub.asInterface(iBinder).initServant(NewFeaturesActivity.this.bYm);
                bgl.i(NewFeaturesActivity.TAG, "onServiceConnected: Servant init start");
            } catch (RemoteException e) {
                e.printStackTrace();
            }
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            bgl.i(NewFeaturesActivity.TAG, "onServiceConnected disconnected");
        }
    };

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int abX() {
        return 0;
    }

    /* renamed from: com.mimikko.mimikkoui.feature_launcher_init.activity.NewFeaturesActivity$1, reason: invalid class name */
    class AnonymousClass1 extends IInitCallBack.Stub {
        AnonymousClass1() {
        }

        @Override // com.mimikko.mimikkoui.servant_service.IInitCallBack
        public void onComplete() throws RemoteException {
            bgl.i(NewFeaturesActivity.TAG, "onComplete: Servant init complete");
            NewFeaturesActivity.this.cX(true);
            b.fB(NewFeaturesActivity.this);
        }

        @Override // com.mimikko.mimikkoui.servant_service.IInitCallBack
        public void onError() throws RemoteException {
            bgl.i(NewFeaturesActivity.TAG, "onError: Servant init error");
            NewFeaturesActivity.this.cX(false);
        }

        @Override // com.mimikko.mimikkoui.servant_service.IInitCallBack
        public void onCancel() throws RemoteException {
            bgl.i(NewFeaturesActivity.TAG, "onCancel: Servant init cancel");
            NewFeaturesActivity.this.cX(false);
        }

        @Override // com.mimikko.mimikkoui.servant_service.IInitCallBack
        public void onPrepareBegin() throws RemoteException {
            bgl.i(NewFeaturesActivity.TAG, "onPrepareBegin: ");
            NewFeaturesActivity.this.runOnUiThread(new Runnable() { // from class: com.mimikko.mimikkoui.feature_launcher_init.activity.-$$Lambda$NewFeaturesActivity$1$NankALBQtjGeUxb6WeD7wJiovew
                @Override // java.lang.Runnable
                public final void run() {
                    NewFeaturesActivity.AnonymousClass1.this.adf();
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void adf() {
            NewFeaturesActivity.this.bYi.setVisibility(0);
            NewFeaturesActivity.this.bYj.setVisibility(8);
            NewFeaturesActivity.this.bYk.setVisibility(8);
            NewFeaturesActivity.this.bYh.setIndeterminate(true);
        }

        @Override // com.mimikko.mimikkoui.servant_service.IInitCallBack
        public void onPrepareComplete() throws RemoteException {
            bgl.i(NewFeaturesActivity.TAG, "onPrepareComplete: ");
            NewFeaturesActivity.this.runOnUiThread(new Runnable() { // from class: com.mimikko.mimikkoui.feature_launcher_init.activity.-$$Lambda$NewFeaturesActivity$1$qMSHjwAtWENIqF5ORQlqIeePA2c
                @Override // java.lang.Runnable
                public final void run() {
                    NewFeaturesActivity.AnonymousClass1.this.ade();
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void ade() {
            NewFeaturesActivity.this.bYh.setIndeterminate(false);
        }

        @Override // com.mimikko.mimikkoui.servant_service.IInitCallBack
        public void onProgress(final int i) throws RemoteException {
            bgl.i(NewFeaturesActivity.TAG, "onProgress: " + String.valueOf(i));
            NewFeaturesActivity.this.runOnUiThread(new Runnable() { // from class: com.mimikko.mimikkoui.feature_launcher_init.activity.-$$Lambda$NewFeaturesActivity$1$64EllCRRBiKJjbKkjFdK7oGdmx8
                @Override // java.lang.Runnable
                public final void run() {
                    NewFeaturesActivity.AnonymousClass1.this.ke(i);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void ke(int i) {
            NewFeaturesActivity.this.bYh.setIndeterminate(false);
            NewFeaturesActivity.this.bYh.setProgress(i);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void cX(final boolean z) {
        runOnUiThread(new Runnable() { // from class: com.mimikko.mimikkoui.feature_launcher_init.activity.-$$Lambda$NewFeaturesActivity$Xb09SxJwAcT23SVoQwD9F8u4EJ8
            @Override // java.lang.Runnable
            public final void run() {
                NewFeaturesActivity.this.cY(z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void cY(boolean z) {
        if (z) {
            setResult(-1);
        }
        this.bYi.setVisibility(8);
        this.bYj.setVisibility(z ? 0 : 8);
        this.bYk.setVisibility(z ? 8 : 0);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return awf.l.activity_new_features;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    protected void onCreate(@Nullable Bundle bundle) {
        super.onCreate(bundle);
        atr.XL().inject(this);
        bhm.ac(this);
        bhm.ad(this);
        Qz();
        ZQ();
        ZR();
    }

    private void Qz() {
        this.bYf = (ViewPager) kf(awf.i.imageSwitcher);
        this.bYg = (CircleIndicator) kf(awf.i.indicator);
        this.bYh = (ProgressBar) kf(awf.i.progressBar);
        this.bYi = (LinearLayout) kf(awf.i.progress_wrap);
        this.bYj = (Button) kf(awf.i.new_world);
        this.bYk = (Button) kf(awf.i.retry);
    }

    private void ZQ() {
        setResult(0);
        this.bYf.setPageMargin(getResources().getDimensionPixelSize(awf.g.common_padding));
        this.bYh.setMax(100);
        this.bYf.setAdapter(new a(this));
        this.bYg.setViewPager(this.bYf);
        add();
    }

    @SuppressLint({"CheckResult"})
    private void ZR() {
        kg(awf.i.new_world).subscribe(new Consumer() { // from class: com.mimikko.mimikkoui.feature_launcher_init.activity.-$$Lambda$NewFeaturesActivity$2yN5Rl28rKze1v-ojot3XcYdQBI
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                NewFeaturesActivity.this.as(obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void as(Object obj) throws Exception {
        setResult(-1);
        if (this.bYl != null) {
            atr.XL().eA(this.bYl).cn(this);
        }
        bjl.avl().ai(this);
    }

    private void add() {
        try {
            bindService(bhj.b(this, IServantControllerService.class), this.bYn, 33);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        unbindService(this.bYn);
        super.onDestroy();
    }

    @Override // android.support.v7.app.AppCompatActivity, android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (i == 4) {
            return true;
        }
        return super.onKeyDown(i, keyEvent);
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class a extends PagerAdapter {
        private List<Drawable> bYp = new ArrayList();
        private List<View> bYq = new ArrayList();

        @Override // android.support.v4.view.PagerAdapter
        public boolean isViewFromObject(@NonNull View view, @NonNull Object obj) {
            return view == obj;
        }

        public a(final Context context) {
            this.bYp.add(ContextCompat.getDrawable(context, awf.h.features_page1));
            this.bYp.add(ContextCompat.getDrawable(context, awf.h.features_page2));
            this.bYp.add(ContextCompat.getDrawable(context, awf.h.features_page3));
            this.bYp.add(ContextCompat.getDrawable(context, awf.h.features_page4));
            this.bYp.add(ContextCompat.getDrawable(context, awf.h.features_page5));
            this.bYp.add(ContextCompat.getDrawable(context, awf.h.features_page6));
            this.bYp.add(ContextCompat.getDrawable(context, awf.h.features_page7));
            ib.c(this.bYp).j(new is() { // from class: com.mimikko.mimikkoui.feature_launcher_init.activity.-$$Lambda$NewFeaturesActivity$a$TeX6Wx8oLVr1-7PdQE2v385Y4w8
                @Override // def.is
                public final Object apply(Object obj) {
                    ImageView a;
                    a = NewFeaturesActivity.a.a(context, (Drawable) obj);
                    return a;
                }
            }).f(new ij() { // from class: com.mimikko.mimikkoui.feature_launcher_init.activity.-$$Lambda$NewFeaturesActivity$a$XJD-BE-EijzjmmB8c6y8Dyn5dCQ
                @Override // def.ij
                public final void accept(Object obj) {
                    NewFeaturesActivity.a.this.e((ImageView) obj);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static /* synthetic */ ImageView a(Context context, Drawable drawable) {
            ImageView imageView = new ImageView(context);
            imageView.setImageDrawable(drawable);
            imageView.setBackgroundResource(awf.h.ui_panel_aero_light);
            return imageView;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void e(ImageView imageView) {
            this.bYq.add(imageView);
        }

        @Override // android.support.v4.view.PagerAdapter
        public int getCount() {
            return this.bYq.size();
        }

        @Override // android.support.v4.view.PagerAdapter
        @NonNull
        public Object instantiateItem(@NonNull ViewGroup viewGroup, int i) {
            viewGroup.addView(this.bYq.get(i));
            return this.bYq.get(i);
        }

        @Override // android.support.v4.view.PagerAdapter
        public void destroyItem(@NonNull ViewGroup viewGroup, int i, @NonNull Object obj) {
            viewGroup.removeView(this.bYq.get(i));
        }
    }
}
