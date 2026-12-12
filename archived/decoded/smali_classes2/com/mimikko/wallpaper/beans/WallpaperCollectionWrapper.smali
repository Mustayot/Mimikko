.class public Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper;
.super Ljava/lang/Object;
.source "WallpaperCollectionWrapper.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private collection:Lcom/mimikko/wallpaper/beans/WallpaperCollection;
    .annotation runtime Ldef/zt;
        value = "WallpaperCollection"
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    new-instance v0, Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper$1;

    invoke-direct {v0}, Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper$1;-><init>()V

    sput-object v0, Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    const-class v0, Lcom/mimikko/wallpaper/beans/WallpaperCollection;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/mimikko/wallpaper/beans/WallpaperCollection;

    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper;->collection:Lcom/mimikko/wallpaper/beans/WallpaperCollection;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getCollection()Lcom/mimikko/wallpaper/beans/WallpaperCollection;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper;->collection:Lcom/mimikko/wallpaper/beans/WallpaperCollection;

    return-object v0
.end method

.method public setCollection(Lcom/mimikko/wallpaper/beans/WallpaperCollection;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper;->collection:Lcom/mimikko/wallpaper/beans/WallpaperCollection;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper;->collection:Lcom/mimikko/wallpaper/beans/WallpaperCollection;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method
