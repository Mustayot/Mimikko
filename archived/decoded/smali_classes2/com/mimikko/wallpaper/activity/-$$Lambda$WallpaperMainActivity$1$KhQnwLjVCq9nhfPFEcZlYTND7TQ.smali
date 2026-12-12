.class public final synthetic Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$KhQnwLjVCq9nhfPFEcZlYTND7TQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/Comparator;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$KhQnwLjVCq9nhfPFEcZlYTND7TQ;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$KhQnwLjVCq9nhfPFEcZlYTND7TQ;

    invoke-direct {v0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$KhQnwLjVCq9nhfPFEcZlYTND7TQ;-><init>()V

    sput-object v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$KhQnwLjVCq9nhfPFEcZlYTND7TQ;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$KhQnwLjVCq9nhfPFEcZlYTND7TQ;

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

    check-cast p1, Lcom/mimikko/wallpaper/beans/WallpaperCategory;

    check-cast p2, Lcom/mimikko/wallpaper/beans/WallpaperCategory;

    invoke-static {p1, p2}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->lambda$KhQnwLjVCq9nhfPFEcZlYTND7TQ(Lcom/mimikko/wallpaper/beans/WallpaperCategory;Lcom/mimikko/wallpaper/beans/WallpaperCategory;)I

    move-result p1

    return p1
.end method
