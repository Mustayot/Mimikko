.class public final synthetic Lcom/mimikko/wallpaper/activity/-$$Lambda$Z1YNPFTMDKRoQGpO73bhD7Q511Y;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/jr;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$Z1YNPFTMDKRoQGpO73bhD7Q511Y;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$Z1YNPFTMDKRoQGpO73bhD7Q511Y;

    invoke-direct {v0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$Z1YNPFTMDKRoQGpO73bhD7Q511Y;-><init>()V

    sput-object v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$Z1YNPFTMDKRoQGpO73bhD7Q511Y;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$Z1YNPFTMDKRoQGpO73bhD7Q511Y;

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

    check-cast p1, Lcom/mimikko/wallpaper/beans/WallpaperCategory;

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCategory;->isShownTop()Z

    move-result p1

    return p1
.end method
