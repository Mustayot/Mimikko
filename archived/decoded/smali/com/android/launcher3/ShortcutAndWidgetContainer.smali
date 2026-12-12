.class public Lcom/android/launcher3/ShortcutAndWidgetContainer;
.super Landroid/view/ViewGroup;
.source "ShortcutAndWidgetContainer.java"


# static fields
.field static final TAG:Ljava/lang/String; = "ShortcutAndWidgetContainer"


# instance fields
.field private final In:[I

.field private final Io:Landroid/app/WallpaperManager;

.field private Ip:Z

.field private pD:Lcom/android/launcher3/Launcher;

.field private final sY:I

.field private sj:I

.field private sk:I

.field private sn:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1

    .line 47
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x2

    .line 33
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->In:[I

    const/4 v0, 0x0

    .line 44
    iput-boolean v0, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->Ip:Z

    .line 48
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->pD:Lcom/android/launcher3/Launcher;

    .line 49
    invoke-static {p1}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->Io:Landroid/app/WallpaperManager;

    .line 50
    iput p2, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->sY:I

    return-void
.end method


# virtual methods
.method public A(Landroid/view/View;)V
    .locals 8

    .line 111
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 113
    iget-boolean v1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->tV:Z

    const/4 v2, 0x0

    if-nez v1, :cond_3

    .line 114
    iget-object v1, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v1

    .line 118
    instance-of v3, p1, Lcom/android/launcher3/LauncherAppWidgetHostView;

    if-nez v3, :cond_2

    instance-of v3, p1, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/MimikkoSpecAppWidgetHostView;

    if-eqz v3, :cond_0

    goto :goto_1

    .line 123
    :cond_0
    iget v3, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->sj:I

    iget v4, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->sk:I

    invoke-virtual {p0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->mq()Z

    move-result v5

    iget v6, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->sn:I

    invoke-virtual {v0, v3, v4, v5, v6}, Lcom/android/launcher3/CellLayout$LayoutParams;->a(IIZI)V

    .line 125
    invoke-virtual {p0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getCellContentHeight()I

    move-result v3

    const/4 v4, 0x0

    .line 126
    iget v5, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->height:I

    sub-int/2addr v5, v3

    int-to-float v3, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v3, v5

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    float-to-int v3, v3

    .line 127
    iget v4, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->sY:I

    if-nez v4, :cond_1

    iget v1, v1, Lcom/android/launcher3/k;->vE:I

    goto :goto_0

    :cond_1
    iget v1, v1, Lcom/android/launcher3/k;->vo:I

    int-to-float v1, v1

    div-float/2addr v1, v5

    float-to-int v1, v1

    .line 130
    :goto_0
    invoke-virtual {p1, v1, v3, v1, v2}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_2

    .line 119
    :cond_2
    :goto_1
    iget v2, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->sj:I

    iget v3, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->sk:I

    invoke-virtual {p0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->mq()Z

    move-result v4

    iget v5, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->sn:I

    iget-object v6, v1, Lcom/android/launcher3/k;->we:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->x:F

    iget-object v1, v1, Lcom/android/launcher3/k;->we:Landroid/graphics/PointF;

    iget v7, v1, Landroid/graphics/PointF;->y:F

    move-object v1, v0

    invoke-virtual/range {v1 .. v7}, Lcom/android/launcher3/CellLayout$LayoutParams;->a(IIZIFF)V

    goto :goto_2

    .line 134
    :cond_3
    iput v2, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->x:I

    .line 135
    iput v2, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->y:I

    .line 136
    invoke-virtual {p0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getMeasuredWidth()I

    move-result v1

    iput v1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->width:I

    .line 137
    invoke-virtual {p0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getMeasuredHeight()I

    move-result v1

    iput v1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->height:I

    .line 139
    :goto_2
    iget v1, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->width:I

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 140
    iget v0, v0, Lcom/android/launcher3/CellLayout$LayoutParams;->height:I

    invoke-static {v0, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 141
    invoke-virtual {p1, v1, v0}, Landroid/view/View;->measure(II)V

    return-void
.end method

.method public cancelLongPress()V
    .locals 3

    .line 204
    invoke-super {p0}, Landroid/view/ViewGroup;->cancelLongPress()V

    .line 207
    invoke-virtual {p0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 209
    invoke-virtual {p0, v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 210
    invoke-virtual {v2}, Landroid/view/View;->cancelLongPress()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getCellContentHeight()I
    .locals 3

    .line 106
    invoke-virtual {p0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getMeasuredHeight()I

    move-result v0

    iget-object v1, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->pD:Lcom/android/launcher3/Launcher;

    .line 107
    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v1

    iget v2, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->sY:I

    invoke-virtual {v1, v2}, Lcom/android/launcher3/k;->S(I)I

    move-result v1

    .line 106
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method public i(II)Landroid/view/View;
    .locals 6

    .line 60
    invoke-virtual {p0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 62
    invoke-virtual {p0, v1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 63
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 65
    iget v4, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    if-gt v4, p1, :cond_0

    iget v4, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tN:I

    iget v5, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tS:I

    add-int/2addr v4, v5

    if-ge p1, v4, :cond_0

    iget v4, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    if-gt v4, p2, :cond_0

    iget v4, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tO:I

    iget v3, v3, Lcom/android/launcher3/CellLayout$LayoutParams;->tT:I

    add-int/2addr v4, v3

    if-ge p2, v4, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public mq()Z
    .locals 1

    .line 145
    iget-boolean v0, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->Ip:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/bf;->b(Landroid/content/res/Resources;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected onLayout(ZIIII)V
    .locals 9

    .line 150
    invoke-virtual {p0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result p1

    const/4 p2, 0x0

    const/4 p3, 0x0

    :goto_0
    if-ge p3, p1, :cond_2

    .line 152
    invoke-virtual {p0, p3}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object p4

    .line 153
    invoke-virtual {p4}, Landroid/view/View;->getVisibility()I

    move-result p5

    const/16 v0, 0x8

    if-eq p5, v0, :cond_1

    .line 154
    invoke-virtual {p4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p5

    check-cast p5, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 156
    instance-of v0, p4, Lcom/android/launcher3/LauncherAppWidgetHostView;

    if-eqz v0, :cond_0

    .line 157
    move-object v0, p4

    check-cast v0, Lcom/android/launcher3/LauncherAppWidgetHostView;

    .line 160
    iget-object v1, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v1

    .line 161
    iget-object v2, v1, Lcom/android/launcher3/k;->we:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    .line 162
    iget-object v1, v1, Lcom/android/launcher3/k;->we:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    .line 164
    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-virtual {v0, v3}, Lcom/android/launcher3/LauncherAppWidgetHostView;->setScaleToFit(F)V

    .line 165
    iget v3, p5, Lcom/android/launcher3/CellLayout$LayoutParams;->width:I

    int-to-float v3, v3

    iget v4, p5, Lcom/android/launcher3/CellLayout$LayoutParams;->width:I

    int-to-float v4, v4

    mul-float v4, v4, v2

    sub-float/2addr v3, v4

    neg-float v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget v4, p5, Lcom/android/launcher3/CellLayout$LayoutParams;->height:I

    int-to-float v4, v4

    iget v5, p5, Lcom/android/launcher3/CellLayout$LayoutParams;->height:I

    int-to-float v5, v5

    mul-float v5, v5, v1

    sub-float/2addr v4, v5

    neg-float v1, v4

    div-float/2addr v1, v3

    invoke-virtual {v0, v2, v1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->setTranslationForCentering(FF)V

    .line 169
    :cond_0
    iget v0, p5, Lcom/android/launcher3/CellLayout$LayoutParams;->x:I

    .line 170
    iget v1, p5, Lcom/android/launcher3/CellLayout$LayoutParams;->y:I

    .line 171
    iget v2, p5, Lcom/android/launcher3/CellLayout$LayoutParams;->width:I

    add-int/2addr v2, v0

    iget v3, p5, Lcom/android/launcher3/CellLayout$LayoutParams;->height:I

    add-int/2addr v3, v1

    invoke-virtual {p4, v0, v1, v2, v3}, Landroid/view/View;->layout(IIII)V

    .line 173
    iget-boolean p4, p5, Lcom/android/launcher3/CellLayout$LayoutParams;->tX:Z

    if-eqz p4, :cond_1

    .line 174
    iput-boolean p2, p5, Lcom/android/launcher3/CellLayout$LayoutParams;->tX:Z

    .line 176
    iget-object p4, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->In:[I

    .line 177
    invoke-virtual {p0, p4}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getLocationOnScreen([I)V

    .line 178
    iget-object v2, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->Io:Landroid/app/WallpaperManager;

    invoke-virtual {p0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getWindowToken()Landroid/os/IBinder;

    move-result-object v3

    const-string v4, "android.home.drop"

    aget v5, p4, p2

    add-int/2addr v5, v0

    iget v0, p5, Lcom/android/launcher3/CellLayout$LayoutParams;->width:I

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v5, v0

    const/4 v0, 0x1

    aget p4, p4, v0

    add-int/2addr p4, v1

    iget p5, p5, Lcom/android/launcher3/CellLayout$LayoutParams;->height:I

    div-int/lit8 p5, p5, 0x2

    add-int v6, p4, p5

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v2 .. v8}, Landroid/app/WallpaperManager;->sendWallpaperCommand(Landroid/os/IBinder;Ljava/lang/String;IIILandroid/os/Bundle;)V

    :cond_1
    add-int/lit8 p3, p3, 0x1

    goto/16 :goto_0

    :cond_2
    return-void
.end method

.method protected onMeasure(II)V
    .locals 3

    .line 75
    invoke-virtual {p0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildCount()I

    move-result v0

    .line 77
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 78
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 79
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->setMeasuredDimension(II)V

    const/4 p1, 0x0

    :goto_0
    if-ge p1, v0, :cond_1

    .line 82
    invoke-virtual {p0, p1}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    .line 83
    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-eq v1, v2, :cond_0

    .line 84
    invoke-virtual {p0, p2}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->A(Landroid/view/View;)V

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public requestChildFocus(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 194
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->requestChildFocus(Landroid/view/View;Landroid/view/View;)V

    if-eqz p1, :cond_0

    .line 196
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    .line 197
    invoke-virtual {p1, p2}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 198
    invoke-virtual {p0, p2}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->requestRectangleOnScreen(Landroid/graphics/Rect;)Z

    :cond_0
    return-void
.end method

.method public setCellDimensions(IIII)V
    .locals 0

    .line 54
    iput p1, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->sj:I

    .line 55
    iput p2, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->sk:I

    .line 56
    iput p3, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->sn:I

    return-void
.end method

.method public setInvertIfRtl(Z)V
    .locals 0

    .line 102
    iput-boolean p1, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->Ip:Z

    return-void
.end method

.method public setupLp(Landroid/view/View;)V
    .locals 8

    .line 90
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/android/launcher3/CellLayout$LayoutParams;

    .line 91
    instance-of p1, p1, Lcom/android/launcher3/LauncherAppWidgetHostView;

    if-eqz p1, :cond_0

    .line 92
    iget-object p1, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object p1

    .line 93
    iget v2, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->sj:I

    iget v3, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->sk:I

    invoke-virtual {p0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->mq()Z

    move-result v4

    iget v5, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->sn:I

    iget-object v0, p1, Lcom/android/launcher3/k;->we:Landroid/graphics/PointF;

    iget v6, v0, Landroid/graphics/PointF;->x:F

    iget-object p1, p1, Lcom/android/launcher3/k;->we:Landroid/graphics/PointF;

    iget v7, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual/range {v1 .. v7}, Lcom/android/launcher3/CellLayout$LayoutParams;->a(IIZIFF)V

    goto :goto_0

    .line 96
    :cond_0
    iget p1, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->sj:I

    iget v0, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->sk:I

    invoke-virtual {p0}, Lcom/android/launcher3/ShortcutAndWidgetContainer;->mq()Z

    move-result v2

    iget v3, p0, Lcom/android/launcher3/ShortcutAndWidgetContainer;->sn:I

    invoke-virtual {v1, p1, v0, v2, v3}, Lcom/android/launcher3/CellLayout$LayoutParams;->a(IIZI)V

    :goto_0
    return-void
.end method

.method public shouldDelayChildPressedState()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
