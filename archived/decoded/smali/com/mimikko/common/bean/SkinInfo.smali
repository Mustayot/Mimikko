.class public Lcom/mimikko/common/bean/SkinInfo;
.super Ljava/lang/Object;
.source "SkinInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/common/bean/SkinInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private bHW:Ljava/lang/String;

.field private skinAlpha:I

.field private skinFuzzy:I

.field private skinImgUrl:Ljava/lang/String;

.field private skinThemeColor:I

.field private skinType:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 114
    new-instance v0, Lcom/mimikko/common/bean/SkinInfo$1;

    invoke-direct {v0}, Lcom/mimikko/common/bean/SkinInfo$1;-><init>()V

    sput-object v0, Lcom/mimikko/common/bean/SkinInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 0

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 111
    invoke-virtual {p0, p1}, Lcom/mimikko/common/bean/SkinInfo;->readFromParcel(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public XF()Ljava/lang/String;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/mimikko/common/bean/SkinInfo;->bHW:Ljava/lang/String;

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public ex(Ljava/lang/String;)V
    .locals 1

    .line 80
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 83
    :cond_0
    iput-object p1, p0, Lcom/mimikko/common/bean/SkinInfo;->bHW:Ljava/lang/String;

    return-void
.end method

.method public getSkinAlpha()I
    .locals 1

    .line 40
    iget v0, p0, Lcom/mimikko/common/bean/SkinInfo;->skinAlpha:I

    return v0
.end method

.method public getSkinFuzzy()I
    .locals 1

    .line 36
    iget v0, p0, Lcom/mimikko/common/bean/SkinInfo;->skinFuzzy:I

    return v0
.end method

.method public getSkinImgUrl()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/mimikko/common/bean/SkinInfo;->skinImgUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getSkinThemeColor()I
    .locals 1

    .line 28
    iget v0, p0, Lcom/mimikko/common/bean/SkinInfo;->skinThemeColor:I

    return v0
.end method

.method public getSkinType()I
    .locals 1

    .line 32
    iget v0, p0, Lcom/mimikko/common/bean/SkinInfo;->skinType:I

    return v0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 1

    .line 102
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/common/bean/SkinInfo;->bHW:Ljava/lang/String;

    .line 103
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/common/bean/SkinInfo;->skinType:I

    .line 104
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/common/bean/SkinInfo;->skinFuzzy:I

    .line 105
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/common/bean/SkinInfo;->skinAlpha:I

    .line 106
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/common/bean/SkinInfo;->skinImgUrl:Ljava/lang/String;

    .line 107
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/mimikko/common/bean/SkinInfo;->skinThemeColor:I

    return-void
.end method

.method public setSkinAlpha(I)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    .line 69
    :cond_0
    iput p1, p0, Lcom/mimikko/common/bean/SkinInfo;->skinAlpha:I

    return-void
.end method

.method public setSkinFuzzy(I)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    .line 62
    :cond_0
    iput p1, p0, Lcom/mimikko/common/bean/SkinInfo;->skinFuzzy:I

    return-void
.end method

.method public setSkinImgUrl(Ljava/lang/String;)V
    .locals 1

    .line 73
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 76
    :cond_0
    iput-object p1, p0, Lcom/mimikko/common/bean/SkinInfo;->skinImgUrl:Ljava/lang/String;

    return-void
.end method

.method public setSkinThemeColor(I)V
    .locals 0

    .line 24
    iput p1, p0, Lcom/mimikko/common/bean/SkinInfo;->skinThemeColor:I

    return-void
.end method

.method public setSkinType(I)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    .line 55
    :cond_0
    iput p1, p0, Lcom/mimikko/common/bean/SkinInfo;->skinType:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 128
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SkinInfo{skinId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/common/bean/SkinInfo;->bHW:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", skinType="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/common/bean/SkinInfo;->skinType:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", skinFuzzy="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/common/bean/SkinInfo;->skinFuzzy:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", skinAlpha="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/common/bean/SkinInfo;->skinAlpha:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", skinImgUrl=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/common/bean/SkinInfo;->skinImgUrl:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", skinThemeColor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/common/bean/SkinInfo;->skinThemeColor:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 93
    iget-object p2, p0, Lcom/mimikko/common/bean/SkinInfo;->bHW:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 94
    iget p2, p0, Lcom/mimikko/common/bean/SkinInfo;->skinType:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 95
    iget p2, p0, Lcom/mimikko/common/bean/SkinInfo;->skinFuzzy:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 96
    iget p2, p0, Lcom/mimikko/common/bean/SkinInfo;->skinAlpha:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 97
    iget-object p2, p0, Lcom/mimikko/common/bean/SkinInfo;->skinImgUrl:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 98
    iget p2, p0, Lcom/mimikko/common/bean/SkinInfo;->skinThemeColor:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
