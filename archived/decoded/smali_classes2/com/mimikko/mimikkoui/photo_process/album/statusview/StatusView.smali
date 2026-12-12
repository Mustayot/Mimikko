.class public Lcom/mimikko/mimikkoui/photo_process/album/statusview/StatusView;
.super Landroid/view/View;
.source "StatusView.java"


# static fields
.field private static cEL:Z = false

.field private static cEO:I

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

    .line 68
    invoke-direct {p0, p1, v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/StatusView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 72
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/StatusView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 76
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 78
    invoke-static {p0}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/StatusView;->bO(Landroid/view/View;)V

    .line 80
    sget-object p3, Ldef/bbg$p;->StatusView:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 81
    sget p2, Ldef/bbg$p;->StatusView_fitsView:I

    const/4 p3, -0x1

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    .line 82
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    if-eq p2, p3, :cond_0

    .line 85
    invoke-static {p0}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/StatusView;->bP(Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    .line 86
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 88
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x15

    if-ge p2, p3, :cond_0

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0xe

    if-le p2, p3, :cond_0

    const/4 p2, 0x1

    .line 91
    invoke-virtual {p1, p2}, Landroid/view/View;->setFitsSystemWindows(Z)V

    :cond_0
    return-void
.end method

.method private static bO(Landroid/view/View;)V
    .locals 3

    .line 40
    sget-boolean v0, Lcom/mimikko/mimikkoui/photo_process/album/statusview/StatusView;->cEL:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 41
    sput-boolean v0, Lcom/mimikko/mimikkoui/photo_process/album/statusview/StatusView;->cEL:Z

    .line 43
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 44
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    sput v1, Lcom/mimikko/mimikkoui/photo_process/album/statusview/StatusView;->clB:I

    :try_start_0
    const-string v1, "com.android.internal.R$dimen"

    .line 47
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "status_bar_height"

    .line 48
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 49
    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 50
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sput v0, Lcom/mimikko/mimikkoui/photo_process/album/statusview/StatusView;->cEO:I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 52
    :catch_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 53
    invoke-static {p0}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/StatusView;->bP(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    .line 54
    invoke-virtual {p0, v0}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 55
    iget p0, v0, Landroid/graphics/Rect;->top:I

    sput p0, Lcom/mimikko/mimikkoui/photo_process/album/statusview/StatusView;->cEO:I

    :goto_0
    return-void
.end method

.method private static bP(Landroid/view/View;)Landroid/view/View;
    .locals 1

    .line 60
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 62
    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/StatusView;->bP(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_0
    return-object p0
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 0

    .line 97
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x15

    if-lt p1, p2, :cond_0

    .line 98
    sget p1, Lcom/mimikko/mimikkoui/photo_process/album/statusview/StatusView;->clB:I

    sget p2, Lcom/mimikko/mimikkoui/photo_process/album/statusview/StatusView;->cEO:I

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/StatusView;->setMeasuredDimension(II)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 100
    invoke-virtual {p0, p1, p1}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/StatusView;->setMeasuredDimension(II)V

    const/16 p1, 0x8

    .line 101
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/statusview/StatusView;->setVisibility(I)V

    :goto_0
    return-void
.end method
