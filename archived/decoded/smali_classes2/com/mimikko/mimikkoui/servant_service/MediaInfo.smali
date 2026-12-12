.class public Lcom/mimikko/mimikkoui/servant_service/MediaInfo;
.super Ljava/lang/Object;
.source "MediaInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/mimikkoui/servant_service/MediaInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private decrypt:Z

.field private loop:Z

.field private path:Ljava/lang/String;

.field private streamType:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 50
    new-instance v0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo$1;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/servant_service/MediaInfo$1;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->path:Ljava/lang/String;

    .line 31
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->streamType:I

    .line 32
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->loop:Z

    .line 33
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result p1

    if-ne p1, v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    iput-boolean v1, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->decrypt:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->path:Ljava/lang/String;

    .line 17
    iput p2, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->streamType:I

    const/4 p1, 0x0

    .line 18
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->loop:Z

    const/4 p1, 0x1

    .line 19
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->decrypt:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZZ)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->path:Ljava/lang/String;

    .line 24
    iput p2, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->streamType:I

    .line 25
    iput-boolean p3, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->loop:Z

    .line 26
    iput-boolean p4, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->decrypt:Z

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getStreamType()I
    .locals 1

    .line 71
    iget v0, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->streamType:I

    return v0
.end method

.method public isDecrypt()Z
    .locals 1

    .line 87
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->decrypt:Z

    return v0
.end method

.method public isLoop()Z
    .locals 1

    .line 79
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->loop:Z

    return v0
.end method

.method public setDecrypt(Z)V
    .locals 0

    .line 91
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->decrypt:Z

    return-void
.end method

.method public setLoop(Z)V
    .locals 0

    .line 83
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->loop:Z

    return-void
.end method

.method public setPath(Ljava/lang/String;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->path:Ljava/lang/String;

    return-void
.end method

.method public setStreamType(I)V
    .locals 0

    .line 75
    iput p1, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->streamType:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MediaInfo{path=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", streamType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->streamType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", loop="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->loop:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", decrypt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->decrypt:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 39
    iget-object p2, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->path:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 40
    iget p2, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->streamType:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 41
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->loop:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 42
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/servant_service/MediaInfo;->decrypt:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    return-void
.end method
