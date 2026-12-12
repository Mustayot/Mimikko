.class public final synthetic Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$2$pUDXtZ7nLi1mcD_XOfbB7qagG4o;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/is;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$2$pUDXtZ7nLi1mcD_XOfbB7qagG4o;->f$0:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$2$pUDXtZ7nLi1mcD_XOfbB7qagG4o;->f$0:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;

    check-cast p1, Lcom/mimikko/wallpaper/beans/WallpaperCollection;

    invoke-static {v0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->lambda$pUDXtZ7nLi1mcD_XOfbB7qagG4o(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;Lcom/mimikko/wallpaper/beans/WallpaperCollection;)Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    move-result-object p1

    return-object p1
.end method
