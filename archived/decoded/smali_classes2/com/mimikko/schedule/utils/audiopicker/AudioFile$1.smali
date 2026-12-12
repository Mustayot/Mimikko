.class final Lcom/mimikko/schedule/utils/audiopicker/AudioFile$1;
.super Ljava/lang/Object;
.source "AudioFile.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/schedule/utils/audiopicker/AudioFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/mimikko/schedule/utils/audiopicker/AudioFile;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public G(Landroid/os/Parcel;)Lcom/mimikko/schedule/utils/audiopicker/AudioFile;
    .locals 3

    .line 21
    new-instance v0, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;

    invoke-direct {v0}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;-><init>()V

    .line 22
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->setId(J)V

    .line 23
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->setName(Ljava/lang/String;)V

    .line 24
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->setPath(Ljava/lang/String;)V

    .line 25
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->setSize(J)V

    .line 26
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->ja(Ljava/lang/String;)V

    .line 27
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->setBucketName(Ljava/lang/String;)V

    .line 28
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->setDate(J)V

    .line 29
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->setSelected(Z)V

    .line 30
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile;->setDuration(J)V

    return-object v0
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 13
    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile$1;->G(Landroid/os/Parcel;)Lcom/mimikko/schedule/utils/audiopicker/AudioFile;

    move-result-object p1

    return-object p1
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 13
    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/utils/audiopicker/AudioFile$1;->oC(I)[Lcom/mimikko/schedule/utils/audiopicker/AudioFile;

    move-result-object p1

    return-object p1
.end method

.method public oC(I)[Lcom/mimikko/schedule/utils/audiopicker/AudioFile;
    .locals 0

    .line 16
    new-array p1, p1, [Lcom/mimikko/schedule/utils/audiopicker/AudioFile;

    return-object p1
.end method
