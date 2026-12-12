.class Lcom/mimikko/user/function/main/a$2;
.super Lcom/mimikko/common/network/c;
.source "MinePageFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/main/a;->kR(Ljava/lang/String;)V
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
.field final synthetic dqR:Lcom/mimikko/user/function/main/a;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/main/a;)V
    .locals 0

    .line 302
    iput-object p1, p0, Lcom/mimikko/user/function/main/a$2;->dqR:Lcom/mimikko/user/function/main/a;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 2

    .line 305
    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/UserEntity;->getId()Ljava/lang/String;

    move-result-object v0

    .line 306
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/bma;->lC(Ljava/lang/String;)Z

    .line 307
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v1

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/UserEntity;->isModifyUserName()Z

    move-result p1

    invoke-virtual {v1, p1}, Ldef/bma;->fD(Z)Z

    .line 308
    iget-object p1, p0, Lcom/mimikko/user/function/main/a$2;->dqR:Lcom/mimikko/user/function/main/a;

    invoke-static {p1}, Lcom/mimikko/user/function/main/a;->b(Lcom/mimikko/user/function/main/a;)V

    .line 309
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    const v1, 0x30005

    invoke-virtual {p1, v1, v0}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 302
    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/main/a$2;->a(Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method
