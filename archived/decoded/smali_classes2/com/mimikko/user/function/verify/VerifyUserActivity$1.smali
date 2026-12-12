.class Lcom/mimikko/user/function/verify/VerifyUserActivity$1;
.super Lcom/mimikko/common/network/c;
.source "VerifyUserActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/verify/VerifyUserActivity;->an(Ljava/lang/String;Ljava/lang/String;)V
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
.field final synthetic duU:Lcom/mimikko/user/function/verify/VerifyUserActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/verify/VerifyUserActivity;Landroid/content/Context;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/mimikko/user/function/verify/VerifyUserActivity$1;->duU:Lcom/mimikko/user/function/verify/VerifyUserActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 1

    .line 113
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/UserEntity;->getToken()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/bma;->lA(Ljava/lang/String;)Z

    .line 114
    iget-object p1, p0, Lcom/mimikko/user/function/verify/VerifyUserActivity$1;->duU:Lcom/mimikko/user/function/verify/VerifyUserActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/verify/VerifyUserActivity;->b(Lcom/mimikko/user/function/verify/VerifyUserActivity;)V

    return-void
.end method

.method public cE(Z)V
    .locals 0

    .line 119
    iget-object p1, p0, Lcom/mimikko/user/function/verify/VerifyUserActivity$1;->duU:Lcom/mimikko/user/function/verify/VerifyUserActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/verify/VerifyUserActivity;->c(Lcom/mimikko/user/function/verify/VerifyUserActivity;)V

    return-void
.end method

.method public onStart()V
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/mimikko/user/function/verify/VerifyUserActivity$1;->duU:Lcom/mimikko/user/function/verify/VerifyUserActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/verify/VerifyUserActivity;->a(Lcom/mimikko/user/function/verify/VerifyUserActivity;)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 104
    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/verify/VerifyUserActivity$1;->a(Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method
