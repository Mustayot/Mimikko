.class public Lcom/mimikko/mimikkoui/launcher3/Launcher3AppLife;
.super Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;
.source "Launcher3AppLife.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "Launcher3AppLife"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;-><init>()V

    return-void
.end method

.method private synthetic agD()V
    .locals 3

    const-string v0, "Pinyin.init"

    .line 43
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 44
    invoke-static {}, Ldef/zb;->GV()Ldef/zb$a;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/Launcher3AppLife;->aX:Landroid/app/Application;

    invoke-static {v1}, Ldef/zo;->bq(Landroid/content/Context;)Ldef/zo;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/zb$a;->b(Ldef/zg;)Ldef/zb$a;

    move-result-object v0

    .line 45
    new-instance v1, Ldef/bah;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/Launcher3AppLife;->aX:Landroid/app/Application;

    invoke-direct {v1, v2}, Ldef/bah;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Ldef/zb$a;->b(Ldef/zg;)Ldef/zb$a;

    .line 46
    invoke-static {v0}, Ldef/zb;->a(Ldef/zb$a;)V

    const-string v0, "Pinyin.init"

    .line 47
    invoke-static {v0}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$PhrjCEoNu3xrqY3GfL8TuNMxi18(Lcom/mimikko/mimikkoui/launcher3/Launcher3AppLife;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/Launcher3AppLife;->agD()V

    return-void
.end method


# virtual methods
.method public e(Landroid/app/Application;)V
    .locals 1

    .line 23
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;->e(Landroid/app/Application;)V

    .line 24
    invoke-static {}, Ldef/bgp;->afV()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 27
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/Launcher3AppLife;->aX:Landroid/app/Application;

    const-string v0, ""

    invoke-static {p1, v0}, Ldef/bhh;->aa(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    const-string p1, "Launcher3#init"

    .line 31
    invoke-static {p1}, Ldef/bhr;->ix(Ljava/lang/String;)V

    return-void
.end method

.method public onCreate()V
    .locals 2

    .line 36
    invoke-super {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;->onCreate()V

    const-string v0, "mimikko_sp"

    .line 38
    invoke-static {v0}, Ldef/bey;->hU(Ljava/lang/String;)V

    .line 39
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/Launcher3AppLife;->aX:Landroid/app/Application;

    const-string v1, ""

    invoke-static {v0, v1}, Ldef/bhh;->aa(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 42
    :cond_0
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/-$$Lambda$Launcher3AppLife$PhrjCEoNu3xrqY3GfL8TuNMxi18;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/-$$Lambda$Launcher3AppLife$PhrjCEoNu3xrqY3GfL8TuNMxi18;-><init>(Lcom/mimikko/mimikkoui/launcher3/Launcher3AppLife;)V

    invoke-static {v0}, Ldef/bhp;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
