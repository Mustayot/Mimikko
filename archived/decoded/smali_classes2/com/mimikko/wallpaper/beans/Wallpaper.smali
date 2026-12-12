.class public Lcom/mimikko/wallpaper/beans/Wallpaper;
.super Ljava/lang/Object;
.source "Wallpaper.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/wallpaper/beans/Wallpaper;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blocked:Z
    .annotation runtime Ldef/zt;
        value = "Blocked"
    .end annotation
.end field

.field private creationTime:Ljava/util/Date;
    .annotation runtime Ldef/zt;
        value = "CreationTime"
    .end annotation
.end field

.field private description:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Description"
    .end annotation
.end field

.field private favourites:J
    .annotation runtime Ldef/zt;
        value = "Favourites"
    .end annotation
.end field

.field private id:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "WallpaperId"
    .end annotation
.end field

.field private index:I
    .annotation runtime Ldef/zt;
        value = "Index"
    .end annotation
.end field

.field private tags:[Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Tags"
    .end annotation
.end field

.field private title:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Title"
    .end annotation
.end field

.field private url:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Url"
    .end annotation
.end field

.field private usages:J
    .annotation runtime Ldef/zt;
        value = "Usages"
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 68
    new-instance v0, Lcom/mimikko/wallpaper/beans/Wallpaper$1;

    invoke-direct {v0}, Lcom/mimikko/wallpaper/beans/Wallpaper$1;-><init>()V

    sput-object v0, Lcom/mimikko/wallpaper/beans/Wallpaper;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->id:Ljava/lang/String;

    .line 40
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->title:Ljava/lang/String;

    .line 41
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->description:Ljava/lang/String;

    .line 42
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->url:Ljava/lang/String;

    .line 43
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->index:I

    .line 44
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->usages:J

    .line 45
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->favourites:J

    .line 46
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->blocked:Z

    .line 47
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->tags:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getCreationTime()Ljava/util/Date;
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->creationTime:Ljava/util/Date;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getFavourites()J
    .locals 2

    .line 129
    iget-wide v0, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->favourites:J

    return-wide v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getIndex()I
    .locals 1

    .line 113
    iget v0, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->index:I

    return v0
.end method

.method public getTags()[Ljava/lang/String;
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->tags:[Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->url:Ljava/lang/String;

    return-object v0
.end method

.method public getUsages()J
    .locals 2

    .line 121
    iget-wide v0, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->usages:J

    return-wide v0
.end method

.method public isBlocked()Z
    .locals 1

    .line 137
    iget-boolean v0, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->blocked:Z

    return v0
.end method

.method public setBlocked(Z)V
    .locals 0

    .line 141
    iput-boolean p1, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->blocked:Z

    return-void
.end method

.method public setCreationTime(Ljava/util/Date;)V
    .locals 0

    .line 149
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->creationTime:Ljava/util/Date;

    return-void
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->description:Ljava/lang/String;

    return-void
.end method

.method public setFavourites(J)V
    .locals 0

    .line 133
    iput-wide p1, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->favourites:J

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->id:Ljava/lang/String;

    return-void
.end method

.method public setIndex(I)V
    .locals 0

    .line 117
    iput p1, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->index:I

    return-void
.end method

.method public setTags([Ljava/lang/String;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->tags:[Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->title:Ljava/lang/String;

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->url:Ljava/lang/String;

    return-void
.end method

.method public setUsages(J)V
    .locals 0

    .line 125
    iput-wide p1, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->usages:J

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 52
    iget-object p2, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 53
    iget-object p2, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->title:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 54
    iget-object p2, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->description:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 55
    iget-object p2, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->url:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 56
    iget p2, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->index:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 57
    iget-wide v0, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->usages:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 58
    iget-wide v0, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->favourites:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 59
    iget-boolean p2, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->blocked:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 60
    iget-object p2, p0, Lcom/mimikko/wallpaper/beans/Wallpaper;->tags:[Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    return-void
.end method
