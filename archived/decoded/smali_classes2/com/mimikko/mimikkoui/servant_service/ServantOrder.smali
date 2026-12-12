.class public Lcom/mimikko/mimikkoui/servant_service/ServantOrder;
.super Ljava/lang/Object;
.source "ServantOrder.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/mimikkoui/servant_service/ServantOrder;",
            ">;"
        }
    .end annotation
.end field

.field public static final DEFAULT_FADE_IN:I = 0x7d0

.field public static final DEFAULT_FADE_OUT:I = 0x7d0


# instance fields
.field private actionId:J

.field private actionName:Ljava/lang/String;

.field private durMsec:I

.field private fadeInMsec:I

.field private fadeOutMsec:I

.field private isSoundExist:Z

.field private motionPath:Ljava/lang/String;

.field private needPlaySound:Z

.field private priority:I

.field private servantId:Ljava/lang/String;

.field private soundPath:Ljava/lang/String;

.field private soundStr:Ljava/lang/String;

.field private src:Ljava/lang/String;

.field private streamType:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 89
    new-instance v0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder$1;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder$1;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 23
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->needPlaySound:Z

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 23
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->needPlaySound:Z

    .line 50
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->actionId:J

    .line 51
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->soundPath:Ljava/lang/String;

    .line 52
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->motionPath:Ljava/lang/String;

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->fadeInMsec:I

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->fadeOutMsec:I

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->durMsec:I

    .line 56
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->priority:I

    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->streamType:I

    .line 58
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->needPlaySound:Z

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->actionName:Ljava/lang/String;

    .line 60
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->soundStr:Ljava/lang/String;

    .line 61
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->servantId:Ljava/lang/String;

    .line 62
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->isSoundExist:Z

    .line 63
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->src:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 23
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->needPlaySound:Z

    .line 36
    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->soundPath:Ljava/lang/String;

    .line 37
    iput-object p2, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->motionPath:Ljava/lang/String;

    .line 38
    iput p3, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->fadeInMsec:I

    .line 39
    iput p4, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->fadeOutMsec:I

    .line 40
    iput p5, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->durMsec:I

    .line 41
    iput p6, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->priority:I

    .line 42
    iput p7, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->streamType:I

    .line 43
    iput-object p8, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->actionName:Ljava/lang/String;

    .line 44
    iput-object p9, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->soundStr:Ljava/lang/String;

    .line 45
    iput-object p10, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->servantId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getActionId()J
    .locals 2

    .line 206
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->actionId:J

    return-wide v0
.end method

.method public getActionName()Ljava/lang/String;
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->actionName:Ljava/lang/String;

    return-object v0
.end method

.method public getDurMsec()I
    .locals 1

    .line 134
    iget v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->durMsec:I

    return v0
.end method

.method public getFadeInMsec()I
    .locals 1

    .line 118
    iget v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->fadeInMsec:I

    if-nez v0, :cond_0

    const/16 v0, 0x7d0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->fadeInMsec:I

    :goto_0
    return v0
.end method

.method public getFadeOutMsec()I
    .locals 1

    .line 126
    iget v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->fadeOutMsec:I

    if-nez v0, :cond_0

    const/16 v0, 0x7d0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->fadeOutMsec:I

    :goto_0
    return v0
.end method

.method public getMotionPath()Ljava/lang/String;
    .locals 1

    .line 110
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->motionPath:Ljava/lang/String;

    return-object v0
.end method

.method public getPriority()I
    .locals 1

    .line 142
    iget v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->priority:I

    return v0
.end method

.method public getServantId()Ljava/lang/String;
    .locals 1

    .line 182
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->servantId:Ljava/lang/String;

    return-object v0
.end method

.method public getSoundPath()Ljava/lang/String;
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->soundPath:Ljava/lang/String;

    return-object v0
.end method

.method public getSoundStr()Ljava/lang/String;
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->soundStr:Ljava/lang/String;

    return-object v0
.end method

.method public getSrc()Ljava/lang/String;
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->src:Ljava/lang/String;

    return-object v0
.end method

.method public getStreamType()I
    .locals 1

    .line 150
    iget v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->streamType:I

    return v0
.end method

.method public isNeedPlaySound()Z
    .locals 1

    .line 158
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->needPlaySound:Z

    return v0
.end method

.method public isSoundExist()Z
    .locals 1

    .line 190
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->isSoundExist:Z

    return v0
.end method

.method public setActionId(J)V
    .locals 0

    .line 210
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->actionId:J

    return-void
.end method

.method public setActionName(Ljava/lang/String;)V
    .locals 0

    .line 170
    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->actionName:Ljava/lang/String;

    return-void
.end method

.method public setDurMsec(I)V
    .locals 0

    .line 138
    iput p1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->durMsec:I

    return-void
.end method

.method public setFadeInMsec(I)V
    .locals 0

    .line 122
    iput p1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->fadeInMsec:I

    return-void
.end method

.method public setFadeOutMsec(I)V
    .locals 0

    .line 130
    iput p1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->fadeOutMsec:I

    return-void
.end method

.method public setMotionPath(Ljava/lang/String;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->motionPath:Ljava/lang/String;

    return-void
.end method

.method public setNeedPlaySound(Z)V
    .locals 0

    .line 162
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->needPlaySound:Z

    return-void
.end method

.method public setPriority(I)V
    .locals 0

    .line 146
    iput p1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->priority:I

    return-void
.end method

.method public setServantId(Ljava/lang/String;)V
    .locals 0

    .line 186
    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->servantId:Ljava/lang/String;

    return-void
.end method

.method public setSoundExist(Z)V
    .locals 0

    .line 194
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->isSoundExist:Z

    return-void
.end method

.method public setSoundPath(Ljava/lang/String;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->soundPath:Ljava/lang/String;

    return-void
.end method

.method public setSoundStr(Ljava/lang/String;)V
    .locals 0

    .line 178
    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->soundStr:Ljava/lang/String;

    return-void
.end method

.method public setSrc(Ljava/lang/String;)V
    .locals 0

    .line 202
    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->src:Ljava/lang/String;

    return-void
.end method

.method public setStreamType(I)V
    .locals 0

    .line 154
    iput p1, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->streamType:I

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 68
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->actionId:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 69
    iget-object p2, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->soundPath:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 70
    iget-object p2, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->motionPath:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 71
    iget p2, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->fadeInMsec:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 72
    iget p2, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->fadeOutMsec:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 73
    iget p2, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->durMsec:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 74
    iget p2, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->priority:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 75
    iget p2, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->streamType:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 76
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->needPlaySound:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 77
    iget-object p2, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->actionName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 78
    iget-object p2, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->soundStr:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 79
    iget-object p2, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->servantId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 80
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->isSoundExist:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 81
    iget-object p2, p0, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->src:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
