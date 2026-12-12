.class Lcom/mimikko/user/function/login/b$4;
.super Ljava/lang/Object;
.source "LoginPresenter.java"

# interfaces
.implements Lcom/umeng/socialize/UMAuthListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/login/b;->aAN()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dqs:Lcom/mimikko/user/function/login/b;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/login/b;)V
    .locals 0

    .line 335
    iput-object p1, p0, Lcom/mimikko/user/function/login/b$4;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Lcom/umeng/socialize/bean/SHARE_MEDIA;I)V
    .locals 0

    .line 372
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$4;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p1}, Lcom/mimikko/user/function/login/b;->i(Lcom/mimikko/user/function/login/b;)V

    return-void
.end method

.method public onComplete(Lcom/umeng/socialize/bean/SHARE_MEDIA;ILjava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/umeng/socialize/bean/SHARE_MEDIA;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string p2, "access_token"

    .line 345
    invoke-interface {p3, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    const-string v0, "openid"

    .line 346
    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    const-string v0, "LoginPresenter"

    .line 347
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " initUMAuthListener onComplete accessToken = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " openid = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 348
    invoke-static {p1}, Ldef/blv;->e(Lcom/umeng/socialize/bean/SHARE_MEDIA;)Lcom/mimikko/user/enums/AuthType;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 351
    iget-object v0, p0, Lcom/mimikko/user/function/login/b$4;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-virtual {p1}, Lcom/mimikko/user/enums/AuthType;->getTypeName()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/mimikko/user/enums/AuthType;->QQ:Lcom/mimikko/user/enums/AuthType;

    invoke-virtual {v2}, Lcom/mimikko/user/enums/AuthType;->getTypeName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/mimikko/common/config/enums/LoginType;->QQ:Lcom/mimikko/common/config/enums/LoginType;

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/mimikko/common/config/enums/LoginType;->WEIXIN:Lcom/mimikko/common/config/enums/LoginType;

    :goto_0
    invoke-static {v0, v1}, Lcom/mimikko/user/function/login/b;->a(Lcom/mimikko/user/function/login/b;Lcom/mimikko/common/config/enums/LoginType;)Lcom/mimikko/common/config/enums/LoginType;

    .line 354
    new-instance v0, Lcom/mimikko/user/beans/OAuthPayload;

    invoke-direct {v0, p1, p3, p2}, Lcom/mimikko/user/beans/OAuthPayload;-><init>(Lcom/mimikko/user/enums/AuthType;Ljava/lang/String;Ljava/lang/String;)V

    .line 355
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$4;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p1}, Lcom/mimikko/user/function/login/b;->q(Lcom/mimikko/user/function/login/b;)Lcom/mimikko/user/function/login/b$a;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/login/b$a;->c(Lcom/mimikko/user/beans/OAuthPayload;)V

    .line 356
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$4;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p1}, Lcom/mimikko/user/function/login/b;->f(Lcom/mimikko/user/function/login/b;)Ldef/blo;

    move-result-object p1

    invoke-static {v0}, Lcom/mimikko/common/network/a;->a(Lcom/mimikko/common/network/d;)Lcom/mimikko/common/network/a$b;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mimikko/common/network/a$b;->XH()Lokhttp3/ac;

    move-result-object p2

    invoke-interface {p1, p2}, Ldef/blo;->e(Lokhttp3/ac;)Lio/reactivex/Observable;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/user/function/login/b$4;->dqs:Lcom/mimikko/user/function/login/b;

    .line 357
    invoke-static {p2}, Lcom/mimikko/user/function/login/b;->q(Lcom/mimikko/user/function/login/b;)Lcom/mimikko/user/function/login/b$a;

    move-result-object p2

    iget-object p3, p0, Lcom/mimikko/user/function/login/b$4;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p3}, Lcom/mimikko/user/function/login/b;->r(Lcom/mimikko/user/function/login/b;)Ldef/bij;

    move-result-object p3

    check-cast p3, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {p3}, Lcom/mimikko/user/function/login/a$a;->agL()Ldef/bnu;

    move-result-object p3

    .line 356
    invoke-static {p1, p2, p3}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    :cond_1
    return-void
.end method

.method public onError(Lcom/umeng/socialize/bean/SHARE_MEDIA;ILjava/lang/Throwable;)V
    .locals 2

    const-string p1, "LoginPresenter"

    .line 363
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "i="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", throwable="

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 364
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$4;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p1}, Lcom/mimikko/user/function/login/b;->s(Lcom/mimikko/user/function/login/b;)Ldef/bij;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 365
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$4;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p1}, Lcom/mimikko/user/function/login/b;->u(Lcom/mimikko/user/function/login/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/login/a$a;

    iget-object p2, p0, Lcom/mimikko/user/function/login/b$4;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p2}, Lcom/mimikko/user/function/login/b;->t(Lcom/mimikko/user/function/login/b;)Ldef/bij;

    move-result-object p2

    check-cast p2, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {p2}, Lcom/mimikko/user/function/login/a$a;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lcom/mimikko/user/b$q;->oauth_failed:I

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/user/function/login/a$a;->fB(Ljava/lang/String;)V

    .line 366
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$4;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p1}, Lcom/mimikko/user/function/login/b;->v(Lcom/mimikko/user/function/login/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/login/a$a;

    invoke-interface {p1}, Lcom/mimikko/user/function/login/a$a;->aAH()V

    :cond_0
    return-void
.end method

.method public onStart(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V
    .locals 1

    .line 338
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$4;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p1}, Lcom/mimikko/user/function/login/b;->o(Lcom/mimikko/user/function/login/b;)Ldef/bij;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 339
    iget-object p1, p0, Lcom/mimikko/user/function/login/b$4;->dqs:Lcom/mimikko/user/function/login/b;

    invoke-static {p1}, Lcom/mimikko/user/function/login/b;->p(Lcom/mimikko/user/function/login/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/login/a$a;

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Lcom/mimikko/user/function/login/a$a;->fv(Z)V

    :cond_0
    return-void
.end method
