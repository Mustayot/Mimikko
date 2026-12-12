.class Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;
.super Lcom/mimikko/mimikkoui/launcher3/views/b$a;
.source "DrawerLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "h"
.end annotation


# instance fields
.field final synthetic cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

.field private cuL:Lcom/mimikko/mimikkoui/launcher3/views/b;

.field private final mAbsGravity:I

.field private final mPeekRunnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;I)V
    .locals 0

    .line 2067
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/views/b$a;-><init>()V

    .line 2061
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h$1;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->mPeekRunnable:Ljava/lang/Runnable;

    .line 2068
    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->mAbsGravity:I

    return-void
.end method

.method private closeOtherDrawer()V
    .locals 2

    .line 2118
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->mAbsGravity:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v1, 0x5

    .line 2119
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->findDrawerWithGravity(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2121
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->closeDrawer(Landroid/view/View;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/launcher3/views/b;)V
    .locals 0

    .line 2072
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuL:Lcom/mimikko/mimikkoui/launcher3/views/b;

    return-void
.end method

.method public clampViewPositionHorizontal(Landroid/view/View;II)I
    .locals 2

    .line 2209
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    const/4 v1, 0x3

    invoke-virtual {v0, p1, v1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->checkDrawerViewAbsoluteGravity(Landroid/view/View;I)Z

    move-result v0

    if-eqz v0, :cond_1

    if-lez p2, :cond_0

    .line 2211
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->a(Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 2212
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p2

    int-to-float p3, p3

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    .line 2213
    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->a(Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;)I

    move-result v0

    int-to-float v0, v0

    .line 2212
    invoke-static {p3, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/a;->b(FIF)I

    move-result p1

    add-int/2addr p2, p1

    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    .line 2213
    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->a(Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;)I

    move-result p1

    .line 2212
    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1

    .line 2215
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    neg-int p1, p1

    const/4 p3, 0x0

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1

    .line 2219
    :cond_1
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getWidth()I

    move-result p3

    .line 2220
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    sub-int p1, p3, p1

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method public clampViewPositionVertical(Landroid/view/View;II)I
    .locals 0

    .line 2226
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    return p1
.end method

.method public getViewHorizontalDragRange(Landroid/view/View;)I
    .locals 1

    .line 2204
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerView(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->a(Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;)I

    move-result v0

    add-int/2addr p1, v0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public onEdgeDragStarted(II)V
    .locals 1

    const/4 v0, 0x1

    and-int/2addr p1, v0

    if-ne p1, v0, :cond_0

    .line 2192
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->findDrawerWithGravity(I)Landroid/view/View;

    move-result-object p1

    goto :goto_0

    .line 2194
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->findDrawerWithGravity(I)Landroid/view/View;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_1

    .line 2197
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getDrawerLockMode(Landroid/view/View;)I

    move-result v0

    if-nez v0, :cond_1

    .line 2198
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuL:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {v0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->captureChildView(Landroid/view/View;I)V

    :cond_1
    return-void
.end method

.method public onEdgeLock(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onEdgeTouched(II)V
    .locals 2

    .line 2146
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->mPeekRunnable:Ljava/lang/Runnable;

    const-wide/16 v0, 0xa0

    invoke-virtual {p1, p2, v0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onViewCaptured(Landroid/view/View;I)V
    .locals 0

    .line 2111
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    const/4 p2, 0x0

    .line 2112
    iput-boolean p2, p1, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->isPeeking:Z

    .line 2114
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->closeOtherDrawer()V

    return-void
.end method

.method public onViewDragStateChanged(I)V
    .locals 3

    .line 2089
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->mAbsGravity:I

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuL:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/launcher3/views/b;->getCapturedView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v1, p1, v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->updateDrawerState(IILandroid/view/View;)V

    return-void
.end method

.method public onViewPositionChanged(Landroid/view/View;IIII)V
    .locals 0

    .line 2095
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p3

    .line 2098
    iget-object p4, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    const/4 p5, 0x3

    invoke-virtual {p4, p1, p5}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->checkDrawerViewAbsoluteGravity(Landroid/view/View;I)Z

    move-result p4

    if-eqz p4, :cond_0

    add-int/2addr p2, p3

    int-to-float p2, p2

    int-to-float p3, p3

    div-float/2addr p2, p3

    goto :goto_0

    .line 2101
    :cond_0
    iget-object p4, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-virtual {p4}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getWidth()I

    move-result p4

    sub-int/2addr p4, p2

    int-to-float p2, p4

    int-to-float p3, p3

    div-float/2addr p2, p3

    .line 2104
    :goto_0
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-virtual {p3, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->setDrawerViewOffset(Landroid/view/View;F)V

    const/4 p3, 0x0

    cmpl-float p2, p2, p3

    if-nez p2, :cond_1

    const/4 p2, 0x4

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    .line 2105
    :goto_1
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 2106
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->invalidate()V

    return-void
.end method

.method public onViewReleased(Landroid/view/View;FF)V
    .locals 5

    .line 2129
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-virtual {p3, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getDrawerViewOffset(Landroid/view/View;)F

    move-result p3

    .line 2130
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 2133
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    const/4 v2, 0x3

    invoke-virtual {v1, p1, v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->checkDrawerViewAbsoluteGravity(Landroid/view/View;I)Z

    move-result v1

    const/high16 v2, 0x3f000000    # 0.5f

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    cmpl-float v1, p2, v3

    if-gtz v1, :cond_1

    cmpl-float p2, p2, v3

    if-nez p2, :cond_0

    cmpl-float p2, p3, v2

    if-lez p2, :cond_0

    goto :goto_0

    :cond_0
    neg-int p2, v0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p2, 0x0

    goto :goto_1

    .line 2136
    :cond_2
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getWidth()I

    move-result v1

    cmpg-float v4, p2, v3

    if-ltz v4, :cond_3

    cmpl-float p2, p2, v3

    if-nez p2, :cond_4

    cmpl-float p2, p3, v2

    if-lez p2, :cond_4

    :cond_3
    sub-int/2addr v1, v0

    :cond_4
    move p2, v1

    .line 2140
    :goto_1
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuL:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    invoke-virtual {p3, p2, p1}, Lcom/mimikko/mimikkoui/launcher3/views/b;->settleCapturedViewAt(II)Z

    .line 2141
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->invalidate()V

    return-void
.end method

.method peekDrawer()V
    .locals 6

    .line 2152
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuL:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/views/b;->getEdgeSize()I

    move-result v0

    .line 2153
    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->mAbsGravity:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x3

    if-ne v1, v4, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_2

    .line 2155
    iget-object v5, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-virtual {v5, v4}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->findDrawerWithGravity(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 2156
    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v2

    neg-int v2, v2

    :cond_1
    add-int/2addr v2, v0

    goto :goto_1

    .line 2158
    :cond_2
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    const/4 v4, 0x5

    invoke-virtual {v2, v4}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->findDrawerWithGravity(I)Landroid/view/View;

    move-result-object v4

    .line 2159
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getWidth()I

    move-result v2

    sub-int/2addr v2, v0

    :goto_1
    if-eqz v4, :cond_5

    if-eqz v1, :cond_3

    .line 2162
    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v0

    if-lt v0, v2, :cond_4

    :cond_3
    if-nez v1, :cond_5

    .line 2163
    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v0

    if-le v0, v2, :cond_5

    :cond_4
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    .line 2164
    invoke-virtual {v0, v4}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getDrawerLockMode(Landroid/view/View;)I

    move-result v0

    if-nez v0, :cond_5

    .line 2165
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;

    .line 2166
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuL:Lcom/mimikko/mimikkoui/launcher3/views/b;

    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v5

    invoke-virtual {v1, v4, v2, v5}, Lcom/mimikko/mimikkoui/launcher3/views/b;->smoothSlideViewTo(Landroid/view/View;II)Z

    .line 2167
    iput-boolean v3, v0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$LayoutParams;->isPeeking:Z

    .line 2168
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->invalidate()V

    .line 2170
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->closeOtherDrawer()V

    .line 2172
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->cancelChildViewTouch()V

    :cond_5
    return-void
.end method

.method public removeCallbacks()V
    .locals 2

    .line 2076
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->mPeekRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public tryCaptureView(Landroid/view/View;I)Z
    .locals 1

    .line 2083
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->isDrawerView(Landroid/view/View;)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->mAbsGravity:I

    invoke-virtual {p2, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->checkDrawerViewAbsoluteGravity(Landroid/view/View;I)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout$h;->cuK:Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;

    .line 2084
    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/launcher3/views/DrawerLayout;->getDrawerLockMode(Landroid/view/View;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
