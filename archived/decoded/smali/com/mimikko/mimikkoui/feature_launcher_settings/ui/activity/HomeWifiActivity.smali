.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "HomeWifiActivity.java"

# interfaces
.implements Ldef/awx$b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Ldef/axb;",
        ">;",
        "Ldef/awx$b;"
    }
.end annotation

.annotation build Ldef/ff;
    path = "/launcher_settings/homewifi"
.end annotation


# instance fields
.field private AJ:Landroid/content/BroadcastReceiver;

.field private final bRL:I

.field private bWv:Landroid/widget/TextView;

.field private cbu:Landroid/widget/ListView;

.field private cbv:Landroid/widget/LinearLayout;

.field private cbw:Landroid/view/View;

.field private cby:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    const/16 v0, 0x44c

    .line 36
    iput v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->bRL:I

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;)Ldef/bih;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cYO:Ldef/bih;

    return-object p0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;)Ldef/bih;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cYO:Ldef/bih;

    return-object p0
.end method

.method private synthetic bc(Landroid/view/View;)V
    .locals 0

    .line 73
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->aew()V

    return-void
.end method

.method private synthetic e(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 82
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cYO:Ldef/bih;

    check-cast p1, Ldef/axb;

    invoke-virtual {p1, p3}, Ldef/axb;->kp(I)V

    return-void
.end method

.method public static synthetic lambda$3Yq9lmar4LP56IzE3e3ysAbC2qQ(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->e(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method

.method public static synthetic lambda$uqPf-gkQjX2DJ6CJSJ2-OIWRC7A(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->bc(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method protected abX()I
    .locals 1

    .line 45
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->common_toolbar_white:I

    return v0
.end method

.method public abY()V
    .locals 2

    .line 57
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->home_wifi_list:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cbu:Landroid/widget/ListView;

    .line 59
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->ll_container:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cbv:Landroid/widget/LinearLayout;

    .line 61
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->home_wifi_header_container:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    .line 63
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->iv_header_line:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cbw:Landroid/view/View;

    .line 65
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->tv_header_label:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->bWv:Landroid/widget/TextView;

    const/4 v0, 0x1

    .line 67
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->eP(Z)V

    return-void
.end method

.method public aca()V
    .locals 2

    .line 73
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->save:I

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HomeWifiActivity$uqPf-gkQjX2DJ6CJSJ2-OIWRC7A;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HomeWifiActivity$uqPf-gkQjX2DJ6CJSJ2-OIWRC7A;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->b(ILandroid/view/View$OnClickListener;)V

    .line 75
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->bWv:Landroid/widget/TextView;

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->wifi_specific:I

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 77
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cYO:Ldef/bih;

    check-cast v0, Ldef/axb;

    invoke-virtual {v0}, Ldef/axb;->adV()V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 82
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cbu:Landroid/widget/ListView;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HomeWifiActivity$3Yq9lmar4LP56IzE3e3ysAbC2qQ;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/-$$Lambda$HomeWifiActivity$3Yq9lmar4LP56IzE3e3ysAbC2qQ;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 27
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->aev()Ldef/axb;

    move-result-object v0

    return-object v0
.end method

.method public adX()V
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->AJ:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_0

    .line 116
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity$1;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->AJ:Landroid/content/BroadcastReceiver;

    :cond_0
    return-void
.end method

.method public adY()V
    .locals 3

    .line 130
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->AJ:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    .line 132
    :try_start_0
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.net.wifi.SCAN_RESULTS"

    .line 133
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 134
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->AJ:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 136
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public adZ()V
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cby:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;

    if-nez v0, :cond_0

    return-void

    .line 155
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cby:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;->notifyDataSetChanged()V

    return-void
.end method

.method public aea()V
    .locals 2

    .line 161
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "android.settings.LOCATION_SOURCE_SETTINGS"

    .line 162
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0x44c

    .line 163
    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 165
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const-string v0, "\u9601\u4e0b,\u5b9a\u4f4d\u670d\u52a1\u672a\u5f00\u542f~"

    .line 166
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->fB(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public aeb()V
    .locals 0

    .line 172
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->finish()V

    return-void
.end method

.method protected aev()Ldef/axb;
    .locals 1

    .line 87
    new-instance v0, Ldef/axb;

    invoke-direct {v0}, Ldef/axb;-><init>()V

    return-object v0
.end method

.method public aew()V
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cbu:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cbu:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    instance-of v0, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;

    if-nez v0, :cond_0

    goto :goto_0

    .line 97
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cYO:Ldef/bih;

    check-cast v0, Ldef/axb;

    invoke-virtual {v0}, Ldef/axb;->adW()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public am(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;",
            ">;)V"
        }
    .end annotation

    .line 143
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cby:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;

    if-nez v0, :cond_0

    .line 144
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;

    invoke-direct {v0, p1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;-><init>(Ljava/util/List;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cby:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;

    .line 145
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cbu:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cby:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 147
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->adZ()V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 40
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->activity_home_wifi:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 50
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cbv:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 51
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cbw:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 177
    invoke-super {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 178
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cYO:Ldef/bih;

    if-eqz p1, :cond_0

    .line 179
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->cYO:Ldef/bih;

    check-cast p1, Ldef/axb;

    invoke-virtual {p1}, Ldef/axb;->adU()V

    :cond_0
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 102
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;->onDestroy()V

    .line 103
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->AJ:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    .line 105
    :try_start_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->AJ:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 106
    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HomeWifiActivity;->AJ:Landroid/content/BroadcastReceiver;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 108
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method
