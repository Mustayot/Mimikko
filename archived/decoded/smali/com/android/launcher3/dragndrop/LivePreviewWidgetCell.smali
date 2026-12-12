.class public Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;
.super Lcom/android/launcher3/widget/WidgetCell;
.source "LivePreviewWidgetCell.java"


# instance fields
.field private WN:Landroid/widget/RemoteViews;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 24
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 28
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/widget/WidgetCell;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public static a(Lcom/android/launcher3/BaseActivity;Landroid/widget/RemoteViews;Lcom/android/launcher3/LauncherAppWidgetProviderInfo;I[I)Landroid/graphics/Bitmap;
    .locals 3

    .line 61
    invoke-virtual {p0}, Lcom/android/launcher3/BaseActivity;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    .line 62
    iget v1, v0, Lcom/android/launcher3/k;->vC:I

    iget v2, p2, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->spanX:I

    mul-int v1, v1, v2

    .line 63
    iget v0, v0, Lcom/android/launcher3/k;->vD:I

    iget p2, p2, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->spanY:I

    mul-int v0, v0, p2

    const/4 p2, 0x0

    .line 67
    :try_start_0
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p0, v2}, Landroid/widget/RemoteViews;->apply(Landroid/content/Context;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    const/high16 p1, 0x40000000    # 2.0f

    .line 68
    invoke-static {v1, p1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 69
    invoke-static {v0, p1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 68
    invoke-virtual {p0, v1, p1}, Landroid/view/View;->measure(II)V

    .line 71
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    .line 72
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    const/4 v1, 0x0

    .line 73
    invoke-virtual {p0, v1, v1, p1, v0}, Landroid/view/View;->layout(IIII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 78
    aput p1, p4, v1

    if-le p1, p3, :cond_0

    int-to-float p4, p3

    int-to-float p1, p1

    div-float/2addr p4, p1

    int-to-float p1, v0

    mul-float p1, p1, p4

    float-to-int v0, p1

    move p1, p3

    goto :goto_0

    :cond_0
    const/high16 p4, 0x3f800000    # 1.0f

    .line 91
    :goto_0
    sget-object p3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, v0, p3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 92
    new-instance p3, Landroid/graphics/Canvas;

    invoke-direct {p3, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 93
    invoke-virtual {p3, p4, p4}, Landroid/graphics/Canvas;->scale(FF)V

    .line 94
    invoke-virtual {p0, p3}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 95
    invoke-virtual {p3, p2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    return-object p1

    :catch_0
    return-object p2
.end method


# virtual methods
.method public pF()V
    .locals 5

    .line 41
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->WN:Landroid/widget/RemoteViews;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->aoT:Landroid/os/CancellationSignal;

    if-nez v0, :cond_0

    .line 42
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->JX:Lcom/android/launcher3/BaseActivity;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->WN:Landroid/widget/RemoteViews;

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->aoR:Lcom/android/launcher3/model/p;

    iget-object v2, v2, Lcom/android/launcher3/model/p;->afg:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    iget v3, p0, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->aoM:I

    const/4 v4, 0x1

    new-array v4, v4, [I

    invoke-static {v0, v1, v2, v3, v4}, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->a(Lcom/android/launcher3/BaseActivity;Landroid/widget/RemoteViews;Lcom/android/launcher3/LauncherAppWidgetProviderInfo;I[I)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 45
    invoke-virtual {p0, v0}, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->j(Landroid/graphics/Bitmap;)V

    return-void

    .line 49
    :cond_0
    invoke-super {p0}, Lcom/android/launcher3/widget/WidgetCell;->pF()V

    return-void
.end method

.method public setPreview(Landroid/widget/RemoteViews;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/LivePreviewWidgetCell;->WN:Landroid/widget/RemoteViews;

    return-void
.end method
