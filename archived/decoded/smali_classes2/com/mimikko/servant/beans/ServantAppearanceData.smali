.class public Lcom/mimikko/servant/beans/ServantAppearanceData;
.super Ljava/lang/Object;
.source "ServantAppearanceData.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/servant/beans/ServantAppearanceData;",
            ">;"
        }
    .end annotation
.end field

.field public static final STATUS_CHECKED:I = 0x1

.field public static final STATUS_DOWNLOAD_FAILED:I = 0x7

.field public static final STATUS_IS_DOWNLOADING:I = 0x5

.field public static final STATUS_IS_UNZIPING:I = 0x6

.field public static final STATUS_NEED_DOWNLOAD:I = 0x3

.field public static final STATUS_NEED_UPDATE:I = 0x4

.field public static final STATUS_NOMARL:I = 0x0

.field public static final STATUS_UNCHECKED:I = 0x2

.field public static final STATUS_UNZIP_FAILED:I = 0x8


# instance fields
.field private appearanceColors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/ServantColor;",
            ">;"
        }
    .end annotation
.end field

.field private appearanceDisplayName:Ljava/lang/String;

.field private appearanceId:Ljava/lang/String;

.field private appearanceName:Ljava/lang/String;

.field private cover:Ljava/lang/String;

.field private hash:Ljava/lang/String;

.field private status:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 161
    new-instance v0, Lcom/mimikko/servant/beans/ServantAppearanceData$1;

    invoke-direct {v0}, Lcom/mimikko/servant/beans/ServantAppearanceData$1;-><init>()V

    sput-object v0, Lcom/mimikko/servant/beans/ServantAppearanceData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceId:Ljava/lang/String;

    .line 153
    sget-object v0, Lcom/mimikko/servant/beans/ServantColor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceColors:Ljava/util/List;

    .line 154
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceName:Ljava/lang/String;

    .line 155
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceDisplayName:Ljava/lang/String;

    .line 156
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->cover:Ljava/lang/String;

    .line 157
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->hash:Ljava/lang/String;

    .line 158
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->status:I

    return-void
.end method

.method public constructor <init>(Lcom/mimikko/servant/beans/ServantAppearance;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearance;->getId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceId:Ljava/lang/String;

    .line 35
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearance;->getColors()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceColors:Ljava/util/List;

    .line 36
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearance;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceName:Ljava/lang/String;

    .line 37
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearance;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceDisplayName:Ljava/lang/String;

    .line 38
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearance;->getCover()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->cover:Ljava/lang/String;

    .line 39
    invoke-virtual {p1}, Lcom/mimikko/servant/beans/ServantAppearance;->getHash()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->hash:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getAppearanceColors()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/ServantColor;",
            ">;"
        }
    .end annotation

    .line 52
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceColors:Ljava/util/List;

    return-object v0
.end method

.method public getAppearanceId()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceId:Ljava/lang/String;

    return-object v0
.end method

.method public getAppearanceName()Ljava/lang/String;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceName:Ljava/lang/String;

    return-object v0
.end method

.method public getCover()Ljava/lang/String;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->cover:Ljava/lang/String;

    return-object v0
.end method

.method public getDisplayName()Ljava/lang/String;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceDisplayName:Ljava/lang/String;

    return-object v0
.end method

.method public getHash()Ljava/lang/String;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->hash:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()I
    .locals 1

    .line 92
    iget v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->status:I

    return v0
.end method

.method public isProcessing()Z
    .locals 2

    .line 109
    iget v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->status:I

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->status:I

    const/4 v1, 0x5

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

.method public needDownload()Z
    .locals 2

    const/4 v0, 0x0

    return v0
.end method

.method public setAppearanceColors(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/servant/beans/ServantColor;",
            ">;)V"
        }
    .end annotation

    .line 56
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceColors:Ljava/util/List;

    return-void
.end method

.method public setAppearanceId(Ljava/lang/String;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceId:Ljava/lang/String;

    return-void
.end method

.method public setAppearanceName(Ljava/lang/String;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceName:Ljava/lang/String;

    return-void
.end method

.method public setCover(Ljava/lang/String;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->cover:Ljava/lang/String;

    return-void
.end method

.method public setDisplayName(Ljava/lang/String;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceDisplayName:Ljava/lang/String;

    return-void
.end method

.method public setHash(Ljava/lang/String;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->hash:Ljava/lang/String;

    return-void
.end method

.method public setStatus(I)Z
    .locals 1

    .line 96
    iget v0, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->status:I

    if-eq v0, p1, :cond_0

    .line 97
    iput p1, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->status:I

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public toConvertServantAppearance()Lcom/mimikko/servant/beans/ServantAppearance;
    .locals 2

    .line 126
    new-instance v0, Lcom/mimikko/servant/beans/ServantAppearance;

    invoke-direct {v0}, Lcom/mimikko/servant/beans/ServantAppearance;-><init>()V

    .line 127
    iget-object v1, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantAppearance;->setId(Ljava/lang/String;)V

    .line 128
    iget-object v1, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceColors:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantAppearance;->setColors(Ljava/util/List;)V

    .line 129
    iget-object v1, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceDisplayName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantAppearance;->setDisplayName(Ljava/lang/String;)V

    .line 130
    iget-object v1, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->cover:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantAppearance;->setCover(Ljava/lang/String;)V

    .line 131
    iget-object v1, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->hash:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/beans/ServantAppearance;->setHash(Ljava/lang/String;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ServantAppearanceData{appearanceId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", appearanceColors="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceColors:Ljava/util/List;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", appearanceName=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", appearanceDisplayName=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceDisplayName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", cover=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->cover:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", hash=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->hash:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->status:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 142
    iget-object p2, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 143
    iget-object p2, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceColors:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 144
    iget-object p2, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 145
    iget-object p2, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->appearanceDisplayName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 146
    iget-object p2, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->cover:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 147
    iget-object p2, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->hash:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 148
    iget p2, p0, Lcom/mimikko/servant/beans/ServantAppearanceData;->status:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
