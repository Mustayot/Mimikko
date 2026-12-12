.class public Lcom/mimikko/wallpaper/beans/WallpaperCollection;
.super Ljava/lang/Object;
.source "WallpaperCollection.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/wallpaper/beans/WallpaperCollection;",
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

.field private id:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "WallpaperCollectionId"
    .end annotation
.end field

.field private index:I
    .annotation runtime Ldef/zt;
        value = "Index"
    .end annotation
.end field

.field private name:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Name"
    .end annotation
.end field

.field private tags:[Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Tags"
    .end annotation
.end field

.field private url:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Url"
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 66
    new-instance v0, Lcom/mimikko/wallpaper/beans/WallpaperCollection$1;

    invoke-direct {v0}, Lcom/mimikko/wallpaper/beans/WallpaperCollection$1;-><init>()V

    sput-object v0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->id:Ljava/lang/String;

    .line 42
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->name:Ljava/lang/String;

    .line 43
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->description:Ljava/lang/String;

    .line 44
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->url:Ljava/lang/String;

    .line 45
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->blocked:Z

    .line 46
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->index:I

    .line 47
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->tags:[Ljava/lang/String;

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

    .line 127
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->creationTime:Ljava/util/Date;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getIndex()I
    .locals 1

    .line 119
    iget v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->index:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getTags()[Ljava/lang/String;
    .locals 1

    .line 135
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->tags:[Ljava/lang/String;

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->url:Ljava/lang/String;

    return-object v0
.end method

.method public isBlocked()Z
    .locals 1

    .line 111
    iget-boolean v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->blocked:Z

    return v0
.end method

.method public setBlocked(Z)V
    .locals 0

    .line 115
    iput-boolean p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->blocked:Z

    return-void
.end method

.method public setCreationTime(Ljava/util/Date;)V
    .locals 0

    .line 131
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->creationTime:Ljava/util/Date;

    return-void
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->description:Ljava/lang/String;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->id:Ljava/lang/String;

    return-void
.end method

.method public setIndex(I)V
    .locals 0

    .line 123
    iput p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->index:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->name:Ljava/lang/String;

    return-void
.end method

.method public setTags([Ljava/lang/String;)V
    .locals 0

    .line 139
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->tags:[Ljava/lang/String;

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->url:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 52
    iget-object p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 53
    iget-object p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 54
    iget-object p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->description:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 55
    iget-object p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->url:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 56
    iget-boolean p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->blocked:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 57
    iget p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->index:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 58
    iget-object p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;->tags:[Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    return-void
.end method
