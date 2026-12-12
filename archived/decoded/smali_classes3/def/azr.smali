.class public Ldef/azr;
.super Ljava/lang/Object;
.source "ThemeModel.java"

# interfaces
.implements Ldef/bfc$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/azr$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ThemeModel"


# instance fields
.field private cdx:Ldef/bfa;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    new-instance v0, Ldef/azr$a;

    invoke-direct {v0}, Ldef/azr$a;-><init>()V

    invoke-static {v0}, Ldef/bfn;->a(Ldef/bev;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ldef/bfa;

    invoke-direct {v0}, Ldef/bfa;-><init>()V

    iput-object v0, p0, Ldef/azr;->cdx:Ldef/bfa;

    return-void
.end method

.method private amy()Z
    .locals 5

    .line 46
    invoke-static {}, Lcom/android/launcher3/ad;->kv()Lcom/android/launcher3/ad;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 50
    :cond_0
    invoke-virtual {v0}, Lcom/android/launcher3/ad;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 51
    invoke-static {}, Ldef/bfc;->atp()Ldef/bfc;

    move-result-object v3

    iget-object v4, p0, Ldef/azr;->cdx:Ldef/bfa;

    invoke-virtual {v3, v2, v4}, Ldef/bfc;->c(Landroid/content/Context;Ldef/bfa;)Ldef/bfa;

    move-result-object v3

    .line 52
    invoke-static {}, Ldef/bfl;->aty()Ldef/bfl;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ldef/bfl;->b(Landroid/content/Context;Ldef/bfa;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 53
    invoke-virtual {p0, v2}, Ldef/azr;->eF(Landroid/content/Context;)Ldef/bfa;

    const-string v0, "ThemeModel"

    .line 54
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "appTheme notifyThemeChanged error info="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ldef/bfn;->e(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 57
    :cond_1
    invoke-static {}, Ldef/bfc;->atp()Ldef/bfc;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ldef/bfc;->d(Landroid/content/Context;Ldef/bfa;)V

    .line 58
    invoke-virtual {v0}, Lcom/android/launcher3/ad;->iB()V

    .line 59
    invoke-static {}, Ldef/azs;->amE()V

    .line 60
    invoke-static {}, Ldef/bfl;->aty()Ldef/bfl;

    move-result-object v0

    invoke-virtual {v0, v2, v1}, Ldef/bfl;->E(Landroid/content/Context;I)V

    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public a(Landroid/app/Activity;Ldef/bfg;)V
    .locals 4
    .param p1    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/UiThread;
    .end annotation

    .line 100
    iget-object v0, p0, Ldef/azr;->cdx:Ldef/bfa;

    iget-object v0, v0, Ldef/bfa;->packageName:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/azr;->cdx:Ldef/bfa;

    iget-object v0, v0, Ldef/bfa;->packageName:Ljava/lang/String;

    .line 101
    invoke-static {p1, v0}, Ldef/bgp;->T(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 102
    :goto_0
    iget-object v1, p0, Ldef/azr;->cdx:Ldef/bfa;

    iput v0, v1, Ldef/bfa;->versionCode:I

    const-string v1, "ThemeModel"

    .line 103
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateThemePack mThemeInfo="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ldef/azr;->cdx:Ldef/bfa;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bfn;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    new-instance v1, Ldef/bff;

    invoke-direct {v1}, Ldef/bff;-><init>()V

    iget-object v2, p0, Ldef/azr;->cdx:Ldef/bfa;

    iget-object v2, v2, Ldef/bfa;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ldef/bff;->hX(Ljava/lang/String;)Ldef/bff;

    move-result-object v1

    iget-object v2, p0, Ldef/azr;->cdx:Ldef/bfa;

    iget v2, v2, Ldef/bfa;->themeType:I

    .line 105
    invoke-virtual {v1, v2}, Ldef/bff;->nI(I)Ldef/bff;

    move-result-object v1

    iget-object v2, p0, Ldef/azr;->cdx:Ldef/bfa;

    iget-object v2, v2, Ldef/bfa;->packageName:Ljava/lang/String;

    .line 106
    invoke-virtual {v1, v2}, Ldef/bff;->hV(Ljava/lang/String;)Ldef/bff;

    move-result-object v1

    .line 107
    invoke-virtual {v1, v0}, Ldef/bff;->nJ(I)Ldef/bff;

    move-result-object v0

    .line 108
    invoke-virtual {v0, p2}, Ldef/bff;->a(Ldef/bfg;)Ldef/bff;

    move-result-object p2

    .line 109
    invoke-virtual {p2, p1}, Ldef/bff;->ab(Landroid/app/Activity;)Ldef/bfe;

    return-void
.end method

.method public amA()I
    .locals 1

    .line 85
    iget-object v0, p0, Ldef/azr;->cdx:Ldef/bfa;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/azr;->cdx:Ldef/bfa;

    iget v0, v0, Ldef/bfa;->versionCode:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public amB()V
    .locals 0

    .line 90
    invoke-direct {p0}, Ldef/azr;->amy()Z

    return-void
.end method

.method public amC()V
    .locals 0

    .line 95
    invoke-static {}, Ldef/azs;->amF()V

    return-void
.end method

.method public amz()Ljava/lang/String;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 81
    iget-object v0, p0, Ldef/azr;->cdx:Ldef/bfa;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/azr;->cdx:Ldef/bfa;

    iget-object v0, v0, Ldef/bfa;->packageName:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public eE(Landroid/content/Context;)V
    .locals 3

    const-string v0, "ThemeModel"

    const-string v1, "start"

    .line 31
    invoke-static {v0, v1}, Ldef/bfn;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    invoke-static {}, Ldef/azs;->clearAll()V

    .line 33
    invoke-static {}, Ldef/bfc;->atp()Ldef/bfc;

    move-result-object v0

    iget-object v1, p0, Ldef/azr;->cdx:Ldef/bfa;

    invoke-virtual {v0, p1, v1}, Ldef/bfc;->c(Landroid/content/Context;Ldef/bfa;)Ldef/bfa;

    move-result-object v0

    .line 34
    invoke-virtual {v0}, Ldef/bfa;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bfa;

    .line 35
    invoke-static {}, Ldef/bfl;->aty()Ldef/bfl;

    move-result-object v2

    invoke-virtual {v2, p1, v0}, Ldef/bfl;->b(Landroid/content/Context;Ldef/bfa;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 36
    invoke-virtual {p0, p1}, Ldef/azr;->eF(Landroid/content/Context;)Ldef/bfa;

    .line 38
    :cond_0
    iget v1, v1, Ldef/bfa;->versionCode:I

    iget v0, v0, Ldef/bfa;->versionCode:I

    if-ne v1, v0, :cond_1

    .line 39
    invoke-static {}, Ldef/bfc;->atp()Ldef/bfc;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bfc;->fO(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 40
    :cond_1
    invoke-static {p1}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/ad;->iB()V

    :cond_2
    return-void
.end method

.method public eF(Landroid/content/Context;)Ldef/bfa;
    .locals 2

    .line 71
    new-instance v0, Ldef/bfa;

    invoke-direct {v0}, Ldef/bfa;-><init>()V

    const/4 v1, 0x0

    .line 72
    iput v1, v0, Ldef/bfa;->themeType:I

    const-string v1, "\u65e0"

    .line 73
    iput-object v1, v0, Ldef/bfa;->name:Ljava/lang/String;

    .line 74
    iput-object v0, p0, Ldef/azr;->cdx:Ldef/bfa;

    .line 75
    invoke-static {}, Ldef/bfc;->atp()Ldef/bfc;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Ldef/bfc;->d(Landroid/content/Context;Ldef/bfa;)V

    return-object v0
.end method
