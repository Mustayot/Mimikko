.class Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$5;
.super Lcom/mimikko/common/network/c;
.source "SignPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acP()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/c<",
        "Lcom/mimikko/common/bean/ShareInfo;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)V
    .locals 0

    .line 244
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$5;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/common/bean/ShareInfo;",
            ">;)V"
        }
    .end annotation

    const-string v0, "SignPresenter"

    .line 248
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestSignSharedInfo onSuccess "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 250
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$5;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/common/bean/ShareInfo;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;Lcom/mimikko/common/bean/ShareInfo;)Lcom/mimikko/common/bean/ShareInfo;

    .line 251
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$5;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->o(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$5;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->n(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Lcom/mimikko/common/bean/ShareInfo;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->a(Lcom/mimikko/common/bean/ShareInfo;)V

    :cond_0
    return-void
.end method

.method public cE(Z)V
    .locals 3

    .line 257
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    const-string v0, "SignPresenter"

    .line 258
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestSignSharedInfo onEnd "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$5;->bXQ:Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->p(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->acy()V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 244
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$5;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
