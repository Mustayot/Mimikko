.class public Lcom/mimikko/user/theme/ThemeInfo;
.super Ljava/lang/Object;
.source "ThemeInfo.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Ljava/lang/Cloneable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/user/theme/ThemeInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private alpha:I
    .annotation runtime Ldef/zt;
        value = "alpha"
    .end annotation
.end field

.field private dvh:I
    .annotation runtime Ldef/zt;
        value = "typeId"
    .end annotation
.end field

.field private dvi:I
    .annotation runtime Ldef/zt;
        value = "fuzzy"
    .end annotation
.end field

.field private dvj:I
    .annotation runtime Ldef/zt;
        value = "primaryColor"
    .end annotation
.end field

.field private imageUrl:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "imageUrl"
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 139
    new-instance v0, Lcom/mimikko/user/theme/ThemeInfo$1;

    invoke-direct {v0}, Lcom/mimikko/user/theme/ThemeInfo$1;-><init>()V

    sput-object v0, Lcom/mimikko/user/theme/ThemeInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(IIILjava/lang/String;I)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput p1, p0, Lcom/mimikko/user/theme/ThemeInfo;->dvh:I

    .line 32
    iput p2, p0, Lcom/mimikko/user/theme/ThemeInfo;->dvi:I

    .line 33
    iput p3, p0, Lcom/mimikko/user/theme/ThemeInfo;->alpha:I

    .line 34
    iput-object p4, p0, Lcom/mimikko/user/theme/ThemeInfo;->imageUrl:Ljava/lang/String;

    .line 35
    iput p5, p0, Lcom/mimikko/user/theme/ThemeInfo;->dvj:I

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 132
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/user/theme/ThemeInfo;->dvh:I

    .line 133
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/user/theme/ThemeInfo;->dvi:I

    .line 134
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/user/theme/ThemeInfo;->alpha:I

    .line 135
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/theme/ThemeInfo;->imageUrl:Ljava/lang/String;

    .line 136
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/mimikko/user/theme/ThemeInfo;->dvj:I

    return-void
.end method


# virtual methods
.method public aCM()I
    .locals 1

    .line 39
    iget v0, p0, Lcom/mimikko/user/theme/ThemeInfo;->dvh:I

    return v0
.end method

.method public aCN()I
    .locals 1

    .line 47
    iget v0, p0, Lcom/mimikko/user/theme/ThemeInfo;->dvi:I

    return v0
.end method

.method public aCO()Z
    .locals 2

    .line 79
    iget v0, p0, Lcom/mimikko/user/theme/ThemeInfo;->dvh:I

    sget-object v1, Lcom/mimikko/user/enums/ThemeType;->CUSTOM:Lcom/mimikko/user/enums/ThemeType;

    iget v1, v1, Lcom/mimikko/user/enums/ThemeType;->id:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public aCP()Z
    .locals 2

    .line 83
    iget v0, p0, Lcom/mimikko/user/theme/ThemeInfo;->dvh:I

    sget-object v1, Lcom/mimikko/user/enums/ThemeType;->DEFAULT:Lcom/mimikko/user/enums/ThemeType;

    iget v1, v1, Lcom/mimikko/user/enums/ThemeType;->id:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 91
    :cond_0
    instance-of v1, p1, Lcom/mimikko/user/theme/ThemeInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 93
    :cond_1
    check-cast p1, Lcom/mimikko/user/theme/ThemeInfo;

    .line 94
    invoke-virtual {p0}, Lcom/mimikko/user/theme/ThemeInfo;->aCM()I

    move-result v1

    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->aCM()I

    move-result v3

    if-ne v1, v3, :cond_2

    .line 95
    invoke-virtual {p0}, Lcom/mimikko/user/theme/ThemeInfo;->aCN()I

    move-result v1

    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->aCN()I

    move-result v3

    if-ne v1, v3, :cond_2

    .line 96
    invoke-virtual {p0}, Lcom/mimikko/user/theme/ThemeInfo;->getAlpha()I

    move-result v1

    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->getAlpha()I

    move-result v3

    if-ne v1, v3, :cond_2

    .line 97
    invoke-virtual {p0}, Lcom/mimikko/user/theme/ThemeInfo;->getPrimaryColor()I

    move-result v1

    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->getPrimaryColor()I

    move-result v3

    if-ne v1, v3, :cond_2

    .line 98
    invoke-virtual {p0}, Lcom/mimikko/user/theme/ThemeInfo;->getImageUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/mimikko/user/theme/ThemeInfo;->getImageUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getAlpha()I
    .locals 1

    .line 55
    iget v0, p0, Lcom/mimikko/user/theme/ThemeInfo;->alpha:I

    return v0
.end method

.method public getImageUrl()Ljava/lang/String;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/mimikko/user/theme/ThemeInfo;->imageUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getPrimaryColor()I
    .locals 1

    .line 71
    iget v0, p0, Lcom/mimikko/user/theme/ThemeInfo;->dvj:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x5

    .line 103
    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/mimikko/user/theme/ThemeInfo;->aCM()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-virtual {p0}, Lcom/mimikko/user/theme/ThemeInfo;->aCN()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-virtual {p0}, Lcom/mimikko/user/theme/ThemeInfo;->getAlpha()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    invoke-virtual {p0}, Lcom/mimikko/user/theme/ThemeInfo;->getImageUrl()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    invoke-virtual {p0}, Lcom/mimikko/user/theme/ThemeInfo;->getPrimaryColor()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public pr(I)V
    .locals 0

    .line 43
    iput p1, p0, Lcom/mimikko/user/theme/ThemeInfo;->dvh:I

    return-void
.end method

.method public ps(I)V
    .locals 0

    .line 51
    iput p1, p0, Lcom/mimikko/user/theme/ThemeInfo;->dvi:I

    return-void
.end method

.method public pt(I)V
    .locals 0

    .line 75
    iput p1, p0, Lcom/mimikko/user/theme/ThemeInfo;->dvj:I

    return-void
.end method

.method public setAlpha(I)V
    .locals 0

    .line 59
    iput p1, p0, Lcom/mimikko/user/theme/ThemeInfo;->alpha:I

    return-void
.end method

.method public setImageUrl(Ljava/lang/String;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/mimikko/user/theme/ThemeInfo;->imageUrl:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 108
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ThemeInfo{typeId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/theme/ThemeInfo;->dvh:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", fuzzy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/theme/ThemeInfo;->dvi:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", alpha="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/theme/ThemeInfo;->alpha:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", imageUrl=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/user/theme/ThemeInfo;->imageUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", primaryColor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/user/theme/ThemeInfo;->dvj:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 124
    iget p2, p0, Lcom/mimikko/user/theme/ThemeInfo;->dvh:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 125
    iget p2, p0, Lcom/mimikko/user/theme/ThemeInfo;->dvi:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 126
    iget p2, p0, Lcom/mimikko/user/theme/ThemeInfo;->alpha:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 127
    iget-object p2, p0, Lcom/mimikko/user/theme/ThemeInfo;->imageUrl:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 128
    iget p2, p0, Lcom/mimikko/user/theme/ThemeInfo;->dvj:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
