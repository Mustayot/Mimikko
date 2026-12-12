.class Lcom/mimikko/user/function/task/b$1;
.super Lcom/mimikko/common/network/c;
.source "TaskCenterFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/task/b;->aCf()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/user/function/task/UserInfoModel;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dtF:Lcom/mimikko/user/function/task/b;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/task/b;Landroid/content/Context;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/mimikko/user/function/task/b$1;->dtF:Lcom/mimikko/user/function/task/b;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public b(Lcom/mimikko/user/function/task/UserInfoModel;)V
    .locals 3

    const-string v0, "TaskCenterFragment"

    .line 139
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestTaskUserInfo onSuccess = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/user/function/task/UserInfoModel;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    iget-object v0, p0, Lcom/mimikko/user/function/task/b$1;->dtF:Lcom/mimikko/user/function/task/b;

    iput-object p1, v0, Lcom/mimikko/user/function/task/b;->dtE:Lcom/mimikko/user/function/task/UserInfoModel;

    .line 141
    iget-object v0, p0, Lcom/mimikko/user/function/task/b$1;->dtF:Lcom/mimikko/user/function/task/b;

    invoke-static {v0, p1}, Lcom/mimikko/user/function/task/b;->a(Lcom/mimikko/user/function/task/b;Lcom/mimikko/user/function/task/UserInfoModel;)V

    return-void
.end method

.method public cE(Z)V
    .locals 3

    const-string v0, "TaskCenterFragment"

    .line 146
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestTaskUserInfo onEnd = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 136
    check-cast p1, Lcom/mimikko/user/function/task/UserInfoModel;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/task/b$1;->b(Lcom/mimikko/user/function/task/UserInfoModel;)V

    return-void
.end method
