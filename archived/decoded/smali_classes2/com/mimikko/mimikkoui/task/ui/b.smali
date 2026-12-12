.class public Lcom/mimikko/mimikkoui/task/ui/b;
.super Ljava/lang/Object;
.source "GuideMask.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/task/c;


# static fields
.field private static final TAG:Ljava/lang/String; = "GuideMask"

.field public static final cCp:J = 0x1f4L

.field private static final cPU:J = 0x4b0L


# instance fields
.field private HG:Z

.field private cPI:Lcom/mimikko/mimikkoui/task/TaskEvent;

.field private cPV:I

.field private cPW:I

.field private cPX:J

.field private cPY:Landroid/widget/ImageView;

.field private cPZ:Landroid/graphics/drawable/Drawable;

.field private cQa:Landroid/graphics/Point;

.field private cQb:I

.field private cQc:Landroid/widget/ImageView;

.field private cQd:Landroid/graphics/drawable/Drawable;

.field private cQe:Landroid/graphics/Point;

.field private cQf:I

.field private cQg:Landroid/widget/TextView;

.field private cQh:Ljava/lang/CharSequence;

.field private cQi:Landroid/graphics/Point;

.field private cQj:I

.field private cQk:I

.field private cQl:I

.field private cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

.field private cQn:Landroid/widget/RelativeLayout;

.field private cQo:Landroid/view/View;

.field private cQp:I

.field private cQq:Z

.field private cQr:I

.field private cQs:Lcom/mimikko/mimikkoui/task/ui/d;

.field private cQt:Z

.field private cQu:Landroid/view/Window;

.field private cQv:J

.field private cQw:Z

.field private cQx:Z

.field private cQy:Z

.field private mContext:Landroid/content/Context;

