.class public Lcom/android/launcher3/dragndrop/b;
.super Ljava/lang/Object;
.source "DragController.java"

# interfaces
.implements Lcom/android/launcher3/dragndrop/c$a;
.implements Lcom/android/launcher3/util/ae;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/dragndrop/b$a;
    }
.end annotation


# static fields
.field private static final UF:Z = false


# instance fields
.field private QC:Landroid/view/inputmethod/InputMethodManager;

.field private UG:Lcom/android/launcher3/dragndrop/e;

.field private UH:Landroid/graphics/Rect;

.field private final UI:[I

.field private UJ:Lcom/android/launcher3/dragndrop/c;

.field private UK:Lcom/android/launcher3/dragndrop/d;

.field private UL:I

.field private UM:I

.field private UO:Lcom/android/launcher3/m$a;

.field private UQ:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/m;",
            ">;"
        }
    .end annotation
.end field

.field private UR:Landroid/os/IBinder;

.field private US:Landroid/view/View;

.field private UT:Lcom/android/launcher3/m;

.field UU:[I

.field UV:J

.field UW:I

.field private UX:Landroid/graphics/Rect;

.field private UY:Z

.field private mListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/dragndrop/b$a;",
            ">;"
        }
    .end annotation
.end field

.field pD:Lcom/android/launcher3/Launcher;

