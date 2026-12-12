.class final Lcom/mimikko/schedule/utils/audiopicker/BaseFile$1;
.super Ljava/lang/Object;
.source "BaseFile.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/schedule/utils/audiopicker/BaseFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/mimikko/schedule/utils/audiopicker/BaseFile;",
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
.method public H(Landroid/os/Parcel;)Lcom/mimikko/schedule/utils/audiopicker/BaseFile;
    .locals 3

    .line 21
    new-instance v0, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;

    invoke-direct {v0}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;-><init>()V

    .line 22
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->a(Lcom/mimikko/schedule/utils/audiopicker/BaseFile;J)J

    .line 23
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->a(Lcom/mimikko/schedule/utils/audiopicker/BaseFile;Ljava/lang/String;)Ljava/lang/String;

    .line 24
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->b(Lcom/mimikko/schedule/utils/audiopicker/BaseFile;Ljava/lang/String;)Ljava/lang/String;

    .line 25
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->b(Lcom/mimikko/schedule/utils/audiopicker/BaseFile;J)J

    .line 26
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->c(Lcom/mimikko/schedule/utils/audiopicker/BaseFile;Ljava/lang/String;)Ljava/lang/String;

    .line 27
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->d(Lcom/mimikko/schedule/utils/audiopicker/BaseFile;Ljava/lang/String;)Ljava/lang/String;

    .line 28
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->c(Lcom/mimikko/schedule/utils/audiopicker/BaseFile;J)J

    .line 29
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {v0, p1}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile;->a(Lcom/mimikko/schedule/utils/audiopicker/BaseFile;Z)Z

    return-object v0
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 13
    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile$1;->H(Landroid/os/Parcel;)Lcom/mimikko/schedule/utils/audiopicker/BaseFile;

    move-result-object p1

    return-object p1
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 13
    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/utils/audiopicker/BaseFile$1;->oD(I)[Lcom/mimikko/schedule/utils/audiopicker/BaseFile;

    move-result-object p1

    return-object p1
.end method

.method public oD(I)[Lcom/mimikko/schedule/utils/audiopicker/BaseFile;
    .locals 0

    .line 16
    new-array p1, p1, [Lcom/mimikko/schedule/utils/audiopicker/BaseFile;

    return-object p1
.end method
