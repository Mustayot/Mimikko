.class public final Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity$a;
.super Ljava/lang/Object;
.source "GameActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xd
    }
    aMB = {
        0x1,
        0x0,
        0x3
    }
    aMC = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\u0018\u00002\u00020\u0001B\u000f\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004B\u0005\u00a2\u0006\u0002\u0010\u0005J\n\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0007J\u0010\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\rH\u0007J\u0010\u0010\u0011\u001a\u00020\u000f2\u0006\u0010\u0012\u001a\u00020\rH\u0007R\"\u0010\u0006\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0007X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0013"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity$AndroidJsInterface;",
        "",
        "activity",
        "Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;",
        "(Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;)V",
        "()V",
        "mActivity",
        "Ljava/lang/ref/WeakReference;",
        "getMActivity",
        "()Ljava/lang/ref/WeakReference;",
        "setMActivity",
        "(Ljava/lang/ref/WeakReference;)V",
        "getThemeColour",
        "",
        "shareGame",
        "",
        "jsonData",
        "showToast",
        "msg",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# instance fields
.field private bRY:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;)V
    .locals 1
    .param p1    # Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "activity"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity$a;-><init>()V

    .line 65
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity$a;->bRY:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/ref/WeakReference;)V
    .locals 0
    .param p1    # Ljava/lang/ref/WeakReference;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;",
            ">;)V"
        }
    .end annotation

    .line 62
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity$a;->bRY:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public final ahm()Ljava/lang/ref/WeakReference;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation

    .line 62
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity$a;->bRY:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method public final getThemeColour()Ljava/lang/String;
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .annotation build Ldef/ckb;
    .end annotation

    const-string v0, "GameActivity"

    const-string v1, " getThemeColour "

    .line 71
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    const-string v1, "SkinManager.getInstance()"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 74
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    const-string v1, "SkinManager.getInstance()"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    .line 75
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final shareGame(Ljava/lang/String;)V
    .locals 3
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "jsonData"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "GameActivity"

    .line 83
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " show game data is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity$a;->bRY:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;->gj(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final showToast(Ljava/lang/String;)V
    .locals 3
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "msg"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "GameActivity"

    .line 89
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " show toast msg is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity$a;->bRY:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;->showToast(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
