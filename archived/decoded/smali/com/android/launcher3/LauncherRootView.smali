.class public Lcom/android/launcher3/LauncherRootView;
.super Lcom/android/launcher3/InsettableFrameLayout;
.source "LauncherRootView.java"


# instance fields
.field private final DA:Landroid/graphics/Paint;

.field private DB:Z
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private DC:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private DD:I
    .annotation runtime Landroid/view/ViewDebug$ExportedProperty;
        category = "launcher"
    .end annotation
.end field

.field private DE:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/InsettableFrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 32
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/android/launcher3/LauncherRootView;->DA:Landroid/graphics/Paint;

    .line 33
    iget-object p1, p0, Lcom/android/launcher3/LauncherRootView;->DA:Landroid/graphics/Paint;

    const/high16 p2, -0x1000000

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 34
    iget-object p1, p0, Lcom/android/launcher3/LauncherRootView;->DA:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 87
    invoke-super {p0, p1}, Lcom/android/launcher3/InsettableFrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 90
    iget-boolean v0, p0, Lcom/android/launcher3/LauncherRootView;->DB:Z

    if-eqz v0, :cond_1

    .line 91
    iget v0, p0, Lcom/android/launcher3/LauncherRootView;->DD:I

    if-lez v0, :cond_0

    .line 92
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherRootView;->getWidth()I

    move-result v0

    .line 93
    iget v1, p0, Lcom/android/launcher3/LauncherRootView;->DD:I

    sub-int v1, v0, v1

    int-to-float v3, v1

    const/4 v4, 0x0

    int-to-float v5, v0

    invoke-virtual {p0}, Lcom/android/launcher3/LauncherRootView;->getHeight()I

    move-result v0

    int-to-float v6, v0

    iget-object v7, p0, Lcom/android/launcher3/LauncherRootView;->DA:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 95
    :cond_0
    iget v0, p0, Lcom/android/launcher3/LauncherRootView;->DC:I

    if-lez v0, :cond_1

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 96
    iget v0, p0, Lcom/android/launcher3/LauncherRootView;->DC:I

    int-to-float v4, v0

    invoke-virtual {p0}, Lcom/android/launcher3/LauncherRootView;->getHeight()I

    move-result v0

    int-to-float v5, v0

    iget-object v6, p0, Lcom/android/launcher3/LauncherRootView;->DA:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_1
    return-void
.end method

.method protected fitSystemWindows(Landroid/graphics/Rect;)Z
    .locals 5
    .annotation build Landroid/annotation/TargetApi;
        value = 0x17
    .end annotation

    .line 50
    iget v0, p1, Landroid/graphics/Rect;->right:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gtz v0, :cond_0

    iget v0, p1, Landroid/graphics/Rect;->left:I

    if-lez v0, :cond_1

    :cond_0
    sget-boolean v0, Lcom/android/launcher3/bf;->Jt:Z

    if-eqz v0, :cond_2

    .line 52
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherRootView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v3, Landroid/app/ActivityManager;

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    invoke-virtual {v0}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    :goto_1
    iput-boolean v0, p0, Lcom/android/launcher3/LauncherRootView;->DB:Z

    .line 53
    iget-boolean v0, p0, Lcom/android/launcher3/LauncherRootView;->DB:Z

    if-eqz v0, :cond_3

    .line 54
    iget v0, p1, Landroid/graphics/Rect;->left:I

    iput v0, p0, Lcom/android/launcher3/LauncherRootView;->DC:I

    .line 55
    iget v0, p1, Landroid/graphics/Rect;->right:I

    iput v0, p0, Lcom/android/launcher3/LauncherRootView;->DD:I

    .line 56
    new-instance v0, Landroid/graphics/Rect;

    iget v3, p1, Landroid/graphics/Rect;->top:I

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    invoke-direct {v0, v2, v3, v2, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    move-object p1, v0

    goto :goto_2

    .line 58
    :cond_3
    iput v2, p0, Lcom/android/launcher3/LauncherRootView;->DD:I

    iput v2, p0, Lcom/android/launcher3/LauncherRootView;->DC:I

    .line 60
    :goto_2
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherRootView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->gX()Lcom/android/launcher3/util/aa;

    move-result-object v0

    const/4 v3, 0x3

    iget-boolean v4, p0, Lcom/android/launcher3/LauncherRootView;->DB:Z

    if-eqz v4, :cond_4

    const/4 v2, 0x2

    :cond_4
    invoke-virtual {v0, v3, v2}, Lcom/android/launcher3/util/aa;->X(II)V

    .line 63
    iget-object v0, p0, Lcom/android/launcher3/LauncherRootView;->wg:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v1

    .line 64
    invoke-virtual {p0, p1}, Lcom/android/launcher3/LauncherRootView;->setInsets(Landroid/graphics/Rect;)V

    .line 66
    iget-object v2, p0, Lcom/android/launcher3/LauncherRootView;->DE:Landroid/view/View;

    if-eqz v2, :cond_6

    .line 68
    iget-object v2, p0, Lcom/android/launcher3/LauncherRootView;->DE:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 69
    iget v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v4, p0, Lcom/android/launcher3/LauncherRootView;->DC:I

    if-ne v3, v4, :cond_5

    iget v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iget v4, p0, Lcom/android/launcher3/LauncherRootView;->DD:I

    if-eq v3, v4, :cond_6

    .line 70
    :cond_5
    iget v3, p0, Lcom/android/launcher3/LauncherRootView;->DC:I

    iput v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 71
    iget v3, p0, Lcom/android/launcher3/LauncherRootView;->DD:I

    iput v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 72
    iget-object v3, p0, Lcom/android/launcher3/LauncherRootView;->DE:Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_6
    if-eqz v0, :cond_7

    .line 78
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherRootView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    .line 79
    invoke-virtual {v0, p1}, Lcom/android/launcher3/Launcher;->f(Landroid/graphics/Rect;)V

    :cond_7
    return v1
.end method

.method protected onFinishInflate()V
    .locals 1

    .line 39
    invoke-virtual {p0}, Lcom/android/launcher3/LauncherRootView;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    .line 42
    invoke-virtual {p0, v0}, Lcom/android/launcher3/LauncherRootView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/LauncherRootView;->DE:Landroid/view/View;

    .line 44
    :cond_0
    invoke-super {p0}, Lcom/android/launcher3/InsettableFrameLayout;->onFinishInflate()V

    return-void
.end method
