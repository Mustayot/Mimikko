.class public Lcom/jungle/mediaplayer/base/VideoInfo;
.super Ljava/lang/Object;
.source "VideoInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/jungle/mediaplayer/base/VideoInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private bqJ:Ljava/lang/String;

.field private mCurrentPosition:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 61
    new-instance v0, Lcom/jungle/mediaplayer/base/VideoInfo$1;

    invoke-direct {v0}, Lcom/jungle/mediaplayer/base/VideoInfo$1;-><init>()V

    sput-object v0, Lcom/jungle/mediaplayer/base/VideoInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/jungle/mediaplayer/base/VideoInfo;->bqJ:Ljava/lang/String;

    const/4 p1, 0x0

    .line 35
    iput p1, p0, Lcom/jungle/mediaplayer/base/VideoInfo;->mCurrentPosition:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/jungle/mediaplayer/base/VideoInfo;->bqJ:Ljava/lang/String;

    .line 40
    iput p2, p0, Lcom/jungle/mediaplayer/base/VideoInfo;->mCurrentPosition:I

    return-void
.end method

.method static synthetic a(Lcom/jungle/mediaplayer/base/VideoInfo;I)I
    .locals 0

    .line 25
    iput p1, p0, Lcom/jungle/mediaplayer/base/VideoInfo;->mCurrentPosition:I

    return p1
.end method

.method static synthetic a(Lcom/jungle/mediaplayer/base/VideoInfo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/jungle/mediaplayer/base/VideoInfo;->bqJ:Ljava/lang/String;

    return-object p1
.end method

.method public static a(Lcom/jungle/mediaplayer/base/VideoInfo;)Z
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 53
    :cond_0
    iget-object p0, p0, Lcom/jungle/mediaplayer/base/VideoInfo;->bqJ:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method


# virtual methods
.method public PQ()Ljava/lang/String;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/jungle/mediaplayer/base/VideoInfo;->bqJ:Ljava/lang/String;

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getCurrentPosition()I
    .locals 1

    .line 79
    iget v0, p0, Lcom/jungle/mediaplayer/base/VideoInfo;->mCurrentPosition:I

    return v0
.end method

.method public ht(I)V
    .locals 0

    .line 83
    iput p1, p0, Lcom/jungle/mediaplayer/base/VideoInfo;->mCurrentPosition:I

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 44
    iget-object p2, p0, Lcom/jungle/mediaplayer/base/VideoInfo;->bqJ:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 45
    iget p2, p0, Lcom/jungle/mediaplayer/base/VideoInfo;->mCurrentPosition:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
