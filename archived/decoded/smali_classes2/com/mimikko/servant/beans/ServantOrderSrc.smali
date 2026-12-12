.class public Lcom/mimikko/servant/beans/ServantOrderSrc;
.super Ljava/lang/Object;
.source "ServantOrderSrc.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/servant/beans/ServantOrderSrc;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private actionName:Ljava/lang/String;

.field private needPlaySound:Z

.field private src:Ljava/lang/String;

.field private streamType:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 50
    new-instance v0, Lcom/mimikko/servant/beans/ServantOrderSrc$1;

    invoke-direct {v0}, Lcom/mimikko/servant/beans/ServantOrderSrc$1;-><init>()V

    sput-object v0, Lcom/mimikko/servant/beans/ServantOrderSrc;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 13
    iput-boolean v0, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->needPlaySound:Z

    .line 31
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->actionName:Ljava/lang/String;

    .line 32
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->streamType:I

    .line 33
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->needPlaySound:Z

    .line 34
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->src:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZ)V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 13
    iput-boolean v0, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->needPlaySound:Z

    .line 17
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->actionName:Ljava/lang/String;

    .line 18
    iput p2, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->streamType:I

    .line 19
    iput-boolean p3, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->needPlaySound:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZLjava/lang/String;)V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 13
    iput-boolean v0, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->needPlaySound:Z

    .line 23
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->actionName:Ljava/lang/String;

    .line 24
    iput p2, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->streamType:I

    .line 25
    iput-boolean p3, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->needPlaySound:Z

    .line 26
    iput-object p4, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->src:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getActionName()Ljava/lang/String;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->actionName:Ljava/lang/String;

    return-object v0
.end method

.method public getSrc()Ljava/lang/String;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->src:Ljava/lang/String;

    return-object v0
.end method

.method public getStreamType()I
    .locals 1

    .line 79
    iget v0, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->streamType:I

    return v0
.end method

.method public isNeedPlaySound()Z
    .locals 1

    .line 63
    iget-boolean v0, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->needPlaySound:Z

    return v0
.end method

.method public setActionName(Ljava/lang/String;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->actionName:Ljava/lang/String;

    return-void
.end method

.method public setNeedPlaySound(Z)V
    .locals 0

    .line 67
    iput-boolean p1, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->needPlaySound:Z

    return-void
.end method

.method public setSrc(Ljava/lang/String;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->src:Ljava/lang/String;

    return-void
.end method

.method public setStreamType(I)V
    .locals 0

    .line 83
    iput p1, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->streamType:I

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 39
    iget-object p2, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->actionName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 40
    iget p2, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->streamType:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 41
    iget-boolean p2, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->needPlaySound:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 42
    iget-object p2, p0, Lcom/mimikko/servant/beans/ServantOrderSrc;->src:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
