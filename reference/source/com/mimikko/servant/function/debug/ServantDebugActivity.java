package com.mimikko.servant.function.debug;

import android.R;
import android.annotation.SuppressLint;
import android.app.Dialog;
import android.content.DialogInterface;
import android.os.Bundle;
import android.support.annotation.Nullable;
import android.support.v4.content.ContextCompat;
import android.support.v7.widget.LinearLayoutManager;
import android.support.v7.widget.RecyclerView;
import android.text.TextUtils;
import android.view.View;
import android.widget.CheckedTextView;
import android.widget.ImageView;
import android.widget.RadioGroup;
import android.widget.TextView;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.chad.library.adapter.base.BaseViewHolder;
import com.mimikko.common.bean.e;
import com.mimikko.common.config.enums.Language;
import com.mimikko.mimikkoui.ui_toolkit_library.adapter.BaseRecyclerAdapter;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.servant.b;
import com.mimikko.servant.beans.PackageInfo;
import com.mimikko.servant.beans.RewardInfo;
import com.mimikko.servant.beans.ServantAppearance;
import com.mimikko.servant.beans.ServantFileAction;
import com.mimikko.servant.models.ActionCategory;
import com.mimikko.servant.models.ServantAction;
import com.mimikko.servant.models.ServantActionEntity;
import com.mimikko.servant.models.ServantEntity;
import com.mimikko.servant.receivers.ServantFileReceiver;
import com.mimikko.servant.service.filesystem.FileManagerService;
import com.mimikko.servant.utils.f;
import com.mimikko.servant.utils.g;
import def.atf;
import def.atr;
import def.bfy;
import def.bfz;
import def.bgh;
import def.bgl;
import def.bgw;
import def.bhf;
import def.bhr;
import def.bht;
import def.bja;
import def.bky;
import def.brc;
import def.ee;
import def.ff;
import io.reactivex.Observable;
import io.reactivex.android.schedulers.AndroidSchedulers;
import io.reactivex.functions.Consumer;
import io.reactivex.functions.Function;
import io.reactivex.functions.Predicate;
import io.reactivex.schedulers.Schedulers;
import io.requery.meta.n;
import io.requery.query.au;
import io.requery.query.ay;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

@ff(path = "/servant/debug")
/* loaded from: classes.dex */
public class ServantDebugActivity extends BaseSkinActivity implements RadioGroup.OnCheckedChangeListener, BaseQuickAdapter.OnItemClickListener {
    private static final String TAG = "ServantDebugActivity";
    ImageView Ua;
    private bky dfV;
    private Map<String, Integer> dgA = new HashMap();
    List<ActionCategory> dgB = new ArrayList();
    List<ServantAction> dgC = new ArrayList();
    a dgD;
    TextView dgv;
    TextView dgw;
    TextView dgx;
    TextView dgy;
    RadioGroup dgz;
    private Dialog mDialog;

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    public boolean abT() {
        return false;
    }

