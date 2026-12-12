.class public final synthetic Lcom/mimikko/wallpaper/activity/-$$Lambda$0ZvsVikZvrl045pu-FQigUstDsQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/is;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$0ZvsVikZvrl045pu-FQigUstDsQ;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$0ZvsVikZvrl045pu-FQigUstDsQ;

    invoke-direct {v0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$0ZvsVikZvrl045pu-FQigUstDsQ;-><init>()V

    sput-object v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$0ZvsVikZvrl045pu-FQigUstDsQ;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$0ZvsVikZvrl045pu-FQigUstDsQ;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper;

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/WallpaperCollectionWrapper;->getCollection()Lcom/mimikko/wallpaper/beans/WallpaperCollection;

    move-result-object p1

    return-object p1
.end method
