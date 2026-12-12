.class public Lcom/mimikko/servant/beans/VoicePackageInfo;
.super Ljava/lang/Object;
.source "VoicePackageInfo.java"


# static fields
.field public static final STATUS_CHECKING:I = 0x1

.field public static final STATUS_CHECK_FAILED:I = 0x9

.field public static final STATUS_DOWNLOADING:I = 0x7

.field public static final STATUS_DOWNLOAD_FAILED:I = 0x5

.field public static final STATUS_NEED_CHECK:I = 0x0

.field public static final STATUS_NEED_DOWNLOAD:I = 0x3

.field public static final STATUS_NEED_UPDATE:I = 0x4

.field public static final STATUS_NONE:I = -0x1

.field public static final STATUS_UNZIPPING:I = 0x8

.field public static final STATUS_UNZIP_FAILED:I = 0x6

.field public static final STATUS_VALIDATE:I = 0x2


# instance fields
.field private language:Lcom/mimikko/common/config/enums/Language;

.field private level:I

.field private levelDisplayName:Ljava/lang/String;

.field private nickName:Ljava/lang/String;

.field private nickNameId:Ljava/lang/String;

.field private pid:Ljava/lang/String;

.field private servantId:Ljava/lang/String;

.field private status:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->servantId:Ljava/lang/String;

    .line 42
    iput p2, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->level:I

    .line 43
    iput-object p3, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->language:Lcom/mimikko/common/config/enums/Language;

    const/4 p1, 0x0

    .line 44
    iput p1, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->status:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/mimikko/common/config/enums/Language;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->nickNameId:Ljava/lang/String;

    .line 49
    iput-object p2, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->servantId:Ljava/lang/String;

    .line 50
    iput-object p3, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->nickName:Ljava/lang/String;

    .line 51
    iput-object p4, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->language:Lcom/mimikko/common/config/enums/Language;

    const/4 p1, 0x0

    .line 52
    iput p1, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->status:I

    return-void
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->pid:Ljava/lang/String;

    return-object v0
.end method

.method public getLanguage()Lcom/mimikko/common/config/enums/Language;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->language:Lcom/mimikko/common/config/enums/Language;

    return-object v0
.end method

.method public getLevel()I
    .locals 1

    .line 82
    iget v0, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->level:I

    return v0
.end method

.method public getLevelDisplayName()Ljava/lang/String;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->levelDisplayName:Ljava/lang/String;

    return-object v0
.end method

.method public getNickName()Ljava/lang/String;
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->nickName:Ljava/lang/String;

    return-object v0
.end method

.method public getNickNameId()Ljava/lang/String;
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->nickNameId:Ljava/lang/String;

    return-object v0
.end method

.method public getServantId()Ljava/lang/String;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->servantId:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()I
    .locals 1

    .line 114
    iget v0, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->status:I

    return v0
.end method

.method public isProcessing()Z
    .locals 3

    .line 134
    iget v0, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->status:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->status:I

    const/4 v2, 0x7

    if-eq v0, v2, :cond_1

    iget v0, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->status:I

    const/16 v2, 0x8

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method public needDownload()Z
    .locals 2

    .line 126
    iget v0, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->status:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->status:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->status:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->status:I

    const/16 v1, 0x9

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->status:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->pid:Ljava/lang/String;

    return-void
.end method

.method public setLanguage(Lcom/mimikko/common/config/enums/Language;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->language:Lcom/mimikko/common/config/enums/Language;

    return-void
.end method

.method public setLevel(I)V
    .locals 0

    .line 86
    iput p1, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->level:I

    return-void
.end method

.method public setLevelDisplayName(Ljava/lang/String;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->levelDisplayName:Ljava/lang/String;

    return-void
.end method

.method public setNickName(Ljava/lang/String;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->nickName:Ljava/lang/String;

    return-void
.end method

.method public setNickNameId(Ljava/lang/String;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->nickNameId:Ljava/lang/String;

    return-void
.end method

.method public setServantId(Ljava/lang/String;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->servantId:Ljava/lang/String;

    return-void
.end method

.method public setStatus(I)Z
    .locals 1

    .line 118
    iget v0, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->status:I

    if-eq v0, p1, :cond_0

    .line 119
    iput p1, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->status:I

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 141
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "VoicePackageInfo{pid=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->pid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", servantId=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->servantId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", level="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->level:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", levelDisplayName=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->levelDisplayName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", language="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->language:Lcom/mimikko/common/config/enums/Language;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", nickNameId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->nickNameId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", nickName=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->nickName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/servant/beans/VoicePackageInfo;->status:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
