.class public Lcom/mimikko/mimikkoui/float_ball/FloatBallAppLife;
.super Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;
.source "FloatBallAppLife.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;-><init>()V

    return-void
.end method

.method private static synthetic dx(Landroid/content/Context;)V
    .locals 1

    .line 27
    invoke-static {}, Ldef/ee;->ey()Ldef/ee;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/ee;->check(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 28
    invoke-static {}, Lcom/mimikko/mimikkoui/float_ball/d;->agP()Lcom/mimikko/mimikkoui/float_ball/d;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/float_ball/d;->dR(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$sI_m9TergoCzhtAbRONBm7eFTN0(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/float_ball/FloatBallAppLife;->dx(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 4

    .line 20
    invoke-super {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;->onCreate()V

    .line 21
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/FloatBallAppLife;->aX:Landroid/app/Application;

    const-string v1, ""

    invoke-static {v0, v1}, Ldef/bhh;->aa(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 24
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/FloatBallAppLife;->aX:Landroid/app/Application;

    .line 25
    invoke-static {v0}, Lcom/mimikko/mimikkoui/float_ball/g;->dY(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 26
    new-instance v1, Lcom/mimikko/mimikkoui/float_ball/-$$Lambda$FloatBallAppLife$sI_m9TergoCzhtAbRONBm7eFTN0;

    invoke-direct {v1, v0}, Lcom/mimikko/mimikkoui/float_ball/-$$Lambda$FloatBallAppLife$sI_m9TergoCzhtAbRONBm7eFTN0;-><init>(Landroid/content/Context;)V

    const-wide/16 v2, 0x64

    invoke-static {v1, v2, v3}, Ldef/bhp;->d(Ljava/lang/Runnable;J)V

    :cond_1
    return-void
.end method
