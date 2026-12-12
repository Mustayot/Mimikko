.class public Lcom/mimikko/schedule/utils/audiopicker/AudioFile;
.super Lcom/mimikko/schedule/utils/audiopicker/BaseFile;
.source "AudioFile.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/schedule/utils/audiopicker/AudioFile;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private duration:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    new-instance v0, Lcom/mimikko/schedule/utils/audiopicker/AudioFile$1;

    invoke-direct {v0}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile$1;-><init>()V

    sput-object v0, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic axj()Ljava/lang/String;
    .locals 1

    .line 12
    invoke-super {p0}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->axj()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public bridge synthetic equals(Ljava/lang/Object;)Z
    .locals 0

    .line 12
    invoke-super {p0, p1}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic getBucketName()Ljava/lang/String;
    .locals 1

    .line 12
    invoke-super {p0}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->getBucketName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getDate()J
    .locals 2

    .line 12
    invoke-super {p0}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->getDate()J

    move-result-wide v0

    return-wide v0
.end method

.method public getDuration()J
    .locals 2

    .line 37
    iget-wide v0, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->duration:J

    return-wide v0
.end method

.method public bridge synthetic getId()J
    .locals 2

    .line 12
    invoke-super {p0}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->getId()J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic getName()Ljava/lang/String;
    .locals 1

    .line 12
    invoke-super {p0}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getPath()Ljava/lang/String;
    .locals 1

    .line 12
    invoke-super {p0}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getSize()J
    .locals 2

    .line 12
    invoke-super {p0}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->getSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic hashCode()I
    .locals 1

    .line 12
    invoke-super {p0}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->hashCode()I

    move-result v0

    return v0
.end method

.method public bridge synthetic isSelected()Z
    .locals 1

    .line 12
    invoke-super {p0}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->isSelected()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic ja(Ljava/lang/String;)V
    .locals 0

    .line 12
    invoke-super {p0, p1}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->ja(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic setBucketName(Ljava/lang/String;)V
    .locals 0

    .line 12
    invoke-super {p0, p1}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->setBucketName(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic setDate(J)V
    .locals 0

    .line 12
    invoke-super {p0, p1, p2}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->setDate(J)V

    return-void
.end method

.method public setDuration(J)V
    .locals 0

    .line 41
    iput-wide p1, p0, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->duration:J

    return-void
.end method

.method public bridge synthetic setId(J)V
    .locals 0

    .line 12
    invoke-super {p0, p1, p2}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->setId(J)V

    return-void
.end method

.method public bridge synthetic setName(Ljava/lang/String;)V
    .locals 0

    .line 12
    invoke-super {p0, p1}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->setName(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic setPath(Ljava/lang/String;)V
    .locals 0

    .line 12
    invoke-super {p0, p1}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->setPath(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic setSelected(Z)V
    .locals 0

    .line 12
    invoke-super {p0, p1}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->setSelected(Z)V

    return-void
.end method

.method public bridge synthetic setSize(J)V
    .locals 0

    .line 12
    invoke-super {p0, p1, p2}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->setSize(J)V

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 46
    invoke-virtual {p0}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->getId()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 47
    invoke-virtual {p0}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 48
    invoke-virtual {p0}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 49
    invoke-virtual {p0}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->getSize()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 50
    invoke-virtual {p0}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->axj()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 51
    invoke-virtual {p0}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->getBucketName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 52
    invoke-virtual {p0}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->getDate()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 53
    invoke-virtual {p0}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->isSelected()Z

    move-result p2

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 54
    invoke-virtual {p0}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->getDuration()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    return-void
.end method
