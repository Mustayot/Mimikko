.class public final synthetic Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$xWlSy4lDAYW_WbBTXXk1Wa7u-ac;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/jr;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$xWlSy4lDAYW_WbBTXXk1Wa7u-ac;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$xWlSy4lDAYW_WbBTXXk1Wa7u-ac;

    invoke-direct {v0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$xWlSy4lDAYW_WbBTXXk1Wa7u-ac;-><init>()V

    sput-object v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$xWlSy4lDAYW_WbBTXXk1Wa7u-ac;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$1$xWlSy4lDAYW_WbBTXXk1Wa7u-ac;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    check-cast p1, Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper;

    invoke-static {p1}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$1;->lambda$xWlSy4lDAYW_WbBTXXk1Wa7u-ac(Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper;)Z

    move-result p1

    return p1
.end method
