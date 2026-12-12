.class public Lcom/mimikko/wallpaper/beans/WallpaperCategory;
.super Ljava/lang/Object;
.source "WallpaperCategory.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/wallpaper/beans/WallpaperCategory;",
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

.field private collections:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper;",
            ">;"
        }
    .end annotation

    .annotation runtime Ldef/zt;
        value = "WallpaperCategoryCollectionItems"
    .end annotation
.end field

.field private creationTime:Ljava/util/Date;
    .annotation runtime Ldef/zt;
        value = "CreationTime"
    .end annotation
.end field

.field private id:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "WallpaperCategoryId"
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

.field private shownTop:Z
    .annotation runtime Ldef/zt;
        value = "IsShownTop"
    .end annotation
.end field

.field private special:Z
    .annotation runtime Ldef/zt;
        value = "IsSpecial"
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

    .line 76
    new-instance v0, Lcom/mimikko/wallpaper/beans/WallpaperCategory$1;

    invoke-direct {v0}, Lcom/mimikko/wallpaper/beans/WallpaperCategory$1;-><init>()V

    sput-object v0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->id:Ljava/lang/String;

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->url:Ljava/lang/String;

    .line 49
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->name:Ljava/lang/String;

    .line 50
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->index:I

    .line 51
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->blocked:Z

    .line 52
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iput-boolean v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->special:Z

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    :cond_2
    iput-boolean v1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->shownTop:Z

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->tags:[Ljava/lang/String;

    .line 55
    sget-object v0, Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->collections:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getCollections()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper;",
            ">;"
        }
    .end annotation

    .line 161
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->collections:Ljava/util/List;

    return-object v0
.end method

.method public getCreationTime()Ljava/util/Date;
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->creationTime:Ljava/util/Date;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getIndex()I
    .locals 1

    .line 113
    iget v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->index:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getTags()[Ljava/lang/String;
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->tags:[Ljava/lang/String;

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->url:Ljava/lang/String;

    return-object v0
.end method

.method public isBlocked()Z
    .locals 1

    .line 121
    iget-boolean v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->blocked:Z

    return v0
.end method

.method public isShownTop()Z
    .locals 1

    .line 137
    iget-boolean v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->shownTop:Z

    return v0
.end method

.method public isSpecial()Z
    .locals 1

    .line 129
    iget-boolean v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->special:Z

    return v0
.end method

.method public setBlocked(Z)V
    .locals 0

    .line 125
    iput-boolean p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->blocked:Z

    return-void
.end method

.method public setCollections(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper;",
            ">;)V"
        }
    .end annotation

    .line 165
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->collections:Ljava/util/List;

    return-void
.end method

.method public setCreationTime(Ljava/util/Date;)V
    .locals 0

    .line 149
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->creationTime:Ljava/util/Date;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->id:Ljava/lang/String;

    return-void
.end method

.method public setIndex(I)V
    .locals 0

    .line 117
    iput p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->index:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->name:Ljava/lang/String;

    return-void
.end method

.method public setShownTop(Z)V
    .locals 0

    .line 141
    iput-boolean p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->shownTop:Z

    return-void
.end method

.method public setSpecial(Z)V
    .locals 0

    .line 133
    iput-boolean p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->special:Z

    return-void
.end method

.method public setTags([Ljava/lang/String;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->tags:[Ljava/lang/String;

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->url:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 60
    iget-object p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 61
    iget-object p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->url:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 62
    iget-object p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 63
    iget p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->index:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 64
    iget-boolean p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->blocked:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 65
    iget-boolean p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->special:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 66
    iget-boolean p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->shownTop:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 67
    iget-object p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->tags:[Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 68
    iget-object p2, p0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->collections:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    return-void
.end method
