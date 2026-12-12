.class public Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;
.super Landroid/support/v7/app/AppCompatActivity;
.source "UpgradeActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "UpgradeActivity"

.field public static final bRt:I = 0x7d2

.field public static final bRu:I = -0x2

.field public static final bRv:I = -0x1

.field public static final bRw:J = 0x1f4L


# instance fields
.field private Ub:Landroid/widget/TextView;

.field private bRA:Landroid/view/View;

.field private bRB:Landroid/widget/TextView;

.field private bRC:Landroid/widget/TextView;

.field private bRD:Landroid/widget/ProgressBar;

.field private bRE:I

.field private bRF:Z

.field private bRG:Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;

.field bRH:Ljava/lang/Runnable;

.field private bRx:Landroid/widget/TextView;

.field private bRy:Landroid/widget/TextView;

.field private bRz:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Landroid/support/v7/app/AppCompatActivity;-><init>()V

    const/4 v0, -0x1

    .line 51
    iput v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRE:I

    const/4 v0, 0x0

    .line 52
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRF:Z

    .line 335
    new-instance v0, Lcom/mimikko/mimikkoui/analytics/bugly/-$$Lambda$UpgradeActivity$24Vy9XGZIWitojMj9nX-xIGbqMI;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/analytics/bugly/-$$Lambda$UpgradeActivity$24Vy9XGZIWitojMj9nX-xIGbqMI;-><init>(Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRH:Ljava/lang/Runnable;

    return-void
.end method

.method private ZJ()V
    .locals 3

    .line 112
    invoke-static {}, Ldef/bgc;->atT()Ldef/bgc;

    move-result-object v0

    iget v0, v0, Ldef/bgc;->themeColor:I

    if-nez v0, :cond_0

    return-void

    .line 116
    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRC:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 117
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-lt v1, v2, :cond_1

    .line 118
    iget-object v1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRD:Landroid/widget/ProgressBar;

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 120
    :cond_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRx:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private ZK()V
    .locals 3

    .line 242
    invoke-static {}, Lcom/tencent/bugly/beta/Beta;->getStrategyTask()Lcom/tencent/bugly/beta/download/DownloadTask;

    move-result-object v0

    .line 243
    invoke-virtual {v0}, Lcom/tencent/bugly/beta/download/DownloadTask;->getStatus()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 244
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->finish()V

    goto :goto_1

    .line 245
    :cond_0
    invoke-virtual {v0}, Lcom/tencent/bugly/beta/download/DownloadTask;->getStatus()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    .line 246
    sget-boolean v1, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRj:Z

    if-eqz v1, :cond_1

    .line 247
    invoke-static {}, Lcom/tencent/bugly/beta/Beta;->startDownload()Lcom/tencent/bugly/beta/download/DownloadTask;

    goto :goto_0

    .line 249
    :cond_1
    invoke-static {p0, v0}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->a(Landroid/content/Context;Lcom/tencent/bugly/beta/download/DownloadTask;)V

    .line 251
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->finish()V

    goto :goto_1

    .line 252
    :cond_2
    invoke-static {p0}, Ldef/bhc;->bf(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 253
    iget v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRE:I

    const/4 v1, -0x2

    if-eq v0, v1, :cond_3

    .line 254
    invoke-static {p0}, Ldef/bhc;->gh(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 255
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->ZL()V

    goto :goto_1

    .line 257
    :cond_3
    invoke-static {}, Lcom/tencent/bugly/beta/Beta;->startDownload()Lcom/tencent/bugly/beta/download/DownloadTask;

    .line 258
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRH:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_1

    :cond_4
    const-string v0, "\u7f51\u7edc\u672a\u8fde\u63a5\uff0c\u8bf7\u8fde\u63a5\u7f51\u7edc\u540e\u91cd\u8bd5~"

    .line 261
    invoke-static {p0, v0}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    :goto_1
    return-void
.end method

.method private ZL()V
    .locals 2

    const/4 v0, -0x2

    const/4 v1, 0x0

    .line 281
    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->a(ILcom/tencent/bugly/beta/download/DownloadTask;)V

    return-void
.end method

.method private ZM()V
    .locals 3

    const/4 v0, 0x1

    .line 325
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRF:Z

    .line 326
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRH:Ljava/lang/Runnable;

    invoke-static {v0}, Ldef/bhp;->G(Ljava/lang/Runnable;)V

    .line 327
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRH:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1f4

    invoke-static {v0, v1, v2}, Ldef/bhp;->d(Ljava/lang/Runnable;J)V

    return-void
.end method

.method private ZN()V
    .locals 1

    const/4 v0, 0x0

    .line 331
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRF:Z

    .line 332
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRH:Ljava/lang/Runnable;

    invoke-static {v0}, Ldef/bhp;->G(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic ZO()V
    .locals 1

    .line 336
    invoke-static {}, Lcom/tencent/bugly/beta/Beta;->getStrategyTask()Lcom/tencent/bugly/beta/download/DownloadTask;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 338
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->c(Lcom/tencent/bugly/beta/download/DownloadTask;)V

    .line 339
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->e(Lcom/tencent/bugly/beta/download/DownloadTask;)V

    .line 340
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRF:Z

    if-eqz v0, :cond_0

    .line 341
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->ZM()V

    :cond_0
    return-void
.end method

.method private a(ILcom/tencent/bugly/beta/download/DownloadTask;)V
    .locals 5
    .param p2    # Lcom/tencent/bugly/beta/download/DownloadTask;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 128
    iget v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRE:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    const-string v0, "UpgradeActivity"

    .line 131
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateContent old status="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRE:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", now status="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    iput p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRE:I

    .line 134
    invoke-static {}, Lcom/tencent/bugly/beta/Beta;->getUpgradeInfo()Lcom/tencent/bugly/beta/UpgradeInfo;

    move-result-object p1

    .line 135
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRy:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 136
    iget v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRE:I

    const/4 v2, -0x2

    const v3, 0x800003

    const/16 v4, 0x8

    if-eq v0, v2, :cond_2

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 166
    :pswitch_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->Ub:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 167
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRA:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 168
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRz:Landroid/widget/ImageView;

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 169
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->d(Lcom/tencent/bugly/beta/download/DownloadTask;)V

    .line 170
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRy:Landroid/widget/TextView;

    sget p2, Lcom/mimikko/mimikkoui/analytics/d$j;->bugly_update_download_close_tip:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_0

    .line 156
    :pswitch_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->Ub:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 157
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRA:Landroid/view/View;

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 158
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRz:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 159
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRz:Landroid/widget/ImageView;

    sget p2, Lcom/mimikko/mimikkoui/analytics/d$f;->ic_prompt_success_100dp:I

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 160
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRy:Landroid/widget/TextView;

    const-string p2, "\u4e0b\u8f7d\u5b8c\u6210\uff01"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 161
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRy:Landroid/widget/TextView;

    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_0

    :pswitch_2
    if-nez p1, :cond_1

    .line 141
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->finish()V

    return-void

    .line 144
    :cond_1
    iget-object p2, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->Ub:Landroid/widget/TextView;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 145
    iget-object p2, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRA:Landroid/view/View;

    invoke-virtual {p2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 146
    iget-object p2, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRz:Landroid/widget/ImageView;

    invoke-virtual {p2, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 147
    iget-object p2, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->Ub:Landroid/widget/TextView;

    iget-object v0, p1, Lcom/tencent/bugly/beta/UpgradeInfo;->title:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 148
    iget-object p2, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRy:Landroid/widget/TextView;

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->b(Lcom/tencent/bugly/beta/UpgradeInfo;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    iget-object p2, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRy:Landroid/widget/TextView;

    const-string v0, "\n\n"

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 150
    iget-object p2, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRy:Landroid/widget/TextView;

    sget v0, Lcom/mimikko/mimikkoui/analytics/d$j;->bugly_update_title_new_feature:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 151
    iget-object p2, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRy:Landroid/widget/TextView;

    iget-object p1, p1, Lcom/tencent/bugly/beta/UpgradeInfo;->newFeature:Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 152
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRy:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_0

    .line 174
    :cond_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->Ub:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 175
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRA:Landroid/view/View;

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 176
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRz:Landroid/widget/ImageView;

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 177
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->Ub:Landroid/widget/TextView;

    sget-object p2, Lcom/tencent/bugly/beta/Beta;->strNetworkTipsTitle:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 178
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRy:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 179
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRy:Landroid/widget/TextView;

    sget-object p2, Lcom/tencent/bugly/beta/Beta;->strNetworkTipsMessage:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 180
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRx:Landroid/widget/TextView;

    const p2, 0x104000a

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    .line 184
    :goto_0
    iget p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRE:I

    const/4 p2, 0x2

    if-ne p1, p2, :cond_3

    .line 186
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->ZM()V

    goto :goto_1

    .line 188
    :cond_3
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->ZN()V

    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;Lcom/tencent/bugly/beta/download/DownloadTask;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->c(Lcom/tencent/bugly/beta/download/DownloadTask;)V

    return-void
.end method

.method private synthetic aD(Landroid/view/View;)V
    .locals 1

    const-string p1, "UpgradeActivity"

    const-string v0, "cancelDownload"

    .line 81
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->finish()V

    return-void
.end method

.method private synthetic aE(Landroid/view/View;)V
    .locals 0

    .line 77
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->ZK()V

    return-void
.end method

.method private b(Lcom/tencent/bugly/beta/UpgradeInfo;)Ljava/lang/String;
    .locals 5

    .line 291
    iget-object v0, p1, Lcom/tencent/bugly/beta/UpgradeInfo;->versionName:Ljava/lang/String;

    .line 292
    iget-wide v1, p1, Lcom/tencent/bugly/beta/UpgradeInfo;->fileSize:J

    invoke-static {v1, v2}, Ldef/bgw;->cC(J)Ljava/lang/String;

    move-result-object v1

    .line 293
    iget-wide v2, p1, Lcom/tencent/bugly/beta/UpgradeInfo;->publishTime:J

    invoke-static {v2, v3}, Ldef/bgs;->cA(J)Ljava/lang/String;

    move-result-object p1

    .line 294
    sget v2, Lcom/mimikko/mimikkoui/analytics/d$j;->bugly_update_info:I

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    aput-object p1, v3, v0

    invoke-virtual {p0, v2, v3}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private c(Lcom/tencent/bugly/beta/download/DownloadTask;)V
    .locals 1
    .param p1    # Lcom/tencent/bugly/beta/download/DownloadTask;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 124
    invoke-virtual {p1}, Lcom/tencent/bugly/beta/download/DownloadTask;->getStatus()I

    move-result v0

    invoke-direct {p0, v0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->a(ILcom/tencent/bugly/beta/download/DownloadTask;)V

    return-void
.end method

.method private f(Lcom/tencent/bugly/beta/download/DownloadTask;)F
    .locals 5

    .line 316
    invoke-virtual {p1}, Lcom/tencent/bugly/beta/download/DownloadTask;->getTotalLength()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    const/4 p1, 0x0

    return p1

    .line 320
    :cond_0
    invoke-virtual {p1}, Lcom/tencent/bugly/beta/download/DownloadTask;->getSavedLength()J

    move-result-wide v2

    long-to-float p1, v2

    long-to-float v0, v0

    div-float/2addr p1, v0

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float p1, p1, v0

    return p1
.end method

.method public static synthetic lambda$24Vy9XGZIWitojMj9nX-xIGbqMI(Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->ZO()V

    return-void
.end method

.method public static synthetic lambda$66xoM0N0QtqCLg-frxShNcgfRVo(Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->aE(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$EOUENVpqgScMXYnqWU2zgSYRYLQ(Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->aD(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public d(Lcom/tencent/bugly/beta/download/DownloadTask;)V
    .locals 7

    .line 202
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->f(Lcom/tencent/bugly/beta/download/DownloadTask;)F

    move-result v0

    .line 203
    iget-object v1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRC:Landroid/widget/TextView;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    const-string v3, "%.1f%%"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 204
    iget-object v1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRD:Landroid/widget/ProgressBar;

    float-to-int v0, v0

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 205
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRy:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 206
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRB:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/tencent/bugly/beta/download/DownloadTask;->getStatus()I

    move-result p1

    const/4 v1, 0x3

    if-ne p1, v1, :cond_0

    const-string p1, "\u8f6f\u4ef6\u4e0b\u8f7d\u5df2\u6682\u505c"

    goto :goto_0

    :cond_0
    const-string p1, "\u8f6f\u4ef6\u4e0b\u8f7d\u4e2d"

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public e(Lcom/tencent/bugly/beta/download/DownloadTask;)V
    .locals 3

    .line 211
    invoke-virtual {p1}, Lcom/tencent/bugly/beta/download/DownloadTask;->getStatus()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 231
    :pswitch_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRx:Landroid/widget/TextView;

    const-string v0, "\u7ee7\u7eed"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 226
    :pswitch_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRx:Landroid/widget/TextView;

    const-string v1, "\u5173\u95ed"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 227
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->d(Lcom/tencent/bugly/beta/download/DownloadTask;)V

    goto :goto_1

    .line 219
    :pswitch_2
    invoke-virtual {p1}, Lcom/tencent/bugly/beta/download/DownloadTask;->getSaveFile()Ljava/io/File;

    move-result-object p1

    const-string v0, "UpgradeActivity"

    .line 220
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateBtn DownloadCompleted savedFile="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_0

    .line 221
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 220
    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRx:Landroid/widget/TextView;

    const-string v0, "\u5b89\u88c5"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 215
    :pswitch_3
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRx:Landroid/widget/TextView;

    const-string v0, "\u66f4\u65b0"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_3
        :pswitch_3
    .end packed-switch
.end method

.method public eY(Ljava/lang/String;)Landroid/view/View;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 306
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 57
    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 58
    sget p1, Lcom/mimikko/mimikkoui/analytics/d$i;->activity_upgrade:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->setContentView(I)V

    .line 59
    sget p1, Lcom/mimikko/mimikkoui/analytics/d$g;->dialog_title:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->Ub:Landroid/widget/TextView;

    .line 60
    sget p1, Lcom/mimikko/mimikkoui/analytics/d$g;->dialog_text_message:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRy:Landroid/widget/TextView;

    .line 61
    sget p1, Lcom/mimikko/mimikkoui/analytics/d$g;->message_layout:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRG:Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;

    .line 62
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRG:Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;

    const/high16 v0, 0x43960000    # 300.0f

    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MaxScrollView;->setMaxHeight(I)V

    .line 63
    sget p1, Lcom/mimikko/mimikkoui/analytics/d$g;->btn_negative:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 64
    sget v0, Lcom/mimikko/mimikkoui/analytics/d$g;->btn_neutral:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 65
    sget v0, Lcom/mimikko/mimikkoui/analytics/d$g;->btn_positive:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRx:Landroid/widget/TextView;

    .line 66
    sget v0, Lcom/mimikko/mimikkoui/analytics/d$g;->image_tip:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRz:Landroid/widget/ImageView;

    .line 67
    sget v0, Lcom/mimikko/mimikkoui/analytics/d$g;->layout_upgrade_progress:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRA:Landroid/view/View;

    .line 68
    sget v0, Lcom/mimikko/mimikkoui/analytics/d$g;->progress_title:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRB:Landroid/widget/TextView;

    .line 69
    sget v0, Lcom/mimikko/mimikkoui/analytics/d$g;->progress_text:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRC:Landroid/widget/TextView;

    .line 70
    sget v0, Lcom/mimikko/mimikkoui/analytics/d$g;->progressbar:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRD:Landroid/widget/ProgressBar;

    .line 71
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->ZJ()V

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRH:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 77
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->bRx:Landroid/widget/TextView;

    new-instance v1, Lcom/mimikko/mimikkoui/analytics/bugly/-$$Lambda$UpgradeActivity$66xoM0N0QtqCLg-frxShNcgfRVo;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/analytics/bugly/-$$Lambda$UpgradeActivity$66xoM0N0QtqCLg-frxShNcgfRVo;-><init>(Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 80
    new-instance v0, Lcom/mimikko/mimikkoui/analytics/bugly/-$$Lambda$UpgradeActivity$EOUENVpqgScMXYnqWU2zgSYRYLQ;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/analytics/bugly/-$$Lambda$UpgradeActivity$EOUENVpqgScMXYnqWU2zgSYRYLQ;-><init>(Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 87
    new-instance p1, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity$1;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity$1;-><init>(Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;)V

    invoke-static {p1}, Lcom/tencent/bugly/beta/Beta;->registerDownloadListener(Lcom/tencent/bugly/beta/download/DownloadListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 194
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onDestroy()V

    .line 195
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->ZN()V

    .line 197
    invoke-static {}, Lcom/tencent/bugly/beta/Beta;->unregisterDownloadListener()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0
    .param p2    # [Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # [I
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 268
    invoke-super {p0, p1, p2, p3}, Landroid/support/v7/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x7d2

    if-ne p1, p2, :cond_1

    .line 270
    invoke-static {p3}, Lcom/mimikko/mimikkoui/analytics/bugly/b;->o([I)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "UpgradeActivity"

    const-string p2, "onRequestPermissionsResult grant permissions!"

    .line 271
    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/analytics/bugly/UpgradeActivity;->ZK()V

    goto :goto_0

    :cond_0
    const-string p1, "UpgradeActivity"

    const-string p2, "onRequestPermissionsResult deny permissions!"

    .line 274
    invoke-static {p1, p2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "\u8bf7\u5148\u6388\u4e88\u5b58\u50a8\u6743\u9650\u540e\u518d\u6b21\u4e0b\u8f7d\uff01"

    .line 275
    invoke-static {p0, p1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    return-void
.end method
