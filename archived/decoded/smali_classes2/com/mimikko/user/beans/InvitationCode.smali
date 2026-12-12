.class public Lcom/mimikko/user/beans/InvitationCode;
.super Ljava/lang/Object;
.source "InvitationCode.java"


# instance fields
.field private creationTime:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "CreationTime"
    .end annotation
.end field

.field private expireTime:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ExpireTime"
    .end annotation
.end field

.field private invitationCodeDescription:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "InvitationCodeDescription"
    .end annotation
.end field

.field private invitationCodeId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "InvitationCodeId"
    .end annotation
.end field

.field private invitationCodeName:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "InvitationCodeName"
    .end annotation
.end field

.field private invitationCodeType:Ljava/lang/Object;
    .annotation runtime Ldef/zt;
        value = "InvitationCodeType"
    .end annotation
.end field

.field private invitationCodeTypeId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "InvitationCodeTypeId"
    .end annotation
.end field

.field private isUsed:Z
    .annotation runtime Ldef/zt;
        value = "IsUsed"
    .end annotation
.end field

.field private lastModifyTime:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "LastModifyTime"
    .end annotation
.end field

.field private othersUserId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "OthersUserId"
    .end annotation
.end field

.field private status:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Status"
    .end annotation
.end field

.field private userId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "UserId"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCreationTime()Ljava/lang/String;
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/mimikko/user/beans/InvitationCode;->creationTime:Ljava/lang/String;

    return-object v0
.end method

.method public getExpireTime()Ljava/lang/String;
    .locals 1

    .line 128
    iget-object v0, p0, Lcom/mimikko/user/beans/InvitationCode;->expireTime:Ljava/lang/String;

    return-object v0
.end method

.method public getInvitationCodeDescription()Ljava/lang/String;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/mimikko/user/beans/InvitationCode;->invitationCodeDescription:Ljava/lang/String;

    return-object v0
.end method

.method public getInvitationCodeId()Ljava/lang/String;
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/mimikko/user/beans/InvitationCode;->invitationCodeId:Ljava/lang/String;

    return-object v0
.end method

.method public getInvitationCodeName()Ljava/lang/String;
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/mimikko/user/beans/InvitationCode;->invitationCodeName:Ljava/lang/String;

    return-object v0
.end method

.method public getInvitationCodeType()Ljava/lang/Object;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/mimikko/user/beans/InvitationCode;->invitationCodeType:Ljava/lang/Object;

    return-object v0
.end method

.method public getInvitationCodeTypeId()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/mimikko/user/beans/InvitationCode;->invitationCodeTypeId:Ljava/lang/String;

    return-object v0
.end method

.method public getLastModifyTime()Ljava/lang/String;
    .locals 1

    .line 136
    iget-object v0, p0, Lcom/mimikko/user/beans/InvitationCode;->lastModifyTime:Ljava/lang/String;

    return-object v0
.end method

.method public getOthersUserId()Ljava/lang/String;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/mimikko/user/beans/InvitationCode;->othersUserId:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()Ljava/lang/String;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/mimikko/user/beans/InvitationCode;->status:Ljava/lang/String;

    return-object v0
.end method

.method public getUserId()Ljava/lang/String;
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/mimikko/user/beans/InvitationCode;->userId:Ljava/lang/String;

    return-object v0
.end method

.method public isIsUsed()Z
    .locals 1

    .line 112
    iget-boolean v0, p0, Lcom/mimikko/user/beans/InvitationCode;->isUsed:Z

    return v0
.end method

.method public setCreationTime(Ljava/lang/String;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/mimikko/user/beans/InvitationCode;->creationTime:Ljava/lang/String;

    return-void
.end method

.method public setExpireTime(Ljava/lang/String;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/mimikko/user/beans/InvitationCode;->expireTime:Ljava/lang/String;

    return-void
.end method

.method public setInvitationCodeDescription(Ljava/lang/String;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/mimikko/user/beans/InvitationCode;->invitationCodeDescription:Ljava/lang/String;

    return-void
.end method

.method public setInvitationCodeId(Ljava/lang/String;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/mimikko/user/beans/InvitationCode;->invitationCodeId:Ljava/lang/String;

    return-void
.end method

.method public setInvitationCodeName(Ljava/lang/String;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/mimikko/user/beans/InvitationCode;->invitationCodeName:Ljava/lang/String;

    return-void
.end method

.method public setInvitationCodeType(Ljava/lang/Object;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/mimikko/user/beans/InvitationCode;->invitationCodeType:Ljava/lang/Object;

    return-void
.end method

.method public setInvitationCodeTypeId(Ljava/lang/String;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/mimikko/user/beans/InvitationCode;->invitationCodeTypeId:Ljava/lang/String;

    return-void
.end method

.method public setIsUsed(Z)V
    .locals 0

    .line 108
    iput-boolean p1, p0, Lcom/mimikko/user/beans/InvitationCode;->isUsed:Z

    return-void
.end method

.method public setLastModifyTime(Ljava/lang/String;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lcom/mimikko/user/beans/InvitationCode;->lastModifyTime:Ljava/lang/String;

    return-void
.end method

.method public setOthersUserId(Ljava/lang/String;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/mimikko/user/beans/InvitationCode;->othersUserId:Ljava/lang/String;

    return-void
.end method

.method public setStatus(Ljava/lang/String;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/mimikko/user/beans/InvitationCode;->status:Ljava/lang/String;

    return-void
.end method

.method public setUserId(Ljava/lang/String;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/mimikko/user/beans/InvitationCode;->userId:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 141
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "InvitationCode{status = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/user/beans/InvitationCode;->status:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",invitationCodeType = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/InvitationCode;->invitationCodeType:Ljava/lang/Object;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",othersUserId = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/InvitationCode;->othersUserId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",invitationCodeTypeId = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/InvitationCode;->invitationCodeTypeId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",invitationCodeDescription = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/InvitationCode;->invitationCodeDescription:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",invitationCodeId = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/InvitationCode;->invitationCodeId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",userId = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/InvitationCode;->userId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",creationTime = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/InvitationCode;->creationTime:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",isUsed = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/user/beans/InvitationCode;->isUsed:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",invitationCodeName = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/InvitationCode;->invitationCodeName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",expireTime = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/InvitationCode;->expireTime:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ",lastModifyTime = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/beans/InvitationCode;->lastModifyTime:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
