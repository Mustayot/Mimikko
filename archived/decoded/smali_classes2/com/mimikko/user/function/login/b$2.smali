.class Lcom/mimikko/user/function/login/b$2;
.super Lcom/mimikko/common/network/c;
.source "LoginPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/login/b;->aAL()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/user/beans/models/UserEntity;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dqs:Lcom/mimikko/user/function/login/b;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/login/b;Landroid/content/Context;)V
    .locals 0

    .line 267
    iput-object p1, p0, Lcom/mimikko/user/function/login/b$2;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 2

    .line 275
    iget-object v0, p0, Lcom/mimikko/user/function/login/b$2;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {v0}, Lcom/mimikko/user/function/login/b;->e(Lcom/mimikko/user/function/login/b;)Lcom/mimikko/user/beans/OAuthPayload;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/user/beans/OAuthPayload;->getAuthType()Lcom/mimikko/user/enums/AuthType;

    move-result-object v0

    .line 276
    invoke-virtual {v0}, Lcom/mimikko/user/enums/AuthType;->getTypeName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/enums/AuthType;->QQ:Lcom/mimikko/user/enums/AuthType;

    invoke-virtual {v1}, Lcom/mimikko/user/enums/AuthType;->getTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 277
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/UserEntity;->getQqOpenid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/bma;->lE(Ljava/lang/String;)Z

    .line 278
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$2;->dqs:Lcom/mimikko/user/function/login/b;

    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->QQ:Lcom/mimikko/common/config/enums/LoginType;

    invoke-static {p1, v0}, Lcom/mimikko/user/function/login/b;->a(Lcom/mimikko/user/function/login/b;Lcom/mimikko/common/config/enums/LoginType;)Lcom/mimikko/common/config/enums/LoginType;

    goto :goto_0

    .line 280
    :cond_0
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/UserEntity;->getWxOpenid()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/bma;->lD(Ljava/lang/String;)Z

    .line 281
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$2;->dqs:Lcom/mimikko/user/function/login/b;

    sget-object v0, Lcom/mimikko/common/config/enums/LoginType;->WEIXIN:Lcom/mimikko/common/config/enums/LoginType;

    invoke-static {p1, v0}, Lcom/mimikko/user/function/login/b;->a(Lcom/mimikko/user/function/login/b;Lcom/mimikko/common/config/enums/LoginType;)Lcom/mimikko/common/config/enums/LoginType;

    :goto_0
    return-void
.end method

.method public cE(Z)V
    .locals 0

    if-nez p1, :cond_0

    .line 289
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$2;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p1}, Lcom/mimikko/user/function/login/b;->i(Lcom/mimikko/user/function/login/b;)V

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 270
    iget-object v0, p0, Lcom/mimikko/user/function/login/b$2;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {v0}, Lcom/mimikko/user/function/login/b;->l(Lcom/mimikko/user/function/login/b;)Lio/reactivex/disposables/CompositeDisposable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mimikko/user/function/login/b$2;->XI()Lio/reactivex/disposables/Disposable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 267
    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/login/b$2;->a(Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method
