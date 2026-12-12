.class Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter$1;
.super Lcom/chad/library/adapter/base/util/MultiTypeDelegate;
.source "WallpaperMainAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/util/MultiTypeDelegate<",
        "Lcom/mimikko/wallpaper/beans/WallpaperLibItem;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dxI:Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;


# direct methods
.method constructor <init>(Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter$1;->dxI:Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter;

    invoke-direct {p0}, Lcom/chad/library/adapter/base/util/MultiTypeDelegate;-><init>()V

    return-void
.end method


# virtual methods
.method protected e(Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)I
    .locals 0

    .line 33
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;->getType()Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperLibItem$Type;->ordinal()I

    move-result p1

    return p1
.end method

.method protected synthetic getItemType(Ljava/lang/Object;)I
    .locals 0

    .line 30
    check-cast p1, Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/adapters/WallpaperMainAdapter$1;->e(Lcom/mimikko/wallpaper/beans/WallpaperLibItem;)I

    move-result p1

    return p1
.end method
