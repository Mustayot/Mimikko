.class Lcom/mimikko/user/function/main/UserCenterActivity$2;
.super Lcom/mimikko/common/network/c;
.source "UserCenterActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/main/UserCenterActivity;->fy(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/c<",
        "Lcom/mimikko/user/beans/UserInformation;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dre:Lcom/mimikko/user/function/main/UserCenterActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/main/UserCenterActivity;)V
    .locals 0

    .line 310
    iput-object p1, p0, Lcom/mimikko/user/function/main/UserCenterActivity$2;->dre:Lcom/mimikko/user/function/main/UserCenterActivity;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/user/beans/UserInformation;",
            ">;)V"
        }
    .end annotation

    const-string v0, "UserCenterActivity"

    const-string v1, "onSuccess: requestExtraUserInfo"

    .line 313
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "getUserOwnInformation"

    .line 314
    invoke-static {v0}, Ldef/bhr;->end(Ljava/lang/String;)V

    .line 315
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity$2;->dre:Lcom/mimikko/user/function/main/UserCenterActivity;

    invoke-virtual {v0}, Lcom/mimikko/user/function/main/UserCenterActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 318
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/UserInformation;

    if-eqz p1, :cond_1

    .line 319
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bma;->aCX()Lcom/mimikko/user/beans/UserInformation;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bhe;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 320
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bma;->f(Lcom/mimikko/user/beans/UserInformation;)V

    .line 322
    :cond_1
    iget-object p1, p0, Lcom/mimikko/user/function/main/UserCenterActivity$2;->dre:Lcom/mimikko/user/function/main/UserCenterActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/main/UserCenterActivity;->c(Lcom/mimikko/user/function/main/UserCenterActivity;)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 310
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/main/UserCenterActivity$2;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
