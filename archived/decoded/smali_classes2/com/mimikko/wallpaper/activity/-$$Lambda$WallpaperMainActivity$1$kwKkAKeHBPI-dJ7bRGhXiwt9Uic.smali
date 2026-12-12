.class public final synthetic Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$kwKkAKeHBPI-dJ7bRGhXiwt9Uic;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/Comparator;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$kwKkAKeHBPI-dJ7bRGhXiwt9Uic;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$kwKkAKeHBPI-dJ7bRGhXiwt9Uic;

    invoke-direct {v0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$kwKkAKeHBPI-dJ7bRGhXiwt9Uic;-><init>()V

    sput-object v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$kwKkAKeHBPI-dJ7bRGhXiwt9Uic;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$kwKkAKeHBPI-dJ7bRGhXiwt9Uic;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Lcom/mimikko/wallpaper/beans/WallpaperCollection;

    check-cast p2, Lcom/mimikko/wallpaper/beans/WallpaperCollection;

    invoke-static {p1, p2}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->lambda$kwKkAKeHBPI-dJ7bRGhXiwt9Uic(Lcom/mimikko/wallpaper/beans/WallpaperCollection;Lcom/mimikko/wallpaper/beans/WallpaperCollection;)I

    move-result p1

    return p1
.end method
