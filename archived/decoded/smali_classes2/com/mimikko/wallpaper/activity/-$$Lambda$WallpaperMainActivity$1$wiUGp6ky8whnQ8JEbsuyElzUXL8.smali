.class public final synthetic Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$wiUGp6ky8whnQ8JEbsuyElzUXL8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/is;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$wiUGp6ky8whnQ8JEbsuyElzUXL8;->f$0:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$wiUGp6ky8whnQ8JEbsuyElzUXL8;->f$0:Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;

    check-cast p1, Lcom/mimikko/wallpaper/beans/WallpaperCategory;

    invoke-static {v0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->lambda$wiUGp6ky8whnQ8JEbsuyElzUXL8(Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;Lcom/mimikko/wallpaper/beans/WallpaperCategory;)Lcom/mimikko/wallpaper/beans/WallpaperLibItem;

    move-result-object p1

    return-object p1
.end method