.field private st:[I


# direct methods
.method public constructor <init>(Lcom/android/launcher3/Launcher;)V
    .locals 3

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UH:Landroid/graphics/Rect;

    const/4 v0, 0x2

    .line 58
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UI:[I

    const/4 v1, 0x0

    .line 64
    iput-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UJ:Lcom/android/launcher3/dragndrop/c;

    .line 78
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UQ:Ljava/util/ArrayList;

    .line 79
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/launcher3/dragndrop/b;->mListeners:Ljava/util/ArrayList;

    .line 88
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UU:[I

    const-wide/16 v1, -0x1

    .line 89
    iput-wide v1, p0, Lcom/android/launcher3/dragndrop/b;->UV:J

    const/4 v1, 0x0

    .line 90
    iput v1, p0, Lcom/android/launcher3/dragndrop/b;->UW:I

    .line 92
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/launcher3/dragndrop/b;->st:[I

    .line 93
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UX:Landroid/graphics/Rect;

    .line 121
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/b;->pD:Lcom/android/launcher3/Launcher;

    .line 122
    new-instance v0, Lcom/android/launcher3/dragndrop/e;

    invoke-direct {v0, p1}, Lcom/android/launcher3/dragndrop/e;-><init>(Lcom/android/launcher3/Launcher;)V

    iput-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UG:Lcom/android/launcher3/dragndrop/e;

    return-void
.end method

.method private D(II)V
    .locals 9

    .line 460
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iget-object v0, v0, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/dragndrop/DragView;->F(II)V

    .line 463
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UI:[I

    .line 464
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/dragndrop/b;->e(II[I)Lcom/android/launcher3/m;

    move-result-object v1

    .line 465
    iget-object v2, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    const/4 v3, 0x0

    aget v4, v0, v3

    iput v4, v2, Lcom/android/launcher3/m$a;->x:I

    .line 466
    iget-object v2, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    const/4 v4, 0x1

    aget v0, v0, v4

    iput v0, v2, Lcom/android/launcher3/m$a;->y:I

    .line 467
    invoke-direct {p0, v1}, Lcom/android/launcher3/dragndrop/b;->a(Lcom/android/launcher3/m;)V

    .line 470
    iget v0, p0, Lcom/android/launcher3/dragndrop/b;->UW:I

    int-to-double v0, v0

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/b;->UU:[I

    aget v2, v2, v3

    sub-int/2addr v2, p1

    int-to-double v5, v2

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/b;->UU:[I

    aget v2, v2, v4

    sub-int/2addr v2, p2

    int-to-double v7, v2

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v0, v5

    double-to-int v0, v0

    iput v0, p0, Lcom/android/launcher3/dragndrop/b;->UW:I

    .line 471
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UU:[I

    aput p1, v0, v3

    .line 472
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/b;->UU:[I

    aput p2, p1, v4

    .line 474
    iget-boolean p1, p0, Lcom/android/launcher3/dragndrop/b;->UY:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    iget-object p1, p1, Lcom/android/launcher3/dragndrop/d;->VN:Lcom/android/launcher3/dragndrop/d$a;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    iget-object p1, p1, Lcom/android/launcher3/dragndrop/d;->VN:Lcom/android/launcher3/dragndrop/d$a;

    iget p2, p0, Lcom/android/launcher3/dragndrop/b;->UW:I

    int-to-double v0, p2

    .line 475
    invoke-interface {p1, v0, v1}, Lcom/android/launcher3/dragndrop/d$a;->d(D)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 476
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/b;->pj()V

    :cond_0
    return-void
.end method

.method private a(Lcom/android/launcher3/m;)V
    .locals 2

    if-eqz p1, :cond_2

    .line 494
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UT:Lcom/android/launcher3/m;

    if-eq v0, p1, :cond_1

    .line 495
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UT:Lcom/android/launcher3/m;

    if-eqz v0, :cond_0

    .line 496
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UT:Lcom/android/launcher3/m;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    invoke-interface {v0, v1}, Lcom/android/launcher3/m;->c(Lcom/android/launcher3/m$a;)V

    .line 498
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    invoke-interface {p1, v0}, Lcom/android/launcher3/m;->a(Lcom/android/launcher3/m$a;)V

    .line 500
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    invoke-interface {p1, v0}, Lcom/android/launcher3/m;->b(Lcom/android/launcher3/m$a;)V

    goto :goto_0

    .line 502
    :cond_2
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UT:Lcom/android/launcher3/m;

    if-eqz v0, :cond_3

    .line 503
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UT:Lcom/android/launcher3/m;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    invoke-interface {v0, v1}, Lcom/android/launcher3/m;->c(Lcom/android/launcher3/m$a;)V

    .line 506
    :cond_3
    :goto_0
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/b;->UT:Lcom/android/launcher3/m;

    return-void
.end method

.method private a(Lcom/android/launcher3/m;Ljava/lang/Runnable;)V
    .locals 5

    .line 566
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UI:[I

    .line 567
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    const/4 v2, 0x0

    aget v3, v0, v2

    iput v3, v1, Lcom/android/launcher3/m$a;->x:I

    .line 568
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    const/4 v3, 0x1

    aget v0, v0, v3

    iput v0, v1, Lcom/android/launcher3/m$a;->y:I

    .line 571
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UT:Lcom/android/launcher3/m;

    if-eq p1, v0, :cond_1

    .line 572
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UT:Lcom/android/launcher3/m;

    if-eqz v0, :cond_0

    .line 573
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UT:Lcom/android/launcher3/m;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    invoke-interface {v0, v1}, Lcom/android/launcher3/m;->c(Lcom/android/launcher3/m$a;)V

    .line 575
    :cond_0
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/b;->UT:Lcom/android/launcher3/m;

    if-eqz p1, :cond_1

    .line 577
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    invoke-interface {p1, v0}, Lcom/android/launcher3/m;->a(Lcom/android/launcher3/m$a;)V

    .line 581
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iput-boolean v3, v0, Lcom/android/launcher3/m$a;->wj:Z

    if-eqz p1, :cond_4

    .line 586
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    invoke-interface {p1, v0}, Lcom/android/launcher3/m;->c(Lcom/android/launcher3/m$a;)V

    .line 587
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    invoke-interface {p1, v0}, Lcom/android/launcher3/m;->d(Lcom/android/launcher3/m$a;)Z

    move-result v0

    if-eqz v0, :cond_4

    if-eqz p2, :cond_2

    .line 589
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 590
    :cond_2
    iget-boolean v0, p0, Lcom/android/launcher3/dragndrop/b;->UY:Z

    if-nez v0, :cond_3

    .line 591
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    invoke-interface {p1, v0}, Lcom/android/launcher3/m;->e(Lcom/android/launcher3/m$a;)V

    :cond_3
    :goto_0
    const/4 v0, 0x1

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    .line 596
    :goto_1
    instance-of v1, p1, Landroid/view/View;

    if-eqz v1, :cond_5

    check-cast p1, Landroid/view/View;

    goto :goto_2

    :cond_5
    const/4 p1, 0x0

    .line 597
    :goto_2
    iget-boolean v1, p0, Lcom/android/launcher3/dragndrop/b;->UY:Z

    if-nez v1, :cond_7

    .line 598
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object v1

    iget-object v4, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    invoke-virtual {v1, v4, p1}, Ldef/he;->a(Lcom/android/launcher3/m$a;Landroid/view/View;)V

    .line 599
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iget-object v1, v1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    iget-object v4, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    if-eqz p2, :cond_6

    const/4 v2, 0x1

    :cond_6
    invoke-interface {v1, p1, v4, v2, v0}, Lcom/android/launcher3/l;->a(Landroid/view/View;Lcom/android/launcher3/m$a;ZZ)V

    :cond_7
    return-void
.end method

.method private e(II[I)Lcom/android/launcher3/m;
    .locals 6

    .line 605
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UH:Landroid/graphics/Rect;

    .line 607
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UQ:Ljava/util/ArrayList;

    .line 608
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    :goto_0
    if-ltz v2, :cond_2

    .line 610
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/m;

    .line 611
    invoke-interface {v4}, Lcom/android/launcher3/m;->hj()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 614
    :cond_0
    invoke-interface {v4, v0}, Lcom/android/launcher3/m;->c(Landroid/graphics/Rect;)V

    .line 616
    iget-object v5, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iput p1, v5, Lcom/android/launcher3/m$a;->x:I

    .line 617
    iget-object v5, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iput p2, v5, Lcom/android/launcher3/m$a;->y:I

    .line 618
    invoke-virtual {v0, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v0, 0x0

    .line 620
    aput p1, p3, v0

    .line 621
    aput p2, p3, v3

    .line 622
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/b;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object p1

    move-object p2, v4

    check-cast p2, Landroid/view/View;

    invoke-virtual {p1, p2, p3}, Lcom/android/launcher3/dragndrop/DragLayer;->c(Landroid/view/View;[I)V

    return-object v4

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method private endDrag()V
    .locals 3

    .line 282
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/b;->isDragging()Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 283
    iput-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UJ:Lcom/android/launcher3/dragndrop/c;

    const/4 v1, 0x0

    .line 285
    iget-object v2, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iget-object v2, v2, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    if-eqz v2, :cond_2

    .line 286
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iget-boolean v1, v1, Lcom/android/launcher3/m$a;->wq:Z

    if-nez v1, :cond_0

    .line 288
    iget-object v2, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iget-object v2, v2, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    invoke-virtual {v2}, Lcom/android/launcher3/dragndrop/DragView;->remove()V

    goto :goto_0

    .line 289
    :cond_0
    iget-boolean v2, p0, Lcom/android/launcher3/dragndrop/b;->UY:Z

    if-eqz v2, :cond_1

    const/4 v2, -0x1

    .line 290
    invoke-virtual {p0, v0, v0, v2}, Lcom/android/launcher3/dragndrop/b;->a(Ljava/lang/Runnable;Landroid/view/View;I)V

    .line 292
    :cond_1
    :goto_0
    iget-object v2, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iput-object v0, v2, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    :cond_2
    if-nez v1, :cond_3

    .line 297
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/b;->pl()V

    .line 301
    :cond_3
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UG:Lcom/android/launcher3/dragndrop/e;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/e;->releaseVelocityTracker()V

    return-void
.end method

.method private l(FF)[I
    .locals 4

    .line 347
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UX:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/DragLayer;->getLocalVisibleRect(Landroid/graphics/Rect;)Z

    .line 348
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->st:[I

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UX:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/b;->UX:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    int-to-float v2, v2

    invoke-static {p1, v2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    float-to-int p1, p1

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 349
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/b;->st:[I

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UX:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UX:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    invoke-static {p2, v1}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    float-to-int p2, p2

    aput p2, p1, v3

    .line 350
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/b;->st:[I

    return-object p1
.end method

.method private pj()V
    .locals 4

    .line 223
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    iget-object v0, v0, Lcom/android/launcher3/dragndrop/d;->VN:Lcom/android/launcher3/dragndrop/d$a;

    if-eqz v0, :cond_0

    .line 224
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    iget-object v0, v0, Lcom/android/launcher3/dragndrop/d;->VN:Lcom/android/launcher3/dragndrop/d$a;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/android/launcher3/dragndrop/d$a;->a(Lcom/android/launcher3/m$a;Z)V

    :cond_0
    const/4 v0, 0x0

    .line 226
    iput-boolean v0, p0, Lcom/android/launcher3/dragndrop/b;->UY:Z

    .line 227
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->mListeners:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/dragndrop/b$a;

    .line 228
    iget-object v2, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iget-object v3, p0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    invoke-interface {v1, v2, v3}, Lcom/android/launcher3/dragndrop/b$a;->a(Lcom/android/launcher3/m$a;Lcom/android/launcher3/dragndrop/d;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private pl()V
    .locals 3

    .line 321
    iget-boolean v0, p0, Lcom/android/launcher3/dragndrop/b;->UY:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    iget-object v0, v0, Lcom/android/launcher3/dragndrop/d;->VN:Lcom/android/launcher3/dragndrop/d$a;

    if-eqz v0, :cond_0

    .line 322
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    iget-object v0, v0, Lcom/android/launcher3/dragndrop/d;->VN:Lcom/android/launcher3/dragndrop/d$a;

    iget-object v2, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    invoke-interface {v0, v2, v1}, Lcom/android/launcher3/dragndrop/d$a;->a(Lcom/android/launcher3/m$a;Z)V

    .line 324
    :cond_0
    iput-boolean v1, p0, Lcom/android/launcher3/dragndrop/b;->UY:Z

    const/4 v0, 0x0

    .line 325
    iput-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    .line 326
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->mListeners:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/dragndrop/b$a;

    .line 327
    invoke-interface {v1}, Lcom/android/launcher3/dragndrop/b$a;->hk()V

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public E(II)V
    .locals 0

    .line 542
    iput p1, p0, Lcom/android/launcher3/dragndrop/b;->UL:I

    .line 543
    iput p2, p0, Lcom/android/launcher3/dragndrop/b;->UM:I

    return-void
.end method

.method public I(Landroid/view/View;)V
    .locals 0

    .line 452
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/b;->US:Landroid/view/View;

    return-void
.end method

.method public a(Landroid/graphics/Bitmap;IILcom/android/launcher3/l;Lcom/android/launcher3/aa;Landroid/graphics/Point;Landroid/graphics/Rect;FLcom/android/launcher3/dragndrop/d;)Lcom/android/launcher3/dragndrop/DragView;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    .line 145
    sget-boolean v6, Lcom/android/launcher3/bf;->Jt:Z

    const/4 v7, 0x0

    if-eqz v6, :cond_0

    .line 146
    iget-object v6, v0, Lcom/android/launcher3/dragndrop/b;->pD:Lcom/android/launcher3/Launcher;

    const-class v8, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v6, v8}, Lcom/android/launcher3/Launcher;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/inputmethod/InputMethodManager;

    iget-object v8, v0, Lcom/android/launcher3/dragndrop/b;->UR:Landroid/os/IBinder;

    .line 147
    invoke-virtual {v6, v8, v7}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :goto_0
    move-object/from16 v6, p9

    goto :goto_1

    .line 149
    :cond_0
    iget-object v6, v0, Lcom/android/launcher3/dragndrop/b;->pD:Lcom/android/launcher3/Launcher;

    const-string v8, "input_method"

    .line 150
    invoke-virtual {v6, v8}, Lcom/android/launcher3/Launcher;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/inputmethod/InputMethodManager;

    iput-object v6, v0, Lcom/android/launcher3/dragndrop/b;->QC:Landroid/view/inputmethod/InputMethodManager;

    .line 151
    iget-object v6, v0, Lcom/android/launcher3/dragndrop/b;->QC:Landroid/view/inputmethod/InputMethodManager;

    iget-object v8, v0, Lcom/android/launcher3/dragndrop/b;->UR:Landroid/os/IBinder;

    invoke-virtual {v6, v8, v7}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    goto :goto_0

    .line 154
    :goto_1
    iput-object v6, v0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    .line 155
    iget-object v6, v0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    iget-object v6, v6, Lcom/android/launcher3/dragndrop/d;->VM:Landroid/graphics/Point;

    if-eqz v6, :cond_1

    .line 156
    iget-object v6, v0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    iget-object v6, v6, Lcom/android/launcher3/dragndrop/d;->VM:Landroid/graphics/Point;

    iget v6, v6, Landroid/graphics/Point;->x:I

    iput v6, v0, Lcom/android/launcher3/dragndrop/b;->UL:I

    .line 157
    iget-object v6, v0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    iget-object v6, v6, Lcom/android/launcher3/dragndrop/d;->VM:Landroid/graphics/Point;

    iget v6, v6, Landroid/graphics/Point;->y:I

    iput v6, v0, Lcom/android/launcher3/dragndrop/b;->UM:I

    .line 160
    :cond_1
    iget v6, v0, Lcom/android/launcher3/dragndrop/b;->UL:I

    sub-int v11, v6, p2

    .line 161
    iget v6, v0, Lcom/android/launcher3/dragndrop/b;->UM:I

    sub-int v12, v6, p3

    if-nez v5, :cond_2

    const/4 v6, 0x0

    goto :goto_2

    .line 163
    :cond_2
    iget v6, v5, Landroid/graphics/Rect;->left:I

    :goto_2
    if-nez v5, :cond_3

    const/4 v15, 0x0

    goto :goto_3

    .line 164
    :cond_3
    iget v8, v5, Landroid/graphics/Rect;->top:I

    move v15, v8

    :goto_3
    const/4 v8, 0x0

    .line 166
    iput-object v8, v0, Lcom/android/launcher3/dragndrop/b;->UT:Lcom/android/launcher3/m;

    .line 168
    new-instance v8, Lcom/android/launcher3/m$a;

    invoke-direct {v8}, Lcom/android/launcher3/m$a;-><init>()V

    iput-object v8, v0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    .line 170
    iget-object v8, v0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    iget-object v8, v8, Lcom/android/launcher3/dragndrop/d;->VN:Lcom/android/launcher3/dragndrop/d$a;

    const/4 v14, 0x1

    if-eqz v8, :cond_4

    iget-object v8, v0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    iget-object v8, v8, Lcom/android/launcher3/dragndrop/d;->VN:Lcom/android/launcher3/dragndrop/d$a;

    const-wide/16 v9, 0x0

    .line 171
    invoke-interface {v8, v9, v10}, Lcom/android/launcher3/dragndrop/d$a;->d(D)Z

    move-result v8

    if-nez v8, :cond_4

    const/4 v8, 0x1

    goto :goto_4

    :cond_4
    const/4 v8, 0x0

    :goto_4
    iput-boolean v8, v0, Lcom/android/launcher3/dragndrop/b;->UY:Z

    .line 173
    iget-object v8, v0, Lcom/android/launcher3/dragndrop/b;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v8}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    .line 174
    iget-boolean v9, v0, Lcom/android/launcher3/dragndrop/b;->UY:Z

    if-eqz v9, :cond_5

    sget v9, Lcom/android/launcher3/ba$g;->pre_drag_view_scale:I

    .line 175
    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v8

    int-to-float v8, v8

    move/from16 v16, v8

    goto :goto_5

    :cond_5
    const/4 v8, 0x0

    const/16 v16, 0x0

    .line 176
    :goto_5
    iget-object v13, v0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    new-instance v10, Lcom/android/launcher3/dragndrop/DragView;

    iget-object v9, v0, Lcom/android/launcher3/dragndrop/b;->pD:Lcom/android/launcher3/Launcher;

    move-object v8, v10

    move-object v7, v10

    move-object/from16 v10, p1

    move-object v5, v13

    move/from16 v13, p8

    const/4 v4, 0x1

    move/from16 v14, v16

    invoke-direct/range {v8 .. v14}, Lcom/android/launcher3/dragndrop/DragView;-><init>(Lcom/android/launcher3/Launcher;Landroid/graphics/Bitmap;IIFF)V

    iput-object v7, v5, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    .line 178
    invoke-virtual {v7, v3}, Lcom/android/launcher3/dragndrop/DragView;->setItemInfo(Lcom/android/launcher3/aa;)V

    .line 179
    iget-object v5, v0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    const/4 v8, 0x0

    iput-boolean v8, v5, Lcom/android/launcher3/m$a;->wj:Z

    .line 180
    iget-object v5, v0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    iget-boolean v5, v5, Lcom/android/launcher3/dragndrop/d;->VL:Z

    if-eqz v5, :cond_6

    .line 182
    iget-object v1, v0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    iput v2, v1, Lcom/android/launcher3/m$a;->wh:I

    .line 183
    iget-object v1, v0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    iput v2, v1, Lcom/android/launcher3/m$a;->wi:I

    .line 184
    iget-object v1, v0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iput-boolean v4, v1, Lcom/android/launcher3/m$a;->wo:Z

    goto :goto_6

    .line 186
    :cond_6
    iget-object v5, v0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iget v8, v0, Lcom/android/launcher3/dragndrop/b;->UL:I

    add-int v1, p2, v6

    sub-int/2addr v8, v1

    iput v8, v5, Lcom/android/launcher3/m$a;->wh:I

    .line 187
    iget-object v1, v0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iget v5, v0, Lcom/android/launcher3/dragndrop/b;->UM:I

    add-int v2, p3, v15

    sub-int/2addr v5, v2

    iput v5, v1, Lcom/android/launcher3/m$a;->wi:I

    .line 188
    iget-object v1, v0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    invoke-static {v7}, Lcom/android/launcher3/accessibility/c;->G(Landroid/view/View;)Lcom/android/launcher3/accessibility/c;

    move-result-object v2

    iput-object v2, v1, Lcom/android/launcher3/m$a;->wr:Lcom/android/launcher3/accessibility/c;

    .line 190
    iget-object v1, v0, Lcom/android/launcher3/dragndrop/b;->pD:Lcom/android/launcher3/Launcher;

    iget-object v2, v0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iget-object v5, v0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    invoke-static {v1, v0, v2, v5}, Lcom/android/launcher3/dragndrop/c;->a(Landroid/content/Context;Lcom/android/launcher3/dragndrop/b;Lcom/android/launcher3/m$a;Lcom/android/launcher3/dragndrop/d;)Lcom/android/launcher3/dragndrop/c;

    move-result-object v1

    iput-object v1, v0, Lcom/android/launcher3/dragndrop/b;->UJ:Lcom/android/launcher3/dragndrop/c;

    .line 193
    :goto_6
    iget-object v1, v0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    move-object/from16 v2, p4

    iput-object v2, v1, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    .line 194
    iget-object v1, v0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iput-object v3, v1, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    .line 195
    iget-object v1, v0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    new-instance v2, Lcom/android/launcher3/aa;

    invoke-direct {v2}, Lcom/android/launcher3/aa;-><init>()V

    iput-object v2, v1, Lcom/android/launcher3/m$a;->wm:Lcom/android/launcher3/aa;

    .line 196
    iget-object v1, v0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iget-object v1, v1, Lcom/android/launcher3/m$a;->wm:Lcom/android/launcher3/aa;

    invoke-virtual {v1, v3}, Lcom/android/launcher3/aa;->c(Lcom/android/launcher3/aa;)V

    move-object/from16 v1, p6

    const/4 v2, 0x1

    if-eqz v1, :cond_7

    .line 199
    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v1}, Landroid/graphics/Point;-><init>(Landroid/graphics/Point;)V

    invoke-virtual {v7, v3}, Lcom/android/launcher3/dragndrop/DragView;->setDragVisualizeOffset(Landroid/graphics/Point;)V

    :cond_7
    move-object/from16 v1, p7

    if-eqz v1, :cond_8

    .line 202
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {v7, v3}, Lcom/android/launcher3/dragndrop/DragView;->setDragRegion(Landroid/graphics/Rect;)V

    .line 205
    :cond_8
    iget-object v1, v0, Lcom/android/launcher3/dragndrop/b;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/android/launcher3/dragndrop/DragLayer;->performHapticFeedback(I)Z

    .line 206
    iget v1, v0, Lcom/android/launcher3/dragndrop/b;->UL:I

    iget v4, v0, Lcom/android/launcher3/dragndrop/b;->UM:I

    invoke-virtual {v7, v1, v4}, Lcom/android/launcher3/dragndrop/DragView;->show(II)V

    .line 207
    iput v3, v0, Lcom/android/launcher3/dragndrop/b;->UW:I

    .line 209
    iget-boolean v1, v0, Lcom/android/launcher3/dragndrop/b;->UY:Z

    if-nez v1, :cond_9

    .line 210
    invoke-direct/range {p0 .. p0}, Lcom/android/launcher3/dragndrop/b;->pj()V

    goto :goto_7

    .line 211
    :cond_9
    iget-object v1, v0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    iget-object v1, v1, Lcom/android/launcher3/dragndrop/d;->VN:Lcom/android/launcher3/dragndrop/d$a;

    if-eqz v1, :cond_a

    .line 212
    iget-object v1, v0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    iget-object v1, v1, Lcom/android/launcher3/dragndrop/d;->VN:Lcom/android/launcher3/dragndrop/d$a;

    iget-object v3, v0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    invoke-interface {v1, v3}, Lcom/android/launcher3/dragndrop/d$a;->i(Lcom/android/launcher3/m$a;)V

    .line 215
    :cond_a
    :goto_7
    iget-object v1, v0, Lcom/android/launcher3/dragndrop/b;->UU:[I

    iget v3, v0, Lcom/android/launcher3/dragndrop/b;->UL:I

    const/4 v4, 0x0

    aput v3, v1, v4

    .line 216
    iget-object v1, v0, Lcom/android/launcher3/dragndrop/b;->UU:[I

    iget v3, v0, Lcom/android/launcher3/dragndrop/b;->UM:I

    aput v3, v1, v2

    .line 217
    iget v1, v0, Lcom/android/launcher3/dragndrop/b;->UL:I

    iget v2, v0, Lcom/android/launcher3/dragndrop/b;->UM:I

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/dragndrop/b;->D(II)V

    .line 218
    iget-object v1, v0, Lcom/android/launcher3/dragndrop/b;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object v1

    invoke-virtual {v1}, Ldef/he;->ri()V

    return-object v7
.end method

.method public a(Landroid/os/IBinder;)V
    .locals 0

    .line 631
    iput-object p1, p0, Lcom/android/launcher3/dragndrop/b;->UR:Landroid/os/IBinder;

    return-void
.end method

.method a(Lcom/android/launcher3/dragndrop/DragView;)V
    .locals 0

    .line 335
    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/DragView;->remove()V

    .line 337
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iget-boolean p1, p1, Lcom/android/launcher3/m$a;->wq:Z

    if-eqz p1, :cond_0

    .line 339
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/b;->pl()V

    :cond_0
    return-void
.end method

.method public a(Lcom/android/launcher3/dragndrop/b$a;)V
    .locals 1

    .line 638
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Ljava/lang/Runnable;Landroid/view/View;I)V
    .locals 2

    .line 306
    new-instance v0, Lcom/android/launcher3/dragndrop/b$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/android/launcher3/dragndrop/b$1;-><init>(Lcom/android/launcher3/dragndrop/b;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 317
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iget-object p1, p1, Lcom/android/launcher3/m$a;->wk:Lcom/android/launcher3/dragndrop/DragView;

    iget p2, p0, Lcom/android/launcher3/dragndrop/b;->UL:I

    iget v1, p0, Lcom/android/launcher3/dragndrop/b;->UM:I

    invoke-virtual {p1, p2, v1, v0, p3}, Lcom/android/launcher3/dragndrop/DragView;->a(IILjava/lang/Runnable;I)V

    return-void
.end method

.method public a(JLandroid/view/DragEvent;)Z
    .locals 1

    .line 435
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UG:Lcom/android/launcher3/dragndrop/e;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/launcher3/dragndrop/e;->b(JLandroid/view/DragEvent;)V

    .line 436
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/b;->UJ:Lcom/android/launcher3/dragndrop/c;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/android/launcher3/dragndrop/b;->UJ:Lcom/android/launcher3/dragndrop/c;

    invoke-virtual {p1, p3}, Lcom/android/launcher3/dragndrop/c;->onDragEvent(Landroid/view/DragEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public b(Lcom/android/launcher3/dragndrop/b$a;)V
    .locals 1

    .line 645
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lcom/android/launcher3/m;)V
    .locals 1

    .line 652
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UQ:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public c(Lcom/android/launcher3/m;)V
    .locals 1

    .line 659
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UQ:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public c(Lcom/android/launcher3/util/k;)V
    .locals 2

    .line 270
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    if-eqz v0, :cond_0

    .line 271
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iget-object v0, v0, Lcom/android/launcher3/m$a;->wl:Lcom/android/launcher3/aa;

    .line 272
    instance-of v1, v0, Lcom/android/launcher3/bb;

    if-eqz v1, :cond_0

    .line 273
    invoke-virtual {v0}, Lcom/android/launcher3/aa;->iQ()Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 274
    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/k;->a(Lcom/android/launcher3/aa;Landroid/content/ComponentName;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 275
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/b;->pk()V

    :cond_0
    return-void
.end method

.method public c([I)V
    .locals 4

    .line 551
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UI:[I

    const/4 v1, 0x0

    .line 554
    aget v2, p1, v1

    const/4 v3, 0x1

    aget p1, p1, v3

    invoke-direct {p0, v2, p1, v0}, Lcom/android/launcher3/dragndrop/b;->e(II[I)Lcom/android/launcher3/m;

    move-result-object p1

    .line 555
    iget-object v2, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    aget v1, v0, v1

    iput v1, v2, Lcom/android/launcher3/m$a;->x:I

    .line 556
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    aget v0, v0, v3

    iput v0, v1, Lcom/android/launcher3/m$a;->y:I

    .line 557
    invoke-direct {p0, p1}, Lcom/android/launcher3/dragndrop/b;->a(Lcom/android/launcher3/m;)V

    .line 559
    invoke-interface {p1}, Lcom/android/launcher3/m;->hl()V

    const/4 v0, 0x0

    .line 561
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/dragndrop/b;->a(Lcom/android/launcher3/m;Ljava/lang/Runnable;)V

    .line 562
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/b;->endDrag()V

    return-void
.end method

.method public d(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 514
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UJ:Lcom/android/launcher3/dragndrop/c;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    iget-boolean v0, v0, Lcom/android/launcher3/dragndrop/d;->VL:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 519
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UG:Lcom/android/launcher3/dragndrop/e;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/dragndrop/e;->s(Landroid/view/MotionEvent;)V

    .line 521
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 522
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-direct {p0, v2, v3}, Lcom/android/launcher3/dragndrop/b;->l(FF)[I

    move-result-object v2

    .line 523
    aget v1, v2, v1

    const/4 v3, 0x1

    .line 524
    aget v2, v2, v3

    if-eqz v0, :cond_1

    goto :goto_0

    .line 529
    :cond_1
    iput v1, p0, Lcom/android/launcher3/dragndrop/b;->UL:I

    .line 530
    iput v2, p0, Lcom/android/launcher3/dragndrop/b;->UM:I

    .line 534
    :goto_0
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UJ:Lcom/android/launcher3/dragndrop/c;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/dragndrop/c;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_2
    :goto_1
    return v1
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 0

    .line 243
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/b;->UJ:Lcom/android/launcher3/dragndrop/c;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public dispatchUnhandledMove(Landroid/view/View;I)Z
    .locals 1

    .line 456
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->US:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->US:Landroid/view/View;

    invoke-virtual {v0, p1, p2}, Landroid/view/View;->dispatchUnhandledMove(Landroid/view/View;I)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public e(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 405
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    iget-boolean v0, v0, Lcom/android/launcher3/dragndrop/d;->VL:Z

    if-eqz v0, :cond_0

    return v1

    .line 410
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UG:Lcom/android/launcher3/dragndrop/e;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/dragndrop/e;->s(Landroid/view/MotionEvent;)V

    .line 412
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 413
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-direct {p0, v2, v3}, Lcom/android/launcher3/dragndrop/b;->l(FF)[I

    move-result-object v2

    .line 414
    aget v3, v2, v1

    const/4 v4, 0x1

    .line 415
    aget v2, v2, v4

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 424
    :pswitch_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/launcher3/dragndrop/b;->UV:J

    goto :goto_0

    .line 420
    :pswitch_1
    iput v3, p0, Lcom/android/launcher3/dragndrop/b;->UL:I

    .line 421
    iput v2, p0, Lcom/android/launcher3/dragndrop/b;->UM:I

    .line 428
    :goto_0
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UJ:Lcom/android/launcher3/dragndrop/c;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UJ:Lcom/android/launcher3/dragndrop/c;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/dragndrop/c;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public isDragging()Z
    .locals 1

    .line 247
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UJ:Lcom/android/launcher3/dragndrop/c;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UK:Lcom/android/launcher3/dragndrop/d;

    iget-boolean v0, v0, Lcom/android/launcher3/dragndrop/d;->VL:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public m(FF)V
    .locals 1

    .line 367
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/dragndrop/b;->l(FF)[I

    move-result-object p1

    const/4 p2, 0x0

    .line 369
    aget p2, p1, p2

    const/4 v0, 0x1

    aget p1, p1, v0

    invoke-direct {p0, p2, p1}, Lcom/android/launcher3/dragndrop/b;->D(II)V

    return-void
.end method

.method public n(FF)V
    .locals 2

    .line 383
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UG:Lcom/android/launcher3/dragndrop/e;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/dragndrop/e;->j(Lcom/android/launcher3/m$a;)Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 385
    iget-object p1, p0, Lcom/android/launcher3/dragndrop/b;->UG:Lcom/android/launcher3/dragndrop/e;

    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/e;->pB()Lcom/android/launcher3/m;

    move-result-object p1

    goto :goto_0

    :cond_0
    float-to-int p1, p1

    float-to-int p2, p2

    .line 387
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UI:[I

    invoke-direct {p0, p1, p2, v1}, Lcom/android/launcher3/dragndrop/b;->e(II[I)Lcom/android/launcher3/m;

    move-result-object p1

    .line 390
    :goto_0
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/dragndrop/b;->a(Lcom/android/launcher3/m;Ljava/lang/Runnable;)V

    .line 392
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/b;->endDrag()V

    return-void
.end method

.method public pk()V
    .locals 4

    .line 254
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/b;->isDragging()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 255
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UT:Lcom/android/launcher3/m;

    if-eqz v0, :cond_0

    .line 256
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UT:Lcom/android/launcher3/m;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    invoke-interface {v0, v1}, Lcom/android/launcher3/m;->c(Lcom/android/launcher3/m$a;)V

    .line 258
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/android/launcher3/m$a;->wq:Z

    .line 259
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/android/launcher3/m$a;->cancelled:Z

    .line 260
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iput-boolean v2, v0, Lcom/android/launcher3/m$a;->wj:Z

    .line 261
    iget-boolean v0, p0, Lcom/android/launcher3/dragndrop/b;->UY:Z

    if-nez v0, :cond_1

    .line 262
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    iget-object v0, v0, Lcom/android/launcher3/m$a;->wn:Lcom/android/launcher3/l;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    invoke-interface {v0, v2, v3, v1, v1}, Lcom/android/launcher3/l;->a(Landroid/view/View;Lcom/android/launcher3/m$a;ZZ)V

    .line 265
    :cond_1
    invoke-direct {p0}, Lcom/android/launcher3/dragndrop/b;->endDrag()V

    return-void
.end method

.method public pm()J
    .locals 2

    .line 354
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UJ:Lcom/android/launcher3/dragndrop/c;

    if-eqz v0, :cond_0

    .line 355
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0

    .line 357
    :cond_0
    iget-wide v0, p0, Lcom/android/launcher3/dragndrop/b;->UV:J

    return-wide v0
.end method

.method public pn()V
    .locals 2

    const-wide/16 v0, -0x1

    .line 362
    iput-wide v0, p0, Lcom/android/launcher3/dragndrop/b;->UV:J

    return-void
.end method

.method public po()V
    .locals 2

    .line 374
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UT:Lcom/android/launcher3/m;

    if-eqz v0, :cond_0

    .line 375
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UT:Lcom/android/launcher3/m;

    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    invoke-interface {v0, v1}, Lcom/android/launcher3/m;->c(Lcom/android/launcher3/m$a;)V

    const/4 v0, 0x0

    .line 376
    iput-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UT:Lcom/android/launcher3/m;

    :cond_0
    return-void
.end method

.method public pp()V
    .locals 0

    .line 397
    invoke-virtual {p0}, Lcom/android/launcher3/dragndrop/b;->pk()V

    return-void
.end method

.method public pq()V
    .locals 1

    .line 443
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UJ:Lcom/android/launcher3/dragndrop/c;

    if-eqz v0, :cond_0

    .line 444
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UJ:Lcom/android/launcher3/dragndrop/c;

    invoke-virtual {v0}, Lcom/android/launcher3/dragndrop/c;->pq()V

    :cond_0
    return-void
.end method

.method public pr()F
    .locals 1

    .line 481
    iget v0, p0, Lcom/android/launcher3/dragndrop/b;->UW:I

    int-to-float v0, v0

    return v0
.end method

.method public ps()V
    .locals 5

    .line 485
    iget-object v0, p0, Lcom/android/launcher3/dragndrop/b;->UI:[I

    .line 486
    iget-object v1, p0, Lcom/android/launcher3/dragndrop/b;->UU:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    iget-object v3, p0, Lcom/android/launcher3/dragndrop/b;->UU:[I

    const/4 v4, 0x1

    aget v3, v3, v4

    invoke-direct {p0, v1, v3, v0}, Lcom/android/launcher3/dragndrop/b;->e(II[I)Lcom/android/launcher3/m;

    move-result-object v1

    .line 487
    iget-object v3, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    aget v2, v0, v2

    iput v2, v3, Lcom/android/launcher3/m$a;->x:I

    .line 488
    iget-object v2, p0, Lcom/android/launcher3/dragndrop/b;->UO:Lcom/android/launcher3/m$a;

    aget v0, v0, v4

    iput v0, v2, Lcom/android/launcher3/m$a;->y:I

    .line 489
    invoke-direct {p0, v1}, Lcom/android/launcher3/dragndrop/b;->a(Lcom/android/launcher3/m;)V

    return-void
.end method
