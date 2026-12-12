.class public Lcom/mimikko/user/beans/UserVipInfo;
.super Ljava/lang/Object;
.source "UserVipInfo.java"


# instance fields
.field public activeDays:I

.field public expireTime:J

.field public invitationCodeCount:I

.field public isCanUpLevel:Z

.field public level:I

.field public resignNextGetTime:J

.field public resignTimes:I

.field public rollNum:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 64
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 65
    :cond_1
    check-cast p1, Lcom/mimikko/user/beans/UserVipInfo;

    .line 66
    iget v2, p0, Lcom/mimikko/user/beans/UserVipInfo;->level:I

    iget v3, p1, Lcom/mimikko/user/beans/UserVipInfo;->level:I

    if-ne v2, v3, :cond_2

    iget-wide v2, p0, Lcom/mimikko/user/beans/UserVipInfo;->expireTime:J

    iget-wide v4, p1, Lcom/mimikko/user/beans/UserVipInfo;->expireTime:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/UserVipInfo;->activeDays:I

    iget v3, p1, Lcom/mimikko/user/beans/UserVipInfo;->activeDays:I

    if-ne v2, v3, :cond_2

    iget-boolean v2, p0, Lcom/mimikko/user/beans/UserVipInfo;->isCanUpLevel:Z

    iget-boolean v3, p1, Lcom/mimikko/user/beans/UserVipInfo;->isCanUpLevel:Z

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/UserVipInfo;->resignTimes:I

    iget v3, p1, Lcom/mimikko/user/beans/UserVipInfo;->resignTimes:I

    if-ne v2, v3, :cond_2

    iget-wide v2, p0, Lcom/mimikko/user/beans/UserVipInfo;->resignNextGetTime:J

    iget-wide v4, p1, Lcom/mimikko/user/beans/UserVipInfo;->resignNextGetTime:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/UserVipInfo;->invitationCodeCount:I

    iget v3, p1, Lcom/mimikko/user/beans/UserVipInfo;->invitationCodeCount:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/user/beans/UserVipInfo;->rollNum:I

    iget p1, p1, Lcom/mimikko/user/beans/UserVipInfo;->rollNum:I

    if-ne v2, p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method public hashCode()I
    .locals 3

    const/16 v0, 0x8

    .line 78
    new-array v0, v0, [Ljava/lang/Object;

    iget v1, p0, Lcom/mimikko/user/beans/UserVipInfo;->level:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-wide v1, p0, Lcom/mimikko/user/beans/UserVipInfo;->expireTime:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/UserVipInfo;->activeDays:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/mimikko/user/beans/UserVipInfo;->isCanUpLevel:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/UserVipInfo;->resignTimes:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    iget-wide v1, p0, Lcom/mimikko/user/beans/UserVipInfo;->resignNextGetTime:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/UserVipInfo;->invitationCodeCount:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/user/beans/UserVipInfo;->rollNum:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public isEmpty()Z
    .locals 5

    .line 56
    iget v0, p0, Lcom/mimikko/user/beans/UserVipInfo;->level:I

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/mimikko/user/beans/UserVipInfo;->expireTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    iget v0, p0, Lcom/mimikko/user/beans/UserVipInfo;->activeDays:I

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/mimikko/user/beans/UserVipInfo;->isCanUpLevel:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/mimikko/user/beans/UserVipInfo;->resignTimes:I

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/mimikko/user/beans/UserVipInfo;->resignNextGetTime:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    iget v0, p0, Lcom/mimikko/user/beans/UserVipInfo;->invitationCodeCount:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/mimikko/user/beans/UserVipInfo;->rollNum:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UserVipInfo{level="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/UserVipInfo;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", expireTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/mimikko/user/beans/UserVipInfo;->expireTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", activeDays="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/UserVipInfo;->activeDays:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", isCanUpLevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/mimikko/user/beans/UserVipInfo;->isCanUpLevel:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", resignTimes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/UserVipInfo;->resignTimes:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", resignNextGetTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/mimikko/user/beans/UserVipInfo;->resignNextGetTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", invitationCodeCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/UserVipInfo;->invitationCodeCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", rollNum="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/beans/UserVipInfo;->rollNum:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
