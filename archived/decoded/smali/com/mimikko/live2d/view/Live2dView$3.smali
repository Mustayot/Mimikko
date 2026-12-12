.class Lcom/mimikko/live2d/view/Live2dView$3;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "Live2dView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/live2d/view/Live2dView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bQQ:Lcom/mimikko/live2d/view/Live2dView;


# direct methods
.method constructor <init>(Lcom/mimikko/live2d/view/Live2dView;)V
    .locals 0

    .line 417
    iput-object p1, p0, Lcom/mimikko/live2d/view/Live2dView$3;->bQQ:Lcom/mimikko/live2d/view/Live2dView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 420
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onDoubleTap(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 425
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onDown(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 431
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView$3;->bQQ:Lcom/mimikko/live2d/view/Live2dView;

    iget-object v1, p0, Lcom/mimikko/live2d/view/Live2dView$3;->bQQ:Lcom/mimikko/live2d/view/Live2dView;

    invoke-static {v1}, Lcom/mimikko/live2d/view/Live2dView;->c(Lcom/mimikko/live2d/view/Live2dView;)Ldef/aul;

    move-result-object v1

    invoke-virtual {v1}, Ldef/aul;->getX()F

    move-result v1

    invoke-static {v0, v1}, Lcom/mimikko/live2d/view/Live2dView;->a(Lcom/mimikko/live2d/view/Live2dView;F)F

    move-result v0

    .line 432
    iget-object v1, p0, Lcom/mimikko/live2d/view/Live2dView$3;->bQQ:Lcom/mimikko/live2d/view/Live2dView;

    iget-object v2, p0, Lcom/mimikko/live2d/view/Live2dView$3;->bQQ:Lcom/mimikko/live2d/view/Live2dView;

    invoke-static {v2}, Lcom/mimikko/live2d/view/Live2dView;->c(Lcom/mimikko/live2d/view/Live2dView;)Ldef/aul;

    move-result-object v2

    invoke-virtual {v2}, Ldef/aul;->getY()F

    move-result v2

    invoke-static {v1, v2}, Lcom/mimikko/live2d/view/Live2dView;->b(Lcom/mimikko/live2d/view/Live2dView;F)F

    move-result v1

    .line 433
    iget-object v2, p0, Lcom/mimikko/live2d/view/Live2dView$3;->bQQ:Lcom/mimikko/live2d/view/Live2dView;

    invoke-static {v2}, Lcom/mimikko/live2d/view/Live2dView;->d(Lcom/mimikko/live2d/view/Live2dView;)Lcom/mimikko/live2d/view/a;

    move-result-object v2

    iget-object v3, p0, Lcom/mimikko/live2d/view/Live2dView$3;->bQQ:Lcom/mimikko/live2d/view/Live2dView;

    invoke-virtual {v3}, Lcom/mimikko/live2d/view/Live2dView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v2, v3, v0, v1}, Lcom/mimikko/live2d/view/a;->a(Landroid/content/Context;FF)Z

    move-result v0

    .line 434
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onSingleTapUp(Landroid/view/MotionEvent;)Z

    move-result p1

    or-int/2addr p1, v0

    return p1
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 440
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onSingleTapUp(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
