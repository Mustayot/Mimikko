.class public Lcom/mimikko/servant/beans/SignInformation;
.super Ljava/lang/Object;
.source "SignInformation.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/servant/beans/SignInformation;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private Date:Ljava/util/Date;

.field private Description:Ljava/lang/String;

.field private Name:Ljava/lang/String;

.field private PictureUrl:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "PictureUrl"
    .end annotation
.end field

.field private Reward:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    new-instance v0, Lcom/mimikko/servant/beans/SignInformation$1;

    invoke-direct {v0}, Lcom/mimikko/servant/beans/SignInformation$1;-><init>()V

    sput-object v0, Lcom/mimikko/servant/beans/SignInformation;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/servant/beans/SignInformation;->Reward:I

    .line 25
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/beans/SignInformation;->Description:Ljava/lang/String;

    .line 26
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/beans/SignInformation;->PictureUrl:Ljava/lang/String;

    .line 27
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/beans/SignInformation;->Name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getDate()Ljava/util/Date;
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/mimikko/servant/beans/SignInformation;->Date:Ljava/util/Date;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/mimikko/servant/beans/SignInformation;->Description:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/mimikko/servant/beans/SignInformation;->Name:Ljava/lang/String;

    return-object v0
.end method

.method public getPictureUrl()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/mimikko/servant/beans/SignInformation;->PictureUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getReward()I
    .locals 1

    .line 56
    iget v0, p0, Lcom/mimikko/servant/beans/SignInformation;->Reward:I

    return v0
.end method

.method public setDate(Ljava/util/Date;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/mimikko/servant/beans/SignInformation;->Date:Ljava/util/Date;

    return-void
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/mimikko/servant/beans/SignInformation;->Description:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/mimikko/servant/beans/SignInformation;->Name:Ljava/lang/String;

    return-void
.end method

.method public setPictureUrl(Ljava/lang/String;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/mimikko/servant/beans/SignInformation;->PictureUrl:Ljava/lang/String;

    return-void
.end method

.method public setReward(I)V
    .locals 0

    .line 60
    iput p1, p0, Lcom/mimikko/servant/beans/SignInformation;->Reward:I

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 32
    iget p2, p0, Lcom/mimikko/servant/beans/SignInformation;->Reward:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 33
    iget-object p2, p0, Lcom/mimikko/servant/beans/SignInformation;->Description:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 34
    iget-object p2, p0, Lcom/mimikko/servant/beans/SignInformation;->PictureUrl:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 35
    iget-object p2, p0, Lcom/mimikko/servant/beans/SignInformation;->Name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