    @Override // android.widget.RadioGroup.OnCheckedChangeListener
    public void onCheckedChanged(RadioGroup radioGroup, int i) {
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_servant_debug;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    protected void onCreate(@Nullable Bundle bundle) {
        super.onCreate(bundle);
        com.mimikko.common.utils.eventbus.a.XT().ap(this);
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity, com.trello.rxlifecycle2.components.support.RxAppCompatActivity, android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        com.mimikko.common.utils.eventbus.a.XT().aq(this);
        super.onDestroy();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(Bundle bundle) {
        super.o(bundle);
        this.Ua = (ImageView) findViewById(b.i.image);
        this.dgv = (TextView) findViewById(b.i.btn_name);
        this.dgw = (TextView) findViewById(b.i.btn_level);
        this.dgx = (TextView) findViewById(b.i.btn_lan);
        this.dgy = (TextView) findViewById(b.i.selected_categories);
        this.dgz = (RadioGroup) findViewById(b.i.rg);
        findViewById(b.i.btn_settings).setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$jeeHrJ0L2AsfTlEgJcprKLnaQK8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ServantDebugActivity.this.aK(view);
            }
        });
        this.dgv.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$5N_v5CYKvjkuTLBVO9TCl03_FcE
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ServantDebugActivity.this.cw(view);
            }
        });
        this.dgw.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$5bTElu-mAcoOFW5TOuzLfQY4LGE
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ServantDebugActivity.this.bn(view);
            }
        });
        this.dgx.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$i3szHX3bSDOh0EWV7PKwnnNlC0k
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ServantDebugActivity.this.cv(view);
            }
        });
        this.dgy.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$xqLSsuBpTTfL1dS27b5RzGOso7E
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ServantDebugActivity.this.cu(view);
            }
        });
        this.dgz.setOnCheckedChangeListener(this);
        this.dgz.check(b.i.rb1);
        findViewById(b.i.btn_start).setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$60GsIugpFCreQUFR8wkPAMuIm2U
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ServantDebugActivity.this.ct(view);
            }
        });
        findViewById(b.i.btn_remove).setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$R1qpkViUih0fIFWTN72pnq2L-uQ
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ServantDebugActivity.this.cs(view);
            }
        });
        this.dgB.addAll(b.axO().axQ());
        this.dgC.addAll(b.axO().axP());
        aoW();
        this.dfV = (bky) com.mimikko.common.network.a.cl(this).create(bky.class);
        axE();
        RecyclerView recyclerView = (RecyclerView) findViewById(b.i.recycler_view);
        recyclerView.setLayoutManager(new LinearLayoutManager(this));
        this.dgD = new a();
        recyclerView.setAdapter(this.dgD);
        this.dgD.setOnItemClickListener(this);
        axK();
        bhf.a(this, 100, "android.permission.READ_EXTERNAL_STORAGE");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aK(View view) {
        atr.XL().eA("/servant/my").cn(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void cw(View view) {
        axG();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bn(View view) {
        axH();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void cv(View view) {
        axI();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void cu(View view) {
        axJ();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ct(View view) {
        axL();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void cs(View view) {
        axN();
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity, def.bij
    public void acf() {
        findViewById(b.i.btn_change_skin).setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$W6tgLr2QzDI_nB4roSehWbyzmCU
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ServantDebugActivity.this.aP(view);
            }
        });
        findViewById(b.i.btn_load_skin).setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$K-ez_BIPXzbpbKSaR2RDxbQdtv4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ServantDebugActivity.this.aO(view);
            }
        });
        findViewById(b.i.btn_load_servant).setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$N4yBTmZbAZf_sZtfIdEFV2exckU
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ServantDebugActivity.this.aN(view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aP(View view) {
        axB();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aO(View view) {
        axC();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aN(View view) {
        axD();
    }

    private void axB() {
        final List<ServantAppearance> ak = com.mimikko.servant.function.debug.a.ak(this, g.azr());
        final ArrayList arrayList = new ArrayList();
        Iterator<ServantAppearance> it = ak.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().getDisplayName());
        }
        new bfz.a(this).nM(b.n.servant_appearance).a(arrayList, -1, new DialogInterface.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$oz3FTsOJ2vov0Fe5fFqVfrzUiog
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ServantDebugActivity.this.a(arrayList, ak, dialogInterface, i);
            }
        }).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(List list, List list2, DialogInterface dialogInterface, int i) {
        if ((i < 0) | (i >= list.size())) {
            dialogInterface.dismiss();
        }
        g.a(this, (ServantAppearance) list2.get(i));
        dialogInterface.dismiss();
    }

    private void axC() {
        final List<File> axA = com.mimikko.servant.function.debug.a.axA();
        if (axA.isEmpty()) {
            bht.a(this, "未找到任何zip文件");
        }
        List<String> list = (List) Observable.fromIterable(axA).map($$Lambda$ThA2N5kjGyXkBWPGSKzz9PaaRvw.INSTANCE).toList().blockingGet();
        final bgh bghVar = new bgh(-1);
        new bfz.a(this).l("请选择皮肤文件").a(list, -1, new DialogInterface.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$VzW5yriUTkOKIWeF_kINQY43BFw
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                bgh.this.value = i;
            }
        }).a(R.string.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$l6ET8267CpVBiFkJDFRgujYhU6U
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ServantDebugActivity.this.b(bghVar, axA, dialogInterface, i);
            }
        }).b(R.string.cancel, (DialogInterface.OnClickListener) null).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(bgh bghVar, List list, DialogInterface dialogInterface, int i) {
        if (bghVar.value >= 0) {
            com.mimikko.servant.function.debug.a.e(this, (File) list.get(bghVar.value));
        }
    }

    private void axD() {
        final List<File> axA = com.mimikko.servant.function.debug.a.axA();
        if (axA.isEmpty()) {
            bht.a(this, "未找到任何zip文件");
        }
        List<String> list = (List) Observable.fromIterable(axA).map($$Lambda$ThA2N5kjGyXkBWPGSKzz9PaaRvw.INSTANCE).toList().blockingGet();
        final bgh bghVar = new bgh(-1);
        new bfz.a(this).l("请选择助手文件").a(list, -1, new DialogInterface.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$F1Ou7phc6brvpyAwSC_sHSE8erA
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                bgh.this.value = i;
            }
        }).a(R.string.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$neO5kIuPpNSRdXD2pzmvz7-vxAo
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ServantDebugActivity.this.a(bghVar, axA, dialogInterface, i);
            }
        }).b(R.string.cancel, (DialogInterface.OnClickListener) null).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(bgh bghVar, List list, DialogInterface dialogInterface, int i) {
        if (bghVar.value >= 0) {
            String absolutePath = ((File) list.get(bghVar.value)).getAbsolutePath();
            String jo = com.mimikko.servant.function.debug.a.jo(absolutePath);
            if (TextUtils.isEmpty(jo)) {
                bgl.d(TAG, " servant id is null");
                bht.a(this, " servant id is null");
            } else {
                FileManagerService.a(this, absolutePath, g.ki(jo), ServantFileReceiver.TAG, ServantFileAction.newBuilder().setServantId(jo).setTag(ServantFileAction.TAG_FOR_TEST).setHandler(ServantFileAction.HANDLER_SERVANT).build());
            }
        }
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIt)
    public void jp(String str) {
        bht.a(this, "导入" + com.mimikko.mimikkoui.servant_library.utils.b.hR(str) + "数据包成功");
    }

    private void axE() {
        if (com.mimikko.common.b.Xq()) {
            final String servantId = axF().getServantId();
            com.mimikko.common.network.a.a(this.dfV.jy(servantId), new com.mimikko.common.network.c<RewardInfo>() { // from class: com.mimikko.servant.function.debug.ServantDebugActivity.1
                @Override // com.mimikko.common.network.c
                /* renamed from: a, reason: merged with bridge method [inline-methods] */
                public void onSuccess(RewardInfo rewardInfo) {
                    ServantDebugActivity.this.dgA.put(servantId, Integer.valueOf(rewardInfo.getLevel()));
                }
            }, agL());
        }
    }

    private f axF() {
        return f.ayX();
    }

    private void aoW() {
        this.dgv.setText(g.azo().getName());
        this.dgw.setText("等级: " + String.valueOf(axF().getServantLevel()));
        this.dgx.setText("语言: " + axF().azc().getDisplayName());
        com.mimikko.mimikkoui.ui_toolkit_library.image.b.auE().a(this, g.azq(), this.Ua);
    }

    private void axG() {
        final List list = (List) ((brc) g.axp().a(ServantEntity.class, new n[0]).get()).aJl().filter(new Predicate() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$fCt3W7LQy1UGSO10bgqdU2KsQCI
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean a2;
                a2 = ServantDebugActivity.a((ServantEntity) obj);
                return a2;
            }
        }).toList().blockingGet();
        List<String> list2 = (List) Observable.fromIterable(list).map(new Function() { // from class: com.mimikko.servant.function.debug.-$$Lambda$8gVp_QsHXXCebeldOBFf8sEGAqk
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                return ((ServantEntity) obj).getName();
            }
        }).toList().blockingGet();
        final int indexOf = list2.indexOf(g.azo().getName());
        final bgh bghVar = new bgh(indexOf);
        new bfz.a(this).l("选择助手").a(list2, indexOf, new DialogInterface.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$P7pK12B_xXW0XsFwbnkUDCIRLUQ
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                bgh.this.value = i;
            }
        }).a(R.string.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$gIY9Z3sfDHcIS-urZCuxTgh9s4w
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ServantDebugActivity.this.a(indexOf, bghVar, list, dialogInterface, i);
            }
        }).b(R.string.cancel, (DialogInterface.OnClickListener) null).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean a(ServantEntity servantEntity) throws Exception {
        return bgw.ii(g.ki(servantEntity.getId()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(int i, bgh bghVar, List list, DialogInterface dialogInterface, int i2) {
        if (i != bghVar.value) {
            jq(((ServantEntity) list.get(bghVar.value)).getId());
            axK();
        }
    }

    private void jq(String str) {
        g.azs();
        g.a(this, str, g.kj(str));
        aoW();
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void axH() {
        final List<Integer> arrayList;
        String fy = com.mimikko.mimikkoui.servant_library.utils.b.fy(this);
        final int servantLevel = axF().getServantLevel();
        final List list = (List) ((brc) ((ay) g.axp().a(ServantActionEntity.LEVEL).aHR().g(ServantActionEntity.SERVANT_ID.bS(fy)).a(ServantActionEntity.LANGUAGE.bY(axF().azc().getTag()))).get()).aJl().map(new Function() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$fj605T4FtWBDoSCuvLysbkHEnBo
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                Integer c;
                c = ServantDebugActivity.c((au) obj);
                return c;
            }
        }).sorted().toList().blockingGet();
        int intValue = this.dgA.get(fy).intValue();
        if (intValue > 0) {
            arrayList = Observable.range(1, intValue).toList().blockingGet();
        } else {
            arrayList = new ArrayList<>(list);
        }
        new bfz.a(this).l("选择等级").a((List<String>) Observable.fromIterable(arrayList).map(new Function() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$mN-xsVawBzV_3U2V5N25VCxIeB8
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                String a2;
                a2 = ServantDebugActivity.a(list, (Integer) obj);
                return a2;
            }
        }).toList().blockingGet(), arrayList.indexOf(Integer.valueOf(servantLevel)), new DialogInterface.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$hvfdFUwYiWL_q8aAwnpAD7Ir_Sk
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ServantDebugActivity.this.a(arrayList, servantLevel, list, dialogInterface, i);
            }
        }).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ Integer c(au auVar) throws Exception {
        return (Integer) auVar.get(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ String a(List list, Integer num) throws Exception {
        if (!list.contains(num)) {
            return num + "(需要下载)";
        }
        return String.valueOf(num);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(List list, int i, List list2, DialogInterface dialogInterface, int i2) {
        int intValue = ((Integer) list.get(i2)).intValue();
        if (intValue != i) {
            if (list2.contains(Integer.valueOf(intValue))) {
                axF().setServantLevel(((Integer) list.get(i2)).intValue());
                aoW();
                axK();
            } else {
                oH(intValue);
            }
        }
        dialogInterface.dismiss();
    }

    private void oH(final int i) {
        new bfz.a(this).l("下载提示").n("需要下载level" + i + "的语音").a(R.string.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$Ei3n5tQic2QD2a1oLutQ3WORgIo
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                ServantDebugActivity.this.c(i, dialogInterface, i2);
            }
        }).b(R.string.cancel, (DialogInterface.OnClickListener) null).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c(int i, DialogInterface dialogInterface, int i2) {
        oI(i);
    }

    private void oI(final int i) {
        final String fy = com.mimikko.mimikkoui.servant_library.utils.b.fy(this);
        final String tag = axF().azc().getTag();
        acz();
        com.mimikko.common.network.a.a(this.dfV.a(com.mimikko.mimikkoui.servant_library.utils.b.fy(this), i, tag, 2), new com.mimikko.common.network.c<com.mimikko.common.bean.c<PackageInfo>>() { // from class: com.mimikko.servant.function.debug.ServantDebugActivity.2
            @Override // com.mimikko.common.network.c
            /* renamed from: a, reason: merged with bridge method [inline-methods] */
            public void onSuccess(com.mimikko.common.bean.c<PackageInfo> cVar) {
                com.mimikko.common.network.a.a(ServantDebugActivity.this.dfV.F(cVar.getValue().getId(), 2), new com.mimikko.common.network.c<com.mimikko.common.bean.c<e>>() { // from class: com.mimikko.servant.function.debug.ServantDebugActivity.2.1
                    @Override // com.mimikko.common.network.c
                    /* renamed from: a, reason: merged with bridge method [inline-methods] */
                    public void onSuccess(com.mimikko.common.bean.c<e> cVar2) {
                        bgl.d(ServantDebugActivity.TAG, "downLoadData onSuccess: " + cVar2.getValue().getValue());
                        FileManagerService.a(ServantDebugActivity.this, cVar2.getValue().getValue(), ServantFileReceiver.TAG, ServantFileAction.newBuilder().setLevel(i).setLanguage(tag).setServantId(fy).setHandler("language").build());
                    }

                    @Override // com.mimikko.common.network.c
                    public void cE(boolean z) {
                        super.cE(z);
                        ServantDebugActivity.this.dismissDialog();
                    }
                }, ServantDebugActivity.this.agL());
            }

            @Override // com.mimikko.common.network.c
            public void cE(boolean z) {
                super.cE(z);
                if (z) {
                    return;
                }
                ServantDebugActivity.this.dismissDialog();
            }
        }, agL());
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void axI() {
        String fy = com.mimikko.mimikkoui.servant_library.utils.b.fy(this);
        int servantLevel = axF().getServantLevel();
        String tag = axF().azc().getTag();
        final List<String> list = (List) ((brc) ((ay) g.axp().a(ServantActionEntity.LANGUAGE).aHR().g(ServantActionEntity.SERVANT_ID.bS(fy)).a(ServantActionEntity.LEVEL.bY(Integer.valueOf(servantLevel)))).get()).aJl().map(new Function() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$HZx1Y0MNpJEVKbWU2WcfJW1ue70
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                String b;
                b = ServantDebugActivity.b((au) obj);
                return b;
            }
        }).sorted().toList().blockingGet();
        new bfz.a(this).l("选择语言").a(list, list.indexOf(tag), new DialogInterface.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$1c3EBqnF20waeBJdQRP10ik1u4A
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ServantDebugActivity.this.a(list, dialogInterface, i);
            }
        }).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ String b(au auVar) throws Exception {
        return (String) auVar.get(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(List list, DialogInterface dialogInterface, int i) {
        axF().b(Language.from((String) list.get(i)));
        aoW();
        axK();
        dialogInterface.dismiss();
    }

    void acz() {
        this.mDialog = bfy.fU(this);
    }

    void dismissDialog() {
        if (this.mDialog != null) {
            this.mDialog.dismiss();
        }
        this.mDialog = null;
    }

    private void axJ() {
        final List<ActionCategory> ayI = com.mimikko.servant.utils.a.ayI();
        List<String> list = (List) Observable.fromIterable(ayI).map($$Lambda$IyS_Pd5lSGbduv2pRQVb3Hc4Jw.INSTANCE).toList().blockingGet();
        list.add(0, "所有");
        final boolean[] zArr = new boolean[list.size()];
        for (int i = 0; i < zArr.length; i++) {
            if (i == 0) {
                zArr[0] = this.dgB.isEmpty();
            } else {
                zArr[i] = this.dgB.contains(ayI.get(i - 1));
            }
        }
        new bfz.a(this).l("选择类别").a(list, zArr, new DialogInterface.OnMultiChoiceClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$WIc2H1Fgn6BFySNzphaDxLi4MXw
            @Override // android.content.DialogInterface.OnMultiChoiceClickListener
            public final void onClick(DialogInterface dialogInterface, int i2, boolean z) {
                ServantDebugActivity.a(zArr, dialogInterface, i2, z);
            }
        }).a(R.string.ok, new DialogInterface.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$_kE4CYlBCPN4i1j06oulLv0OxfE
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                ServantDebugActivity.this.a(zArr, ayI, dialogInterface, i2);
            }
        }).b(R.string.cancel, (DialogInterface.OnClickListener) null).atN();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(boolean[] zArr, DialogInterface dialogInterface, int i, boolean z) {
        if (i != 0) {
            zArr[0] = false;
            zArr[i] = z;
        } else if (z) {
            Arrays.fill(zArr, false);
            zArr[0] = true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public /* synthetic */ void a(boolean[] zArr, List list, DialogInterface dialogInterface, int i) {
        this.dgB.clear();
        if (!zArr[0]) {
            for (int i2 = 1; i2 < zArr.length; i2++) {
                if (zArr[i2]) {
                    this.dgB.add(list.get(i2 - 1));
                }
            }
        }
        axK();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @SuppressLint({"CheckResult"})
    private void axK() {
        bhr.ix("refreshCategories");
        if (this.dgB.isEmpty()) {
            this.dgy.setText("所有类别");
        } else {
            this.dgy.setText((String) Observable.fromIterable(this.dgB).map($$Lambda$IyS_Pd5lSGbduv2pRQVb3Hc4Jw.INSTANCE).toList().map(new Function() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$XRxOjObOkPzsm9N4iz2hvaZ8EFI
                @Override // io.reactivex.functions.Function
                public final Object apply(Object obj) {
                    String bq;
                    bq = ServantDebugActivity.bq((List) obj);
                    return bq;
                }
            }).blockingGet());
        }
        ay a2 = g.axp().a(ServantActionEntity.class, new n[0]).g(ServantActionEntity.SERVANT_ID.bY(com.mimikko.mimikkoui.servant_library.utils.b.fy(this))).a(ServantActionEntity.LEVEL.bY(Integer.valueOf(axF().getServantLevel()))).a(ServantActionEntity.LANGUAGE.bY(axF().azc().getTag()));
        if (!this.dgB.isEmpty()) {
            a2.a(ServantActionEntity.CATEGORY_ID.g((List) Observable.fromIterable(this.dgB).map(new Function() { // from class: com.mimikko.servant.function.debug.-$$Lambda$p1Z0zFRhfZu7Pk2TauUIli1tSYI
                @Override // io.reactivex.functions.Function
                public final Object apply(Object obj) {
                    return ((ActionCategory) obj).getId();
                }
            }).toList().blockingGet()));
        }
        ((brc) a2.get()).aJl().compose(agL()).subscribeOn(Schedulers.io()).observeOn(AndroidSchedulers.mainThread()).toList().subscribe(new Consumer() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$y5zCBFu3-CZn_xf50X3ISDGMpN0
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                ServantDebugActivity.this.bp((List) obj);
            }
        }, new Consumer() { // from class: com.mimikko.servant.function.debug.-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                ((Throwable) obj).printStackTrace();
            }
        });
        bhr.end("refreshCategories");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ String bq(List list) throws Exception {
        return TextUtils.join(",", list);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void bp(List list) throws Exception {
        ServantActionEntity servantActionEntity = new ServantActionEntity();
        servantActionEntity.setDoc("所有(共" + list.size() + "条)");
        list.add(0, servantActionEntity);
        this.dgD.clearAll();
        this.dgD.addAll(list);
    }

    @Override // com.chad.library.adapter.base.BaseQuickAdapter.OnItemClickListener
    public void onItemClick(BaseQuickAdapter baseQuickAdapter, View view, int i) {
        if (i == 0) {
            if (this.dgC.isEmpty()) {
                return;
            }
            this.dgC.clear();
            baseQuickAdapter.notifyDataSetChanged();
            return;
        }
        if (this.dgC.isEmpty()) {
            baseQuickAdapter.notifyItemChanged(0);
        }
        CheckedTextView checkedTextView = (CheckedTextView) view.findViewById(R.id.text1);
        ServantAction item = this.dgD.getItem(i);
        if (this.dgC.contains(item)) {
            this.dgC.remove(item);
            checkedTextView.setChecked(false);
        } else {
            this.dgC.add(item);
            checkedTextView.setChecked(true);
        }
        baseQuickAdapter.notifyItemChanged(i);
    }

    private void axL() {
        if (!ee.ey().check(this)) {
            new bfz.a(this).l("提示!").n("您的手机没有授予悬浮窗权限，请开启后再试").a("现在去开启", new DialogInterface.OnClickListener() { // from class: com.mimikko.servant.function.debug.-$$Lambda$ServantDebugActivity$2MRDh1_1EscDe4rFScifqmTX-C8
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    ServantDebugActivity.this.n(dialogInterface, i);
                }
            }).b("暂不开启", (DialogInterface.OnClickListener) null).atN();
        } else {
            axM();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void n(DialogInterface dialogInterface, int i) {
        ee.ey().v(this);
    }

    private void axM() {
        ArrayList arrayList = new ArrayList();
        if (this.dgC.isEmpty()) {
            arrayList.addAll(this.dgD.getData());
            if (!arrayList.isEmpty()) {
                arrayList.remove(0);
            }
        } else if (this.dgz.getCheckedRadioButtonId() == b.i.rb1) {
            int indexOf = this.dgD.getData().indexOf(this.dgC.get(0));
            if (indexOf <= 0) {
                indexOf = 1;
            }
            arrayList.addAll(this.dgD.getData().subList(indexOf, this.dgD.getData().size()));
        } else {
            arrayList.addAll(this.dgC);
        }
        b.axO().gX(this);
        b.axO().e(arrayList, this.dgB);
        com.mimikko.common.utils.b.cq(this);
        finish();
    }

    private void axN() {
        b.axO().gY(this);
    }

    /* loaded from: classes2.dex */
    private class a extends BaseRecyclerAdapter<ServantAction> {
        private int textColor;

        public a() {
            super(R.layout.simple_list_item_multiple_choice);
            this.textColor = ContextCompat.getColor(ServantDebugActivity.this, bja.auY().avd() ? b.f.textColorBlackTint_custom : b.f.textColorBlackTint);
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // com.chad.library.adapter.base.BaseQuickAdapter
        @SuppressLint({"SetTextI18n"})
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void convert(BaseViewHolder baseViewHolder, ServantAction servantAction) {
            CheckedTextView checkedTextView = (CheckedTextView) baseViewHolder.getView(R.id.text1);
            checkedTextView.setPadding(0, 0, 0, 0);
            checkedTextView.setMaxLines(2);
            checkedTextView.setTextColor(this.textColor);
            if (baseViewHolder.getLayoutPosition() != 0) {
                checkedTextView.setText(servantAction.getId() + ":" + com.mimikko.servant.utils.a.jQ(servantAction.getCategoryId()) + ":" + servantAction.getDoc());
                checkedTextView.setChecked(ServantDebugActivity.this.dgC.contains(servantAction));
                return;
            }
            checkedTextView.setChecked(ServantDebugActivity.this.dgC.isEmpty());
            checkedTextView.setText(servantAction.getDoc());
        }
    }
}
