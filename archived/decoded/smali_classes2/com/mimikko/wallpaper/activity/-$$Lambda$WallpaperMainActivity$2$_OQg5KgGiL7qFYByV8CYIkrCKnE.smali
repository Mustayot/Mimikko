.class public final synthetic Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$2$_OQg5KgGiL7qFYByV8CYIkrCKnE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/Comparator;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$2$_OQg5KgGiL7qFYByV8CYIkrCKnE;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$2$_OQg5KgGiL7qFYByV8CYIkrCKnE;

    invoke-direct {v0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$2$_OQg5KgGiL7qFYByV8CYIkrCKnE;-><init>()V

    sput-object v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$2$_OQg5KgGiL7qFYByV8CYIkrCKnE;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperMainActivity$2$_OQg5KgGiL7qFYByV8CYIkrCKnE;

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

    invoke-static {p1, p2}, Lcom/mimikko/wallpaper/activity/WallpaperMainActivity$2;->lambda$_OQg5KgGiL7qFYByV8CYIkrCKnE(Lcom/mimikko/wallpaper/beans/WallpaperCollection;Lcom/mimikko/wallpaper/beans/WallpaperCollection;)I

    move-result p1

    return p1
.end method