.field private mParent:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/task/TaskEvent;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 81
    iput v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQp:I

    const/4 v0, 0x1

    .line 91
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQw:Z

    const/4 v1, 0x0

    .line 93
    iput-boolean v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->HG:Z

    .line 99
    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    .line 100
    iput-object p2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPI:Lcom/mimikko/mimikkoui/task/TaskEvent;

    .line 101
    iget p2, p2, Lcom/mimikko/mimikkoui/task/TaskEvent;->max:I

    iput p2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPW:I

    .line 102
    sget p2, Lcom/mimikko/mimikkoui/task/d$f;->guide_task_hot_text_color:I

    invoke-static {p1, p2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQr:I

    .line 103
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQq:Z

    const-wide/16 p1, 0x4b0

    .line 104
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPX:J

    return-void
.end method

.method private C(Ljava/lang/Runnable;)V
    .locals 3

    .line 678
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->HG:Z

    if-eqz v0, :cond_0

    return-void

    .line 681
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 684
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->HG:Z

    .line 685
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    .line 686
    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$b$jMuyBDEGAjNTxMEpXXW8QYy1698;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$b$jMuyBDEGAjNTxMEpXXW8QYy1698;-><init>(Lcom/mimikko/mimikkoui/task/ui/b;Ljava/lang/Runnable;)V

    .line 687
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    return-void
.end method

.method private synthetic D(Ljava/lang/Runnable;)V
    .locals 0

    .line 688
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/b;->ath()V

    if-eqz p1, :cond_0

    .line 690
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method private synthetic E(Ljava/lang/Runnable;)V
    .locals 1

    const/4 v0, 0x0

    .line 660
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->HG:Z

    .line 661
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private a(IILandroid/graphics/Point;)Landroid/widget/RelativeLayout$LayoutParams;
    .locals 5
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 445
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x20

    .line 449
    invoke-direct {p0, p2, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_0

    const/16 v1, 0xf

    .line 450
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 451
    iget v1, p3, Landroid/graphics/Point;->y:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    goto :goto_0

    :cond_0
    const/16 v1, 0x40

    .line 452
    invoke-direct {p0, p2, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 453
    invoke-virtual {v0, v2, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 454
    iget v1, p3, Landroid/graphics/Point;->y:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    goto :goto_0

    :cond_1
    const/16 v1, 0x80

    .line 455
    invoke-direct {p0, p2, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x3

    .line 456
    invoke-virtual {v0, v1, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 457
    iget v1, p3, Landroid/graphics/Point;->y:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    goto :goto_0

    :cond_2
    const/16 v1, 0x1000

    .line 458
    invoke-direct {p0, p2, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v1

    const/4 v3, 0x6

    if-eqz v1, :cond_3

    .line 459
    invoke-virtual {v0, v3, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 460
    iget v1, p3, Landroid/graphics/Point;->y:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    goto :goto_0

    :cond_3
    const/16 v1, 0x2000

    .line 461
    invoke-direct {p0, p2, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v1

    const/16 v4, 0x8

    if-eqz v1, :cond_4

    .line 462
    invoke-virtual {v0, v4, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 463
    iget v1, p3, Landroid/graphics/Point;->y:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    goto :goto_0

    .line 464
    :cond_4
    invoke-direct {p0, p2, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v1

    if-eqz v1, :cond_5

    const/16 v1, 0xc

    .line 465
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 466
    iget v1, p3, Landroid/graphics/Point;->y:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    goto :goto_0

    :cond_5
    const v1, 0x8000

    .line 467
    invoke-direct {p0, p2, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 468
    invoke-virtual {v0, v3, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    goto :goto_0

    :cond_6
    const/16 v1, 0xa

    .line 470
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 471
    iget v1, p3, Landroid/graphics/Point;->y:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    :goto_0
    const/16 v1, 0x10

    .line 475
    invoke-direct {p0, p2, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v3

    if-eqz v3, :cond_7

    const/16 p1, 0xe

    .line 476
    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 477
    iget p1, p3, Landroid/graphics/Point;->x:I

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    goto/16 :goto_1

    :cond_7
    const/16 v3, 0x100

    .line 478
    invoke-direct {p0, p2, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 480
    invoke-virtual {v0, v1, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 481
    iget p1, p3, Landroid/graphics/Point;->x:I

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginEnd(I)V

    goto :goto_1

    :cond_8
    const/16 v1, 0x200

    .line 482
    invoke-direct {p0, p2, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v1

    if-eqz v1, :cond_9

    const/16 p2, 0x11

    .line 483
    invoke-virtual {v0, p2, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 484
    iget p1, p3, Landroid/graphics/Point;->x:I

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    goto :goto_1

    :cond_9
    const/16 v1, 0x400

    .line 485
    invoke-direct {p0, p2, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v1

    const/16 v3, 0x12

    if-eqz v1, :cond_a

    .line 486
    invoke-virtual {v0, v3, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 487
    iget p1, p3, Landroid/graphics/Point;->x:I

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    goto :goto_1

    :cond_a
    const/16 v1, 0x800

    .line 488
    invoke-direct {p0, p2, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v1

    if-eqz v1, :cond_b

    const/16 p2, 0x13

    .line 489
    invoke-virtual {v0, p2, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 490
    iget p1, p3, Landroid/graphics/Point;->x:I

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginEnd(I)V

    goto :goto_1

    .line 491
    :cond_b
    invoke-direct {p0, p2, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v1

    if-eqz v1, :cond_c

    const/16 p1, 0x15

    .line 492
    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 493
    iget p1, p3, Landroid/graphics/Point;->x:I

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginEnd(I)V

    goto :goto_1

    :cond_c
    const/16 v1, 0x4000

    .line 494
    invoke-direct {p0, p2, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result p2

    if-eqz p2, :cond_d

    .line 495
    invoke-virtual {v0, v3, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    goto :goto_1

    :cond_d
    const/16 p1, 0x14

    .line 497
    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 498
    iget p1, p3, Landroid/graphics/Point;->x:I

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    :goto_1
    return-object v0
.end method

.method private a(Landroid/widget/RelativeLayout$LayoutParams;Landroid/view/View;)V
    .locals 5
    .param p1    # Landroid/widget/RelativeLayout$LayoutParams;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 506
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQc:Landroid/widget/ImageView;

    if-ne p2, v0, :cond_0

    iget v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQf:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQj:I

    :goto_0
    const/16 v1, 0x4000

    .line 508
    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    const v1, 0x8000

    .line 510
    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v0

    if-eqz v0, :cond_b

    const/4 v0, 0x1

    .line 515
    :goto_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQc:Landroid/widget/ImageView;

    if-ne p2, v1, :cond_3

    :cond_2
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPY:Landroid/widget/ImageView;

    goto :goto_2

    :cond_3
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQd:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQc:Landroid/widget/ImageView;

    .line 519
    :goto_2
    iget-object v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPY:Landroid/widget/ImageView;

    if-ne v1, v2, :cond_4

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPZ:Landroid/graphics/drawable/Drawable;

    goto :goto_3

    :cond_4
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQd:Landroid/graphics/drawable/Drawable;

    :goto_3
    if-nez v1, :cond_5

    return-void

    :cond_5
    if-eqz v0, :cond_6

    .line 523
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    goto :goto_4

    :cond_6
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    .line 525
    :goto_4
    iget-object v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQc:Landroid/widget/ImageView;

    if-ne p2, v2, :cond_8

    if-eqz v0, :cond_7

    .line 526
    iget-object p2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQd:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p2

    goto :goto_5

    :cond_7
    iget-object p2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQd:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p2

    goto :goto_5

    .line 528
    :cond_8
    iget-object p2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    invoke-static {p2}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result p2

    .line 529
    iget-object v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    invoke-static {v2}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result v2

    div-int/lit8 v2, v2, 0x3

    .line 530
    iget-object v3, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    const/high16 v4, -0x80000000

    invoke-static {p2, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 531
    invoke-static {v2, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 530
    invoke-virtual {v3, p2, v2}, Landroid/widget/TextView;->measure(II)V

    const-string p2, "GuideMask"

    .line 532
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "resoveCenterOffset Text MeasuredWidth="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    .line 533
    invoke-virtual {v3}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " MeasuredHeight="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    .line 534
    invoke-virtual {v3}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 532
    invoke-static {p2, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_9

    .line 535
    iget-object p2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result p2

    goto :goto_5

    :cond_9
    iget-object p2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result p2

    :goto_5
    sub-int/2addr v1, p2

    .line 537
    div-int/lit8 v1, v1, 0x2

    const-string p2, "GuideMask"

    .line 538
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "resolveCenterOffset offset="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", isVertical="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p2, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_a

    .line 540
    iput v1, p1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    goto :goto_6

    .line 542
    :cond_a
    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    :goto_6
    return-void

    :cond_b
    return-void
.end method

.method private asX()Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;
    .locals 4

    .line 196
    new-instance v0, Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    .line 197
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    sget v1, Lcom/mimikko/mimikkoui/task/d$i;->guide_mask_view:I

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;->setId(I)V

    .line 198
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    sget v2, Lcom/mimikko/mimikkoui/task/d$f;->guide_task_mask_color:I

    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;->setBackgroundColor(I)V

    .line 199
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;->setGuideMask(Lcom/mimikko/mimikkoui/task/ui/b;)V

    .line 200
    new-instance v0, Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQn:Landroid/widget/RelativeLayout;

    .line 201
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQn:Landroid/widget/RelativeLayout;

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2, v2}, Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;->addView(Landroid/view/View;II)V

    .line 203
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/task/d$k;->item_layout_guide_step:I

    iget-object v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mParent:Landroid/view/ViewGroup;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQo:Landroid/view/View;

    .line 204
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQo:Landroid/view/View;

    sget v1, Lcom/mimikko/mimikkoui/task/d$i;->tv_back:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$b$k3hHR4BAVqQUP7h6S_QskvCfLyk;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$b$k3hHR4BAVqQUP7h6S_QskvCfLyk;-><init>(Lcom/mimikko/mimikkoui/task/ui/b;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 205
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQo:Landroid/view/View;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;->addView(Landroid/view/View;)V

    .line 207
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPY:Landroid/widget/ImageView;

    .line 208
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPY:Landroid/widget/ImageView;

    sget v1, Lcom/mimikko/mimikkoui/task/d$i;->guide_hot_image:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setId(I)V

    .line 209
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQn:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPY:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 211
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQc:Landroid/widget/ImageView;

    .line 212
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQc:Landroid/widget/ImageView;

    sget v1, Lcom/mimikko/mimikkoui/task/d$i;->guide_hot_next_image:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setId(I)V

    .line 213
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQn:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQc:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 215
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/task/d$k;->item_layout_guide_tip_text:I

    iget-object v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    .line 216
    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    .line 217
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    sget v1, Lcom/mimikko/mimikkoui/task/d$i;->guide_hot_text:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setId(I)V

    .line 218
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQn:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 220
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    new-instance v1, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$b$jxDcP6hbxPqx_VKgCLE0eoBzwrY;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$b$jxDcP6hbxPqx_VKgCLE0eoBzwrY;-><init>(Lcom/mimikko/mimikkoui/task/ui/b;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 221
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    sget-object v1, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$b$JaEqLzHMTg4_tboJnOf0JuTTK1U;->INSTANCE:Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$b$JaEqLzHMTg4_tboJnOf0JuTTK1U;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 222
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    return-object v0
.end method

.method private asY()Z
    .locals 6

    .line 242
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQu:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    .line 243
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQu:Landroid/view/Window;

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    if-nez v1, :cond_0

    goto :goto_0

    .line 247
    :cond_0
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v1}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    const/16 v3, 0x3eb

    .line 248
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 249
    iget-object v3, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQu:Landroid/view/Window;

    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v3

    iput-object v3, v1, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    const v3, 0x800033

    .line 250
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 251
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 252
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    const/4 v3, 0x1

    .line 253
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 254
    iget-object v4, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    invoke-static {v4}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v4

    iput v4, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 255
    iget-object v4, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    invoke-static {v4}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result v4

    iput v4, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    const v4, 0x40100

    .line 256
    iput v4, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 258
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1c

    if-lt v4, v5, :cond_1

    .line 259
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 261
    iget-object v4, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    invoke-virtual {v4, v2}, Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;->setBackgroundColor(I)V

    .line 263
    :cond_1
    iget-object v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    invoke-interface {v0, v2, v1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return v3

    :cond_2
    :goto_0
    return v2
.end method

.method private asZ()V
    .locals 10

    .line 333
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQt:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mParent:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "GuideMask"

    const-string v1, "cancel touch Event"

    .line 336
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-wide v2, v4

    .line 338
    invoke-static/range {v2 .. v9}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v0

    .line 340
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mParent:Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 341
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    const/4 v0, 0x0

    .line 342
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQt:Z

    return-void
.end method

.method private ata()V
    .locals 5

    .line 346
    iget v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPV:I

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-lez v0, :cond_1

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQq:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 349
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQo:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 350
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQo:Landroid/view/View;

    sget v3, Lcom/mimikko/mimikkoui/task/d$i;->tv_step:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 351
    iget-object v3, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQo:Landroid/view/View;

    sget v4, Lcom/mimikko/mimikkoui/task/d$i;->tv_max:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 352
    iget v4, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPV:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 353
    iget v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPW:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 347
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQo:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 358
    :goto_1
    iget v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQp:I

    const/16 v3, 0xc0

    invoke-direct {p0, v0, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v0

    const/4 v3, -0x2

    const/4 v4, -0x1

    if-eqz v0, :cond_4

    const/4 v2, 0x1

    .line 361
    iget v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQk:I

    if-eqz v0, :cond_2

    .line 362
    iget v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQk:I

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQo:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQo:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    add-int v4, v0, v1

    .line 364
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    .line 365
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v4, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 367
    iget v3, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQp:I

    const/16 v4, 0x80

    invoke-direct {p0, v3, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x3

    .line 368
    sget v4, Lcom/mimikko/mimikkoui/task/d$i;->guide_hot_text:I

    invoke-virtual {v1, v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 369
    iput v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    goto :goto_2

    :cond_3
    const/4 v3, 0x2

    .line 371
    sget v4, Lcom/mimikko/mimikkoui/task/d$i;->guide_hot_text:I

    invoke-virtual {v1, v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 372
    iput v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    :goto_2
    const/16 v0, 0xe

    .line 374
    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto :goto_4

    .line 375
    :cond_4
    iget v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQp:I

    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 376
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v4, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0xc

    .line 378
    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 379
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {v0, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    iget-object v3, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQu:Landroid/view/Window;

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    invoke-static {v3}, Ldef/bhm;->gs(Landroid/content/Context;)I

    move-result v3

    goto :goto_3

    :cond_5
    const/4 v3, 0x0

    :goto_3
    add-int/2addr v0, v3

    iput v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    goto :goto_4

    .line 381
    :cond_6
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v4, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 383
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v0

    iput v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 385
    :goto_4
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQo:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v2, :cond_7

    .line 386
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQo:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQn:Landroid/widget/RelativeLayout;

    if-eq v0, v1, :cond_7

    .line 387
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQo:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 388
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQo:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 389
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQn:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQo:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    goto :goto_5

    :cond_7
    if-nez v2, :cond_8

    .line 390
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQo:Landroid/view/View;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    if-eq v0, v1, :cond_8

    .line 391
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQo:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 392
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQo:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 393
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQo:Landroid/view/View;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;->addView(Landroid/view/View;)V

    :cond_8
    :goto_5
    return-void
.end method

.method private atb()Landroid/widget/RelativeLayout$LayoutParams;
    .locals 3

    .line 425
    sget v0, Lcom/mimikko/mimikkoui/task/d$i;->guide_hot_image:I

    .line 426
    iget v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQf:I

    iget-object v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQe:Landroid/graphics/Point;

    invoke-direct {p0, v0, v1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(IILandroid/graphics/Point;)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object v0

    .line 428
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQc:Landroid/widget/ImageView;

    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/widget/RelativeLayout$LayoutParams;Landroid/view/View;)V

    return-object v0
.end method

.method private atc()Landroid/widget/RelativeLayout$LayoutParams;
    .locals 3

    .line 433
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQd:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    sget v0, Lcom/mimikko/mimikkoui/task/d$i;->guide_hot_next_image:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/mimikko/mimikkoui/task/d$i;->guide_hot_image:I

    .line 434
    :goto_0
    iget v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQj:I

    iget-object v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQi:Landroid/graphics/Point;

    invoke-direct {p0, v0, v1, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(IILandroid/graphics/Point;)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object v0

    .line 435
    iget v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQk:I

    if-eqz v1, :cond_1

    .line 436
    iget v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQk:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 438
    :cond_1
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/widget/RelativeLayout$LayoutParams;Landroid/view/View;)V

    return-object v0
.end method

.method private atd()V
    .locals 10

    .line 550
    iget v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQj:I

    const/4 v1, 0x1

    .line 552
    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v2

    const/16 v3, 0x10

    const/4 v4, 0x2

    if-eqz v2, :cond_0

    .line 553
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQi:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    if-nez v0, :cond_c

    :goto_0
    const/4 v3, 0x1

    goto/16 :goto_7

    .line 556
    :cond_0
    invoke-direct {p0, v0, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 557
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQi:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    if-nez v0, :cond_c

    :goto_1
    const/4 v3, 0x2

    goto/16 :goto_7

    :cond_1
    const/16 v2, 0x4000

    .line 560
    invoke-direct {p0, v0, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    .line 561
    invoke-virtual {v0}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v0

    if-lez v0, :cond_c

    .line 563
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQd:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQd:Landroid/graphics/drawable/Drawable;

    goto :goto_2

    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPZ:Landroid/graphics/drawable/Drawable;

    .line 564
    :goto_2
    iget-object v5, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQd:Landroid/graphics/drawable/Drawable;

    if-eqz v5, :cond_3

    iget-object v5, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQe:Landroid/graphics/Point;

    goto :goto_3

    :cond_3
    iget-object v5, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQa:Landroid/graphics/Point;

    .line 565
    :goto_3
    iget-object v6, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQd:Landroid/graphics/drawable/Drawable;

    if-eqz v6, :cond_4

    iget v6, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQf:I

    goto :goto_4

    :cond_4
    iget v6, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQb:I

    :goto_4
    const/4 v7, -0x1

    .line 568
    invoke-direct {p0, v6, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 569
    iget v7, v5, Landroid/graphics/Point;->x:I

    goto/16 :goto_6

    .line 570
    :cond_5
    invoke-direct {p0, v6, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 571
    iget-object v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mParent:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getWidth()I

    move-result v2

    iget v5, v5, Landroid/graphics/Point;->x:I

    sub-int/2addr v2, v5

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    sub-int v7, v2, v5

    goto :goto_6

    .line 572
    :cond_6
    invoke-direct {p0, v6, v3}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 573
    iget-object v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mParent:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v6

    sub-int/2addr v2, v6

    div-int/2addr v2, v4

    iget v5, v5, Landroid/graphics/Point;->x:I

    sub-int v7, v2, v5

    goto :goto_6

    .line 574
    :cond_7
    invoke-direct {p0, v6, v2}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v2

    if-eqz v2, :cond_a

    iget-object v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQd:Landroid/graphics/drawable/Drawable;

    if-ne v0, v2, :cond_a

    .line 577
    iget v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQb:I

    invoke-direct {p0, v2, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 578
    iget-object v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQa:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    goto :goto_5

    .line 579
    :cond_8
    iget v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQb:I

    invoke-direct {p0, v2, v4}, Lcom/mimikko/mimikkoui/task/ui/b;->bK(II)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 580
    iget-object v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mParent:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getWidth()I

    move-result v2

    div-int/2addr v2, v4

    iget-object v5, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPZ:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    div-int/2addr v5, v4

    sub-int/2addr v2, v5

    goto :goto_5

    .line 582
    :cond_9
    iget-object v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mParent:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getWidth()I

    move-result v2

    iget-object v5, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPZ:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    sub-int/2addr v2, v5

    iget-object v5, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQa:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->x:I

    sub-int/2addr v2, v5

    .line 584
    :goto_5
    iget-object v5, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPZ:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    div-int/2addr v5, v4

    add-int/2addr v2, v5

    iget-object v5, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQd:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    div-int/2addr v5, v4

    sub-int v7, v2, v5

    :cond_a
    :goto_6
    if-lez v7, :cond_c

    .line 587
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    div-int/2addr v0, v4

    add-int/2addr v7, v0

    .line 588
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v0

    .line 589
    iget-object v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    .line 590
    div-int/2addr v0, v4

    sub-int v5, v7, v0

    const/16 v6, 0x12

    const/4 v8, 0x5

    const/4 v9, 0x0

    if-gt v5, v8, :cond_b

    const/16 v0, 0x14

    .line 592
    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 593
    invoke-virtual {v2, v6}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    .line 594
    invoke-virtual {v2, v9}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    goto/16 :goto_0

    :cond_b
    add-int/2addr v7, v0

    .line 596
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mParent:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    sub-int/2addr v0, v8

    if-lt v7, v0, :cond_c

    const/16 v0, 0x15

    .line 598
    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 599
    invoke-virtual {v2, v6}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    .line 600
    invoke-virtual {v2, v9}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    .line 601
    invoke-virtual {v2, v9}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginEnd(I)V

    goto/16 :goto_1

    .line 609
    :cond_c
    :goto_7
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-ne v3, v1, :cond_d

    const-string v1, "GuideMask"

    const-string v2, "adjustTipTextView start"

    .line 611
    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 612
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    sget v2, Lcom/mimikko/mimikkoui/task/d$h;->bg_guide_tip_text_left:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 613
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    sget v2, Lcom/mimikko/mimikkoui/task/d$g;->guide_bg_corner_padding_edge:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    .line 614
    invoke-virtual {v3}, Landroid/widget/TextView;->getPaddingTop()I

    move-result v3

    sget v4, Lcom/mimikko/mimikkoui/task/d$g;->guide_bg_corner_padding_full:I

    .line 615
    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iget-object v4, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    .line 616
    invoke-virtual {v4}, Landroid/widget/TextView;->getPaddingBottom()I

    move-result v4

    .line 613
    invoke-virtual {v1, v2, v3, v0, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    goto :goto_8

    :cond_d
    if-ne v3, v4, :cond_e

    const-string v1, "GuideMask"

    const-string v2, "adjustTipTextView end"

    .line 618
    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 619
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    sget v2, Lcom/mimikko/mimikkoui/task/d$h;->bg_guide_tip_text_right:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 620
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    sget v2, Lcom/mimikko/mimikkoui/task/d$g;->guide_bg_corner_padding_full:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    .line 621
    invoke-virtual {v3}, Landroid/widget/TextView;->getPaddingTop()I

    move-result v3

    sget v4, Lcom/mimikko/mimikkoui/task/d$g;->guide_bg_corner_padding_edge:I

    .line 622
    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iget-object v4, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    .line 623
    invoke-virtual {v4}, Landroid/widget/TextView;->getPaddingBottom()I

    move-result v4

    .line 620
    invoke-virtual {v1, v2, v3, v0, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    goto :goto_8

    .line 625
    :cond_e
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    sget v2, Lcom/mimikko/mimikkoui/task/d$h;->bg_guide_tip_text:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 626
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    sget v2, Lcom/mimikko/mimikkoui/task/d$g;->guide_bg_corner_padding_full:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    .line 627
    invoke-virtual {v3}, Landroid/widget/TextView;->getPaddingTop()I

    move-result v3

    sget v4, Lcom/mimikko/mimikkoui/task/d$g;->guide_bg_corner_padding_full:I

    .line 628
    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iget-object v4, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    .line 629
    invoke-virtual {v4}, Landroid/widget/TextView;->getPaddingBottom()I

    move-result v4

    .line 626
    invoke-virtual {v1, v2, v3, v0, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    :goto_8
    return-void
.end method

.method private ate()V
    .locals 2

    const-string v0, "GuideMask"

    const-string v1, "removeGuide: "

    .line 635
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 636
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPI:Lcom/mimikko/mimikkoui/task/TaskEvent;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->d(Lcom/mimikko/mimikkoui/task/TaskEvent;)Z

    .line 637
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/b;->atg()V

    return-void
.end method

.method private atf()V
    .locals 5

    .line 641
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQv:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPX:J

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const-string v0, "GuideMask"

    .line 642
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "finishGuideStep too short in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPX:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 645
    :cond_0
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->HG:Z

    if-eqz v0, :cond_1

    const-string v0, "GuideMask"

    const-string v1, "finishGuideStep is mIsAnimating"

    .line 646
    invoke-static {v0, v1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 649
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQs:Lcom/mimikko/mimikkoui/task/ui/d;

    if-eqz v0, :cond_3

    .line 650
    new-instance v0, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$b$wDOV-jPNXIU_EPJVft6_QvH1fTk;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$b$wDOV-jPNXIU_EPJVft6_QvH1fTk;-><init>(Lcom/mimikko/mimikkoui/task/ui/b;)V

    .line 652
    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQy:Z

    if-eqz v1, :cond_2

    .line 653
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->C(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_2
    const/4 v1, 0x1

    .line 655
    iput-boolean v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->HG:Z

    .line 656
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQn:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    .line 657
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x1f4

    .line 658
    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$b$SeGn5FLEQBR_pp1ECOqm1dwkIuM;

    invoke-direct {v2, p0, v0}, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$b$SeGn5FLEQBR_pp1ECOqm1dwkIuM;-><init>(Lcom/mimikko/mimikkoui/task/ui/b;Ljava/lang/Runnable;)V

    .line 659
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    goto :goto_0

    .line 668
    :cond_3
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/b;->atg()V

    :goto_0
    return-void
.end method

.method private atg()V
    .locals 1

    const/4 v0, 0x0

    .line 673
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->C(Ljava/lang/Runnable;)V

    return-void
.end method

.method private ath()V
    .locals 3

    .line 696
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mParent:Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 697
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQu:Landroid/view/Window;

    if-eqz v0, :cond_0

    .line 698
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQu:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    .line 700
    :try_start_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "GuideMask"

    const-string v2, "removeView: "

    .line 702
    invoke-static {v1, v2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 705
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mParent:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 708
    :cond_1
    :goto_0
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/b;->b(Lcom/mimikko/mimikkoui/task/c;)V

    return-void
.end method

.method private ati()V
    .locals 3

    .line 735
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPI:Lcom/mimikko/mimikkoui/task/TaskEvent;

    iget v2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPV:I

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/TaskEvent;I)Z

    return-void
.end method

.method private synthetic atj()V
    .locals 2

    .line 650
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQs:Lcom/mimikko/mimikkoui/task/ui/d;

    iget v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPV:I

    add-int/lit8 v1, v1, 0x1

    invoke-interface {v0, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/d;->onNextStep(Lcom/mimikko/mimikkoui/task/ui/b;I)V

    return-void
.end method

.method private synthetic atk()V
    .locals 1

    const/4 v0, 0x0

    .line 323
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->HG:Z

    return-void
.end method

.method private bK(II)Z
    .locals 0

    and-int/2addr p1, p2

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private static synthetic bT(Landroid/view/View;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method private synthetic bU(Landroid/view/View;)V
    .locals 0

    .line 220
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/b;->atf()V

    return-void
.end method

.method private synthetic bV(Landroid/view/View;)V
    .locals 0

    .line 204
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/b;->ate()V

    return-void
.end method

.method private c(Landroid/graphics/Point;)Landroid/widget/RelativeLayout$LayoutParams;
    .locals 2

    .line 398
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x10

    .line 400
    invoke-direct {p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->nF(I)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xe

    .line 401
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 402
    iget v1, p1, Landroid/graphics/Point;->x:I

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    .line 403
    invoke-direct {p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->nF(I)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x15

    .line 404
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 405
    iget v1, p1, Landroid/graphics/Point;->x:I

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginEnd(I)V

    goto :goto_0

    :cond_1
    const/16 v1, 0x14

    .line 407
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 408
    iget v1, p1, Landroid/graphics/Point;->x:I

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    :goto_0
    const/16 v1, 0x20

    .line 411
    invoke-direct {p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->nF(I)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0xf

    .line 412
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 413
    iget p1, p1, Landroid/graphics/Point;->y:I

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    goto :goto_1

    :cond_2
    const/16 v1, 0x8

    .line 414
    invoke-direct {p0, v1}, Lcom/mimikko/mimikkoui/task/ui/b;->nF(I)Z

    move-result v1

    if-eqz v1, :cond_3

    const/16 v1, 0xc

    .line 415
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 416
    iget p1, p1, Landroid/graphics/Point;->y:I

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    goto :goto_1

    :cond_3
    const/16 v1, 0xa

    .line 418
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 419
    iget p1, p1, Landroid/graphics/Point;->y:I

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    :goto_1
    return-object v0
.end method

.method public static synthetic lambda$ADrqa48aQj4bxVl-cH7YdkMY7W8(Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/b;->atk()V

    return-void
.end method

.method public static synthetic lambda$JaEqLzHMTg4_tboJnOf0JuTTK1U(Landroid/view/View;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/task/ui/b;->bT(Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$SeGn5FLEQBR_pp1ECOqm1dwkIuM(Lcom/mimikko/mimikkoui/task/ui/b;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->E(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic lambda$jMuyBDEGAjNTxMEpXXW8QYy1698(Lcom/mimikko/mimikkoui/task/ui/b;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->D(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic lambda$jxDcP6hbxPqx_VKgCLE0eoBzwrY(Lcom/mimikko/mimikkoui/task/ui/b;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->bU(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$k3hHR4BAVqQUP7h6S_QskvCfLyk(Lcom/mimikko/mimikkoui/task/ui/b;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/task/ui/b;->bV(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$wDOV-jPNXIU_EPJVft6_QvH1fTk(Lcom/mimikko/mimikkoui/task/ui/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/b;->atj()V

    return-void
.end method

.method private nF(I)Z
    .locals 1

    .line 712
    iget v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQb:I

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;
    .locals 0
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 119
    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPZ:Landroid/graphics/drawable/Drawable;

    .line 120
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1, p3, p4}, Landroid/graphics/Point;-><init>(II)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQa:Landroid/graphics/Point;

    .line 121
    iput p2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQb:I

    return-object p0
.end method

.method public a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V
    .locals 1
    .param p1    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/task/ui/d;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 268
    invoke-virtual {p1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 271
    :cond_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const v0, 0x1020002

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/view/ViewGroup;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method public a(Landroid/view/ViewGroup;Lcom/mimikko/mimikkoui/task/ui/d;)V
    .locals 2
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/task/ui/d;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 226
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    if-nez v0, :cond_2

    .line 227
    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mParent:Landroid/view/ViewGroup;

    .line 228
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/b;->asX()Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    .line 229
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/c;)V

    .line 231
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQu:Landroid/view/Window;

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/b;->asY()Z

    move-result p1

    if-nez p1, :cond_1

    .line 232
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mParent:Landroid/view/ViewGroup;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    .line 234
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;->setAlpha(F)V

    .line 235
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQm:Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/task/ui/GuideMaskLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x1f4

    .line 236
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    .line 238
    :cond_2
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/task/ui/d;)V
    .locals 2

    .line 283
    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQs:Lcom/mimikko/mimikkoui/task/ui/d;

    .line 285
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPY:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPZ:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 286
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPY:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQa:Landroid/graphics/Point;

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->c(Landroid/graphics/Point;)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 288
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQd:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_0

    .line 290
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQd:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getLevel()I

    move-result p1

    .line 291
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQc:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 292
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQc:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQd:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 293
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQc:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/b;->atb()Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p1, :cond_1

    .line 295
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQc:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageLevel(I)V

    goto :goto_0

    .line 298
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQc:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 301
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQh:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 302
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/b;->atc()Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 303
    iget p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQl:I

    if-eqz p1, :cond_2

    .line 304
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQg:Landroid/widget/TextView;

    iget v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQj:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 306
    :cond_2
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/b;->atd()V

    .line 308
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/b;->ata()V

    .line 310
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/b;->asZ()V

    .line 312
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQw:Z

    if-eqz p1, :cond_3

    .line 313
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQv:J

    :cond_3
    const/4 p1, 0x1

    .line 315
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQw:Z

    .line 316
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/b;->ati()V

    .line 318
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQx:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_4

    .line 319
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->HG:Z

    .line 320
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQn:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 321
    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x1f4

    .line 322
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$b$ADrqa48aQj4bxVl-cH7YdkMY7W8;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$b$ADrqa48aQj4bxVl-cH7YdkMY7W8;-><init>(Lcom/mimikko/mimikkoui/task/ui/b;)V

    .line 323
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    goto :goto_1

    .line 325
    :cond_4
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQn:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->setAlpha(F)V

    :goto_1
    return-void
.end method

.method public aa(Landroid/app/Activity;)V
    .locals 1
    .param p1    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 275
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method

.method public asL()Lcom/mimikko/mimikkoui/task/TaskEvent;
    .locals 1

    .line 726
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPI:Lcom/mimikko/mimikkoui/task/TaskEvent;

    return-object v0
.end method

.method public asW()Lcom/mimikko/mimikkoui/task/ui/b;
    .locals 1

    const/4 v0, 0x1

    .line 191
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQy:Z

    return-object p0
.end method

.method public b(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;
    .locals 0
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 130
    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQd:Landroid/graphics/drawable/Drawable;

    .line 131
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1, p3, p4}, Landroid/graphics/Point;-><init>(II)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQe:Landroid/graphics/Point;

    .line 132
    iput p2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQf:I

    return-object p0
.end method

.method public c(Landroid/view/Window;)Lcom/mimikko/mimikkoui/task/ui/b;
    .locals 0

    .line 182
    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQu:Landroid/view/Window;

    return-object p0
.end method

.method public close()V
    .locals 0

    .line 731
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/task/ui/b;->atg()V

    return-void
.end method

.method public cz(J)Lcom/mimikko/mimikkoui/task/ui/b;
    .locals 0

    .line 108
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPX:J

    return-object p0
.end method

.method public d(Ljava/lang/String;III)Lcom/mimikko/mimikkoui/task/ui/b;
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 141
    iget v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQr:I

    invoke-static {p1, v0}, Ldef/bho;->B(Ljava/lang/String;I)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQh:Ljava/lang/CharSequence;

    .line 142
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1, p3, p4}, Landroid/graphics/Point;-><init>(II)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQi:Landroid/graphics/Point;

    .line 143
    iput p2, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQj:I

    return-object p0
.end method

.method public eB(Z)Lcom/mimikko/mimikkoui/task/ui/b;
    .locals 0

    .line 172
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQq:Z

    return-object p0
.end method

.method public eC(Z)Lcom/mimikko/mimikkoui/task/ui/b;
    .locals 0

    .line 177
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQt:Z

    return-object p0
.end method

.method public eD(Z)V
    .locals 0

    .line 739
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQw:Z

    return-void
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 721
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public nB(I)Lcom/mimikko/mimikkoui/task/ui/b;
    .locals 1

    .line 113
    iget v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPV:I

    if-eq v0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQx:Z

    .line 114
    iput p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cPV:I

    return-object p0
.end method

.method public nC(I)Lcom/mimikko/mimikkoui/task/ui/b;
    .locals 0

    .line 152
    iput p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQk:I

    return-object p0
.end method

.method public nD(I)Lcom/mimikko/mimikkoui/task/ui/b;
    .locals 0

    .line 157
    iput p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQl:I

    return-object p0
.end method

.method public nE(I)Lcom/mimikko/mimikkoui/task/ui/b;
    .locals 0

    .line 167
    iput p1, p0, Lcom/mimikko/mimikkoui/task/ui/b;->cQp:I

    return-object p0
.end method

.method public q(IIII)Lcom/mimikko/mimikkoui/task/ui/b;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 126
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    return-object p1
.end method

.method public r(IIII)Lcom/mimikko/mimikkoui/task/ui/b;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 137
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/mimikko/mimikkoui/task/ui/b;->b(Landroid/graphics/drawable/Drawable;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    return-object p1
.end method

.method public s(IIII)Lcom/mimikko/mimikkoui/task/ui/b;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 148
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/b;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/mimikko/mimikkoui/task/ui/b;->d(Ljava/lang/String;III)Lcom/mimikko/mimikkoui/task/ui/b;

    move-result-object p1

    return-object p1
.end method

.method public s(Landroid/view/ViewGroup;)V
    .locals 1
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 279
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/task/ui/b;->a(Landroid/view/ViewGroup;Lcom/mimikko/mimikkoui/task/ui/d;)V

    return-void
.end method
