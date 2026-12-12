.class Lcom/mimikko/user/function/main/a$5;
.super Lcom/mimikko/common/network/c;
.source "MinePageFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/main/a;->ahz()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/c<",
        "Lcom/mimikko/user/beans/UserVipSampleInfo;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dqR:Lcom/mimikko/user/function/main/a;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/main/a;)V
    .locals 0

    .line 471
    iput-object p1, p0, Lcom/mimikko/user/function/main/a$5;->dqR:Lcom/mimikko/user/function/main/a;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/user/beans/UserVipSampleInfo;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_4

    .line 474
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    const-string v0, "MinePageFragment"

    .line 477
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fetchData getUserVipSampleInfo onSuccess: info="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 478
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/beans/UserVipSampleInfo;

    iget-object v0, v0, Lcom/mimikko/user/beans/UserVipSampleInfo;->expireTime:Ljava/lang/String;

    invoke-static {v0}, Ldef/bgs;->if(Ljava/lang/String;)J

    move-result-wide v0

    .line 479
    iget-object v2, p0, Lcom/mimikko/user/function/main/a$5;->dqR:Lcom/mimikko/user/function/main/a;

    iget-object v3, p0, Lcom/mimikko/user/function/main/a$5;->dqR:Lcom/mimikko/user/function/main/a;

    iget-object v3, v3, Lcom/mimikko/user/function/main/a;->dqQ:Lcom/mimikko/user/function/main/b$a;

    invoke-interface {v3}, Lcom/mimikko/user/function/main/b$a;->aBg()Lcom/mimikko/user/beans/UserVipInfo;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mimikko/user/function/main/a;->a(Lcom/mimikko/user/function/main/a;Lcom/mimikko/user/beans/UserVipInfo;)Lcom/mimikko/user/beans/UserVipInfo;

    .line 480
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/user/beans/UserVipSampleInfo;

    iget v2, v2, Lcom/mimikko/user/beans/UserVipSampleInfo;->vipLevel:I

    iget-object v3, p0, Lcom/mimikko/user/function/main/a$5;->dqR:Lcom/mimikko/user/function/main/a;

    invoke-static {v3}, Lcom/mimikko/user/function/main/a;->e(Lcom/mimikko/user/function/main/a;)Lcom/mimikko/user/beans/UserVipInfo;

    move-result-object v3

    iget v3, v3, Lcom/mimikko/user/beans/UserVipInfo;->level:I

    if-ne v2, v3, :cond_1

    iget-object v2, p0, Lcom/mimikko/user/function/main/a$5;->dqR:Lcom/mimikko/user/function/main/a;

    .line 481
    invoke-static {v2}, Lcom/mimikko/user/function/main/a;->e(Lcom/mimikko/user/function/main/a;)Lcom/mimikko/user/beans/UserVipInfo;

    move-result-object v2

    iget-wide v2, v2, Lcom/mimikko/user/beans/UserVipInfo;->expireTime:J

    cmp-long v4, v2, v0

    if-eqz v4, :cond_2

    :cond_1
    const-string v2, "MinePageFragment"

    .line 482
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "fetchData getUserVipSampleInfo onSuccess: mUserVipInfo="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/mimikko/user/function/main/a$5;->dqR:Lcom/mimikko/user/function/main/a;

    invoke-static {v4}, Lcom/mimikko/user/function/main/a;->e(Lcom/mimikko/user/function/main/a;)Lcom/mimikko/user/beans/UserVipInfo;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 483
    iget-object v2, p0, Lcom/mimikko/user/function/main/a$5;->dqR:Lcom/mimikko/user/function/main/a;

    invoke-static {v2}, Lcom/mimikko/user/function/main/a;->e(Lcom/mimikko/user/function/main/a;)Lcom/mimikko/user/beans/UserVipInfo;

    move-result-object v2

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/user/beans/UserVipSampleInfo;

    iget v3, v3, Lcom/mimikko/user/beans/UserVipSampleInfo;->vipLevel:I

    iput v3, v2, Lcom/mimikko/user/beans/UserVipInfo;->level:I

    .line 484
    iget-object v2, p0, Lcom/mimikko/user/function/main/a$5;->dqR:Lcom/mimikko/user/function/main/a;

    invoke-static {v2}, Lcom/mimikko/user/function/main/a;->e(Lcom/mimikko/user/function/main/a;)Lcom/mimikko/user/beans/UserVipInfo;

    move-result-object v2

    iput-wide v0, v2, Lcom/mimikko/user/beans/UserVipInfo;->expireTime:J

    .line 485
    iget-object v0, p0, Lcom/mimikko/user/function/main/a$5;->dqR:Lcom/mimikko/user/function/main/a;

    invoke-virtual {v0}, Lcom/mimikko/user/function/main/a;->aAY()V

    .line 487
    :cond_2
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/UserVipSampleInfo;

    iget p1, p1, Lcom/mimikko/user/beans/UserVipSampleInfo;->vipLevel:I

    if-lez p1, :cond_3

    const/4 p1, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Lcom/mimikko/common/b;->cA(Z)V

    .line 488
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/mimikko/common/b;->bW(J)V

    return-void

    :cond_4
    :goto_1
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 471
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/main/a$5;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
