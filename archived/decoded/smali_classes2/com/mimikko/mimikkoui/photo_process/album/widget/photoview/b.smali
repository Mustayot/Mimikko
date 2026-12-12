.class public Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;
.super Ljava/lang/Object;
.source "DefaultOnDoubleTapListener.java"

# interfaces
.implements Landroid/view/GestureDetector$OnDoubleTapListener;


# instance fields
.field private cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->a(Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    return-void
.end method

.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 87
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 v0, 0x1

    .line 91
    :try_start_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->getScale()F

    move-result v1

    .line 92
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    .line 93
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 95
    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->getMediumScale()F

    move-result v3

    cmpg-float v3, v1, v3

    if-gez v3, :cond_1

    .line 96
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->getMediumScale()F

    move-result v3

    invoke-virtual {v1, v3, v2, p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->setScale(FFFZ)V

    goto :goto_0

    .line 97
    :cond_1
    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->getMediumScale()F

    move-result v3

    cmpl-float v3, v1, v3

    if-ltz v3, :cond_2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->getMaximumScale()F

    move-result v3

    cmpg-float v1, v1, v3

    if-gez v1, :cond_2

    .line 98
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->getMaximumScale()F

    move-result v3

    invoke-virtual {v1, v3, v2, p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->setScale(FFFZ)V

    goto :goto_0

    .line 100
    :cond_2
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->getMinimumScale()F

    move-result v3

    invoke-virtual {v1, v3, v2, p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->setScale(FFFZ)V
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return v0
.end method

.method public onDoubleTapEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 52
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 55
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->arf()Landroid/widget/ImageView;

    move-result-object v0

    .line 57
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->arg()Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$d;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 58
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->getDisplayRect()Landroid/graphics/RectF;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 61
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    .line 64
    invoke-virtual {v2, v3, v4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 66
    iget p1, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, p1

    .line 67
    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result p1

    div-float/2addr v3, p1

    .line 68
    iget p1, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, p1

    .line 69
    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result p1

    div-float/2addr v4, p1

    .line 71
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->arg()Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$d;

    move-result-object p1

    invoke-interface {p1, v0, v3, v4}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$d;->d(Landroid/view/View;FF)V

    const/4 p1, 0x1

    return p1

    .line 74
    :cond_1
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->arg()Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$d;

    move-result-object v2

    invoke-interface {v2}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$d;->arj()V

    .line 78
    :cond_2
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->arh()Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$g;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 79
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/b;->cGW:Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;->arh()Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$g;

    move-result-object v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-interface {v2, v0, v3, p1}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d$g;->e(Landroid/view/View;FF)V

    :cond_3
    return v1
.end method
