.class Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "MediaPlayerGestureController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->QX()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bso:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;


# direct methods
.method constructor <init>(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$2;->bso:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 167
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$2;->bso:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    invoke-static {p1}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->c(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;)Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$2;->bso:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->b(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 168
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$2;->bso:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    invoke-static {p1}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->a(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;)Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;

    move-result-object p1

    invoke-interface {p1}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$a;->QS()V

    const/4 p1, 0x1

    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 2

    if-eqz p1, :cond_4

    if-nez p2, :cond_0

    goto :goto_1

    .line 180
    :cond_0
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$2;->bso:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->d(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;)Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    move-result-object v0

    sget-object v1, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->None:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    if-ne v0, v1, :cond_3

    .line 181
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p4

    cmpl-float p3, p3, p4

    if-lez p3, :cond_1

    .line 182
    iget-object p3, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$2;->bso:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    sget-object p4, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->FastBackwardOrForward:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    invoke-static {p3, p4}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->a(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;)Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    goto :goto_0

    .line 184
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p3

    iget-object p4, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$2;->bso:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    invoke-static {p4}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->c(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;)Landroid/view/View;

    move-result-object p4

    invoke-virtual {p4}, Landroid/view/View;->getMeasuredWidth()I

    move-result p4

    div-int/lit8 p4, p4, 0x2

    int-to-float p4, p4

    cmpg-float p3, p3, p4

    if-gez p3, :cond_2

    .line 185
    iget-object p3, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$2;->bso:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    sget-object p4, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->Brightness:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    invoke-static {p3, p4}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->a(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;)Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    goto :goto_0

    .line 187
    :cond_2
    iget-object p3, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$2;->bso:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    sget-object p4, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;->Volume:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    invoke-static {p3, p4}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->a(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;)Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$AdjustType;

    .line 192
    :cond_3
    :goto_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p4

    sub-float/2addr p3, p4

    .line 193
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    sub-float/2addr p4, v0

    .line 194
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$2;->bso:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    invoke-static {v0, p1, p2, p3, p4}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->a(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z

    move-result p1

    return p1

    :cond_4
    :goto_1
    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 161
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$2;->bso:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    invoke-static {p1}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->c(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;)Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController$2;->bso:Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;->b(Lcom/jungle/mediaplayer/widgets/control/MediaPlayerGestureController;)Ljava/lang/Runnable;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 p1, 0x1

    return p1
.end method
