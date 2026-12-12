.class public final Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;
.super Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;
.source "GameActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/information/games"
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
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008\u0007\u0018\u00002\u00020\u0001:\u0001\u000fB\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0003\u001a\u00020\u0004H\u0016J\u0008\u0010\u0005\u001a\u00020\u0006H\u0014J\u0012\u0010\u0007\u001a\u00020\u00082\u0008\u0010\t\u001a\u0004\u0018\u00010\nH\u0014J\u000e\u0010\u000b\u001a\u00020\u00082\u0006\u0010\u000c\u001a\u00020\u0004J\u000e\u0010\r\u001a\u00020\u00082\u0006\u0010\u000e\u001a\u00020\u0004\u00a8\u0006\u0010"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;",
        "Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;",
        "()V",
        "getLoadUrl",
        "",
        "isActionBarOverlay",
        "",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onShowShareGame",
        "jsonData",
        "showToast",
        "msg",
        "AndroidJsInterface",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected agC()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public ahy()Ljava/lang/String;
    .locals 2
    .annotation build Ldef/cka;
    .end annotation

    .line 28
    sget-object v0, Ldef/ath;->bJt:Ljava/lang/String;

    const-string v1, "Keys.WEB_H5_GAME_URL"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public final gj(Ljava/lang/String;)V
    .locals 2
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "jsonData"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    sget-object v0, Lcom/mimikko/mimikkoui/information_feature/d;->chQ:Lcom/mimikko/mimikkoui/information_feature/d;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, p1, v1}, Lcom/mimikko/mimikkoui/information_feature/d;->e(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4
    .param p1    # Landroid/os/Bundle;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 35
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/web_library/sonic/BaseSonicActivity;->onCreate(Landroid/os/Bundle;)V

    .line 36
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;->avt()V

    const/4 p1, 0x0

    .line 37
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;->or(I)V

    .line 38
    sget-object v0, Ldef/ath;->bJt:Ljava/lang/String;

    const-string v1, "Keys.WEB_H5_GAME_URL"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 39
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;->finish()V

    .line 41
    :cond_1
    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity$a;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity$a;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;)V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;->aW(Ljava/lang/Object;)V

    .line 42
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    const-string v1, "SkinManager.getInstance()"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 43
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    const-string v3, "SkinManager.getInstance()"

    invoke-static {v2, v3}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Ldef/bja;->auZ()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;->I(Landroid/graphics/drawable/Drawable;)V

    .line 44
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;->os(I)V

    goto :goto_1

    .line 46
    :cond_2
    move-object p1, p0

    check-cast p1, Landroid/content/Context;

    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$f;->gameWindowBackgroundColor:I

    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/game/GameActivity;->os(I)V

    :goto_1
    return-void
.end method

.method public final showToast(Ljava/lang/String;)V
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "msg"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    return-void
.end method
