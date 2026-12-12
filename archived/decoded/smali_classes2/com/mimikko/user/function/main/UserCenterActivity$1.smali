.class Lcom/mimikko/user/function/main/UserCenterActivity$1;
.super Lcom/mimikko/common/network/c;
.source "UserCenterActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/main/UserCenterActivity;->fx(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/user/beans/UserVipInfoBean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dre:Lcom/mimikko/user/function/main/UserCenterActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/main/UserCenterActivity;)V
    .locals 0

    .line 247
    iput-object p1, p0, Lcom/mimikko/user/function/main/UserCenterActivity$1;->dre:Lcom/mimikko/user/function/main/UserCenterActivity;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/user/beans/UserVipInfoBean;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "requestVipInfo"

    .line 253
    invoke-static {v0}, Ldef/bhr;->end(Ljava/lang/String;)V

    .line 254
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity$1;->dre:Lcom/mimikko/user/function/main/UserCenterActivity;

    invoke-virtual {v0}, Lcom/mimikko/user/function/main/UserCenterActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 257
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity$1;->dre:Lcom/mimikko/user/function/main/UserCenterActivity;

    iget-object v1, p1, Lcom/mimikko/user/beans/UserVipInfoBean;->vipRules:Ljava/util/List;

    invoke-static {v0, v1}, Ldef/bmc;->i(Landroid/content/Context;Ljava/util/List;)Z

    move-result v0

    const-string v1, "UserCenterActivity"

    .line 259
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "requestVipInfo: mayUpdateVipPrivilege="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", data="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    new-instance v0, Lcom/mimikko/user/beans/UserVipInfo;

    invoke-direct {v0}, Lcom/mimikko/user/beans/UserVipInfo;-><init>()V

    .line 261
    iget-boolean v1, p1, Lcom/mimikko/user/beans/UserVipInfoBean;->isValid:Z

    if-eqz v1, :cond_2

    iget v1, p1, Lcom/mimikko/user/beans/UserVipInfoBean;->level:I

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    iput v1, v0, Lcom/mimikko/user/beans/UserVipInfo;->level:I

    .line 262
    iget-object v1, p1, Lcom/mimikko/user/beans/UserVipInfoBean;->expireTime:Ljava/lang/String;

    invoke-static {v1}, Ldef/bgs;->if(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/mimikko/user/beans/UserVipInfo;->expireTime:J

    .line 263
    iget-boolean v1, p1, Lcom/mimikko/user/beans/UserVipInfoBean;->isCanUpLevel:Z

    iput-boolean v1, v0, Lcom/mimikko/user/beans/UserVipInfo;->isCanUpLevel:Z

    .line 264
    iget v1, p1, Lcom/mimikko/user/beans/UserVipInfoBean;->activeDays:I

    iput v1, v0, Lcom/mimikko/user/beans/UserVipInfo;->activeDays:I

    .line 265
    iget v1, p1, Lcom/mimikko/user/beans/UserVipInfoBean;->resignTimes:I

    iput v1, v0, Lcom/mimikko/user/beans/UserVipInfo;->resignTimes:I

    .line 266
    iget-object v1, p1, Lcom/mimikko/user/beans/UserVipInfoBean;->nextGetTime:Ljava/lang/String;

    invoke-static {v1}, Ldef/bgs;->ie(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/mimikko/user/beans/UserVipInfo;->resignNextGetTime:J

    .line 267
    iget v1, p1, Lcom/mimikko/user/beans/UserVipInfoBean;->vipInvitationCodes:I

    iput v1, v0, Lcom/mimikko/user/beans/UserVipInfo;->invitationCodeCount:I

    .line 268
    iget v1, p1, Lcom/mimikko/user/beans/UserVipInfoBean;->rollNum:I

    iput v1, v0, Lcom/mimikko/user/beans/UserVipInfo;->rollNum:I

    .line 269
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v1

    invoke-virtual {v1, v0}, Ldef/bma;->a(Lcom/mimikko/user/beans/UserVipInfo;)Z

    .line 270
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v1

    iget-boolean p1, p1, Lcom/mimikko/user/beans/UserVipInfoBean;->isValid:Z

    invoke-virtual {v1, p1}, Ldef/bma;->fC(Z)Z

    .line 271
    iget-object p1, p0, Lcom/mimikko/user/function/main/UserCenterActivity$1;->dre:Lcom/mimikko/user/function/main/UserCenterActivity;

    iget-object p1, p1, Lcom/mimikko/user/function/main/UserCenterActivity;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/beans/UserVipInfo;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 272
    iget-object p1, p0, Lcom/mimikko/user/function/main/UserCenterActivity$1;->dre:Lcom/mimikko/user/function/main/UserCenterActivity;

    iput-object v0, p1, Lcom/mimikko/user/function/main/UserCenterActivity;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    .line 273
    iget-object p1, p0, Lcom/mimikko/user/function/main/UserCenterActivity$1;->dre:Lcom/mimikko/user/function/main/UserCenterActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/main/UserCenterActivity;->a(Lcom/mimikko/user/function/main/UserCenterActivity;)V

    :cond_3
    return-void
.end method

.method public cE(Z)V
    .locals 0

    .line 279
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    .line 280
    iget-object p1, p0, Lcom/mimikko/user/function/main/UserCenterActivity$1;->dre:Lcom/mimikko/user/function/main/UserCenterActivity;

    invoke-static {p1}, Lcom/mimikko/user/function/main/UserCenterActivity;->b(Lcom/mimikko/user/function/main/UserCenterActivity;)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 247
    check-cast p1, Lcom/mimikko/user/beans/UserVipInfoBean;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/main/UserCenterActivity$1;->a(Lcom/mimikko/user/beans/UserVipInfoBean;)V

    return-void
.end method
