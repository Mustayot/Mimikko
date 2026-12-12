.class Lcom/mimikko/user/function/main/a$4;
.super Lcom/mimikko/common/network/c;
.source "MinePageFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/main/a;->onActivityResult(IILandroid/content/Intent;)V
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
.field final synthetic dqR:Lcom/mimikko/user/function/main/a;

.field final synthetic dqS:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/main/a;Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 438
    iput-object p1, p0, Lcom/mimikko/user/function/main/a$4;->dqR:Lcom/mimikko/user/function/main/a;

    iput-object p3, p0, Lcom/mimikko/user/function/main/a$4;->dqS:Ljava/lang/String;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/user/beans/UserInformation;",
            ">;)V"
        }
    .end annotation

    .line 442
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/UserInformation;

    const-string v0, "MinePageFragment"

    .line 443
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onActivityResult onSuccess: information="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 444
    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getAvatarUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 445
    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getAvatarUrl()Ljava/lang/String;

    move-result-object p1

    .line 446
    iget-object v0, p0, Lcom/mimikko/user/function/main/a$4;->dqR:Lcom/mimikko/user/function/main/a;

    invoke-static {v0, p1}, Lcom/mimikko/user/function/main/a;->a(Lcom/mimikko/user/function/main/a;Ljava/lang/String;)V

    .line 447
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bma;->lB(Ljava/lang/String;)Z

    .line 448
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    const v1, 0x30003

    invoke-virtual {v0, v1, p1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public cE(Z)V
    .locals 3

    .line 454
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    # PATCH: 服务器已死, 上传失败时直接用本地选图路径作为头像
    if-nez p1, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/main/a$4;->dqS:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    # test.isEmpty false -> 直接保存本地头像
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/bma;->lB(Ljava/lang/String;)Z

    # 刷新头像 UI (kQ 桥接)
    iget-object v1, p0, Lcom/mimikko/user/function/main/a$4;->dqR:Lcom/mimikko/user/function/main/a;

    invoke-static {v1, v0}, Lcom/mimikko/user/function/main/a;->a(Lcom/mimikko/user/function/main/a;Ljava/lang/String;)V

    # 广播头像变化
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v1

    const v0, 0x30003

    iget-object v2, p0, Lcom/mimikko/user/function/main/a$4;->dqS:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 438
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/main/a$4;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
