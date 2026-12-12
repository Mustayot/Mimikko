.class final Lcom/mimikko/wallpaper/beans/WallpaperCategory$1;
.super Ljava/lang/Object;
.source "WallpaperCategory.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/wallpaper/beans/WallpaperCategory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/mimikko/wallpaper/beans/WallpaperCategory;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/mimikko/wallpaper/beans/WallpaperCategory;
    .locals 1

    .line 79
    new-instance v0, Lcom/mimikko/wallpaper/beans/WallpaperCategory;

    invoke-direct {v0, p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 76
    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory$1;->createFromParcel(Landroid/os/Parcel;)Lcom/mimikko/wallpaper/beans/WallpaperCategory;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/mimikko/wallpaper/beans/WallpaperCategory;
    .locals 0

    .line 84
    new-array p1, p1, [Lcom/mimikko/wallpaper/beans/WallpaperCategory;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 76
    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory$1;->newArray(I)[Lcom/mimikko/wallpaper/beans/WallpaperCategory;

    move-result-object p1

    return-object p1
.end method
