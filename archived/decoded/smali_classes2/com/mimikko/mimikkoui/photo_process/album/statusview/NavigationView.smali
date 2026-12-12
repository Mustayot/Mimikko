.class public Lcom/mimikko/mimikkoui/photo_process/album/statusview/NavigationView;
.super Landroid/view/View;
.source "NavigationView.java"


# static fields
.field private static cEL:Z = false

.field private static cEM:I

.field private static clB:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 79
    invoke-direct {p0, p1, v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/NavigationView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 83
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/NavigationView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 87
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 89
    invoke-static {p0}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/NavigationView;->bO(Landroid/view/View;)V

    .line 91
    sget-object p3, Ldef/bbg$p;->StatusView:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 92
    sget p2, Ldef/bbg$p;->StatusView_fitsView:I

    const/4 p3, -0x1

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    .line 93
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    if-eq p2, p3, :cond_0

    .line 96
    invoke-static {p0}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/NavigationView;->bP(Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    .line 97
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 99
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x15

    if-ge p2, p3, :cond_0

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0xe

    if-le p2, p3, :cond_0

    const/4 p2, 0x1

    .line 102
    invoke-virtual {p1, p2}, Landroid/view/View;->setFitsSystemWindows(Z)V

    :cond_0
    return-void
.end method

.method private static b(Landroid/view/Display;)I
    .locals 2

    .line 62
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xd

    if-lt v0, v1, :cond_0

    .line 63
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 64
    invoke-virtual {p0, v0}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 65
    iget p0, v0, Landroid/graphics/Point;->y:I

    return p0

    .line 67
    :cond_0
    invoke-virtual {p0}, Landroid/view/Display;->getHeight()I

    move-result p0

    return p0
.end method

.method private static bO(Landroid/view/View;)V
    .locals 7

    .line 43
    sget-boolean v0, Lcom/mimikko/mimikkoui/photo_process/album/statusview/NavigationView;->cEL:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 44
    sput-boolean v0, Lcom/mimikko/mimikkoui/photo_process/album/statusview/NavigationView;->cEL:Z

    .line 46
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 47
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    sput v1, Lcom/mimikko/mimikkoui/photo_process/album/statusview/NavigationView;->clB:I

    const-string v1, "window"

    .line 49
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 50
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    .line 51
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 53
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getRealMetrics"

    .line 54
    new-array v4, v0, [Ljava/lang/Class;

    const-class v5, Landroid/util/DisplayMetrics;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 55
    new-array v0, v0, [Ljava/lang/Object;

    aput-object v1, v0, v6

    invoke-virtual {v2, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    iget v0, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {p0}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/NavigationView;->b(Landroid/view/Display;)I

    move-result p0

    sub-int/2addr v0, p0

    sput v0, Lcom/mimikko/mimikkoui/photo_process/album/statusview/NavigationView;->cEM:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static bP(Landroid/view/View;)Landroid/view/View;
    .locals 1

    .line 71
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 73
    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/NavigationView;->bP(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_0
    return-object p0
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 0

    .line 108
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x15

    if-lt p1, p2, :cond_0

    .line 109
    sget p1, Lcom/mimikko/mimikkoui/photo_process/album/statusview/NavigationView;->clB:I

    sget p2, Lcom/mimikko/mimikkoui/photo_process/album/statusview/NavigationView;->cEM:I

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/NavigationView;->setMeasuredDimension(II)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 111
    invoke-virtual {p0, p1, p1}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/NavigationView;->setMeasuredDimension(II)V

    const/16 p1, 0x8

    .line 112
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/NavigationView;->setVisibility(I)V

    :goto_0
    return-void
.end method
