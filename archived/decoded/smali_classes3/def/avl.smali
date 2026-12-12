.class public Ldef/avl;
.super Ljava/lang/Object;
.source "AnimationUtils.java"


# static fields
.field private static bUq:Ldef/avl;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/view/View;ILandroid/view/animation/Interpolator;)Landroid/animation/AnimatorSet;
    .locals 7

    .line 575
    sget-object v0, Landroid/view/View;->ROTATION:Landroid/util/Property;

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    invoke-static {p0, v0, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 577
    sget-object v2, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    new-array v3, v1, [F

    fill-array-data v3, :array_1

    invoke-static {p0, v2, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    .line 579
    sget-object v3, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    new-array v4, v1, [F

    fill-array-data v4, :array_2

    invoke-static {p0, v3, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    .line 581
    new-instance v4, Landroid/animation/AnimatorSet;

    invoke-direct {v4}, Landroid/animation/AnimatorSet;-><init>()V

    int-to-long v5, p1

    .line 582
    invoke-virtual {v4, v5, v6}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    if-eqz p2, :cond_0

    .line 584
    invoke-virtual {v4, p2}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    :cond_0
    const/4 p1, 0x3

    .line 586
    new-array p1, p1, [Landroid/animation/Animator;

    const/4 p2, 0x0

    aput-object v0, p1, p2

    const/4 p2, 0x1

    aput-object v2, p1, p2

    aput-object v3, p1, v1

    invoke-virtual {v4, p1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 587
    invoke-virtual {v4, p0}, Landroid/animation/AnimatorSet;->setTarget(Ljava/lang/Object;)V

    .line 588
    invoke-virtual {v4}, Landroid/animation/AnimatorSet;->start()V

    return-object v4

    nop

    :array_0
    .array-data 4
        0x0
        0x43b40000    # 360.0f
    .end array-data

    :array_1
    .array-data 4
        0x3dcccccd    # 0.1f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x3dcccccd    # 0.1f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static a(Landroid/os/Handler;Landroid/view/View;FILandroid/animation/Animator$AnimatorListener;Landroid/animation/ValueAnimator$AnimatorUpdateListener;Landroid/animation/TimeInterpolator;J)Landroid/animation/ValueAnimator;
    .locals 2

    const/4 v0, 0x2

    .line 452
    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p2, v0, v1

    const/4 p2, 0x1

    const/4 v1, 0x0

    aput v1, v0, p2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p2

    .line 453
    invoke-virtual {p2, p1}, Landroid/animation/ValueAnimator;->setTarget(Ljava/lang/Object;)V

    if-eqz p6, :cond_0

    .line 455
    invoke-virtual {p2, p6}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 457
    :cond_0
    new-instance p6, Ldef/avl$6;

    invoke-direct {p6, p0, p1}, Ldef/avl$6;-><init>(Landroid/os/Handler;Landroid/view/View;)V

    invoke-virtual {p2, p6}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    if-eqz p5, :cond_1

    .line 472
    invoke-virtual {p2, p5}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    :cond_1
    if-eqz p4, :cond_2

    .line 475
    invoke-virtual {p2, p4}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 477
    :cond_2
    invoke-virtual {p2, p7, p8}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    int-to-long p0, p3

    .line 478
    invoke-virtual {p2, p0, p1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-object p2
.end method

.method public static a(Landroid/view/View;FFFFIZILandroid/view/animation/Animation$AnimationListener;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 202
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 203
    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/animation/Animation;->cancel()V

    .line 205
    :cond_1
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    invoke-direct {v0, p1, p2, p3, p4}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    int-to-long p1, p5

    .line 206
    invoke-virtual {v0, p1, p2}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    .line 207
    invoke-virtual {v0, p6}, Landroid/view/animation/TranslateAnimation;->setFillAfter(Z)V

    if-eqz p8, :cond_2

    .line 209
    invoke-virtual {v0, p8}, Landroid/view/animation/TranslateAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    :cond_2
    int-to-long p1, p7

    .line 211
    invoke-virtual {v0, p1, p2}, Landroid/view/animation/TranslateAnimation;->setStartOffset(J)V

    .line 212
    invoke-virtual {p0, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public static a(Landroid/view/View;FFFFIZILandroid/view/animation/Animation$AnimationListener;Landroid/view/animation/Interpolator;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 219
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 220
    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/animation/Animation;->cancel()V

    .line 222
    :cond_1
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    invoke-direct {v0, p1, p2, p3, p4}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    int-to-long p1, p5

    .line 223
    invoke-virtual {v0, p1, p2}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    .line 224
    invoke-virtual {v0, p6}, Landroid/view/animation/TranslateAnimation;->setFillAfter(Z)V

    if-eqz p8, :cond_2

    .line 226
    invoke-virtual {v0, p8}, Landroid/view/animation/TranslateAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    :cond_2
    if-eqz p9, :cond_3

    .line 229
    invoke-virtual {v0, p9}, Landroid/view/animation/TranslateAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    :cond_3
    int-to-long p1, p7

    .line 231
    invoke-virtual {v0, p1, p2}, Landroid/view/animation/TranslateAnimation;->setStartOffset(J)V

    .line 232
    invoke-virtual {p0, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public static a(Landroid/view/View;FFFFJLandroid/view/animation/Animation$AnimationListener;)V
    .locals 2

    .line 534
    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 535
    new-instance v1, Landroid/view/animation/TranslateAnimation;

    invoke-direct {v1, p1, p2, p3, p4}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 536
    new-instance p1, Landroid/view/animation/AlphaAnimation;

    const/4 p2, 0x0

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-direct {p1, p2, p3}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 537
    invoke-virtual {v1, p5, p6}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    .line 538
    invoke-virtual {p1, p5, p6}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 539
    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 540
    invoke-virtual {v0, p1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    if-eqz p7, :cond_0

    .line 542
    invoke-virtual {v0, p7}, Landroid/view/animation/AnimationSet;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 544
    :cond_0
    invoke-virtual {p0, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public static a(Landroid/view/View;FFFFZJLandroid/view/animation/Interpolator;)V
    .locals 10

    move-object v0, p0

    move-object/from16 v1, p8

    if-nez v0, :cond_0

    return-void

    .line 308
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 309
    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/animation/Animation;->cancel()V

    .line 311
    :cond_1
    new-instance v2, Landroid/view/animation/ScaleAnimation;

    invoke-virtual {p0}, Landroid/view/View;->getPivotX()F

    move-result v8

    invoke-virtual {p0}, Landroid/view/View;->getPivotY()F

    move-result v9

    move-object v3, v2

    move v4, p1

    move v5, p2

    move v6, p3

    move v7, p4

    invoke-direct/range {v3 .. v9}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFFF)V

    move-wide/from16 v3, p6

    .line 312
    invoke-virtual {v2, v3, v4}, Landroid/view/animation/ScaleAnimation;->setDuration(J)V

    move v3, p5

    .line 313
    invoke-virtual {v2, p5}, Landroid/view/animation/ScaleAnimation;->setFillAfter(Z)V

    if-eqz v1, :cond_2

    .line 315
    invoke-virtual {v2, v1}, Landroid/view/animation/ScaleAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 317
    :cond_2
    invoke-virtual {p0, v2}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public static a(Landroid/view/View;FFFFZLandroid/view/animation/Interpolator;)V
    .locals 8

    if-nez p0, :cond_0

    return-void

    .line 292
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 293
    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/animation/Animation;->cancel()V

    .line 295
    :cond_1
    new-instance v0, Landroid/view/animation/ScaleAnimation;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v6, v1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v7, v1

    move-object v1, v0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v1 .. v7}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFFF)V

    const-wide/16 p1, 0x12c

    .line 296
    invoke-virtual {v0, p1, p2}, Landroid/view/animation/ScaleAnimation;->setDuration(J)V

    .line 297
    invoke-virtual {v0, p5}, Landroid/view/animation/ScaleAnimation;->setFillAfter(Z)V

    if-eqz p6, :cond_2

    .line 299
    invoke-virtual {v0, p6}, Landroid/view/animation/ScaleAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 301
    :cond_2
    invoke-virtual {p0, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public static a(Landroid/view/View;FFJI)V
    .locals 9

    .line 562
    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 563
    new-instance v1, Landroid/view/animation/ScaleAnimation;

    invoke-direct {v1, p1, p2, p1, p2}, Landroid/view/animation/ScaleAnimation;-><init>(FFFF)V

    .line 564
    new-instance p1, Landroid/view/animation/RotateAnimation;

    const/4 v3, 0x0

    const/high16 v4, 0x43b40000    # 360.0f

    const/4 v5, 0x1

    const/high16 v6, 0x3f000000    # 0.5f

    const/4 v7, 0x1

    const/high16 v8, 0x3f000000    # 0.5f

    move-object v2, p1

    invoke-direct/range {v2 .. v8}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    .line 565
    invoke-virtual {p1, p5}, Landroid/view/animation/RotateAnimation;->setRepeatCount(I)V

    int-to-long v2, p5

    .line 566
    div-long v2, p3, v2

    invoke-virtual {p1, v2, v3}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    .line 567
    invoke-virtual {v1, p3, p4}, Landroid/view/animation/ScaleAnimation;->setDuration(J)V

    .line 569
    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 570
    invoke-virtual {v0, p1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 571
    invoke-virtual {p0, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public static a(Landroid/view/View;FFJJLandroid/view/animation/Interpolator;Landroid/view/animation/Animation$AnimationListener;)V
    .locals 11

    move-object v0, p0

    move-object/from16 v1, p7

    move-object/from16 v2, p8

    if-nez v0, :cond_0

    return-void

    .line 83
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 84
    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/animation/Animation;->cancel()V

    .line 86
    :cond_1
    new-instance v3, Landroid/view/animation/RotateAnimation;

    const/4 v7, 0x1

    const/high16 v8, 0x3f000000    # 0.5f

    const/4 v9, 0x1

    const/high16 v10, 0x3f000000    # 0.5f

    move-object v4, v3

    move v5, p1

    move v6, p2

    invoke-direct/range {v4 .. v10}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    if-eqz v1, :cond_2

    .line 88
    invoke-virtual {v3, v1}, Landroid/view/animation/RotateAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    :cond_2
    move-wide v4, p3

    .line 91
    invoke-virtual {v3, p3, p4}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    const/4 v1, 0x0

    .line 92
    invoke-virtual {v3, v1}, Landroid/view/animation/RotateAnimation;->setFillAfter(Z)V

    move-wide/from16 v4, p5

    .line 93
    invoke-virtual {v3, v4, v5}, Landroid/view/animation/RotateAnimation;->setStartOffset(J)V

    if-eqz v2, :cond_3

    .line 95
    invoke-virtual {v3, v2}, Landroid/view/animation/RotateAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 97
    :cond_3
    invoke-virtual {p0, v3}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public static a(Landroid/view/View;FFLandroid/view/animation/Animation$AnimationListener;)V
    .locals 7

    .line 514
    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 515
    new-instance v2, Landroid/view/animation/TranslateAnimation;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v3, p1, p2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 516
    new-instance p1, Landroid/view/animation/AlphaAnimation;

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-direct {p1, v3, p2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 517
    new-instance v4, Landroid/view/animation/AlphaAnimation;

    invoke-direct {v4, p2, v3}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    const-wide/16 v5, 0x7d0

    .line 518
    invoke-virtual {v2, v5, v6}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    const-wide/16 v5, 0x1f4

    .line 519
    invoke-virtual {p1, v5, v6}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    const-wide/16 v5, 0x190

    .line 520
    invoke-virtual {v4, v5, v6}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    const-wide/16 v5, 0x640

    .line 521
    invoke-virtual {v4, v5, v6}, Landroid/view/animation/AlphaAnimation;->setStartOffset(J)V

    .line 522
    invoke-virtual {v0, p1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 523
    invoke-virtual {v0, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 524
    invoke-virtual {v0, v4}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    const/4 p1, 0x1

    .line 525
    invoke-virtual {v0, p1}, Landroid/view/animation/AnimationSet;->setRepeatCount(I)V

    .line 526
    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->setFillAfter(Z)V

    if-eqz p3, :cond_0

    .line 528
    invoke-virtual {v0, p3}, Landroid/view/animation/AnimationSet;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 530
    :cond_0
    invoke-virtual {p0, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public static a(Landroid/view/View;FIZ)V
    .locals 9

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move v3, p1

    move v5, p2

    move v6, p3

    .line 109
    invoke-static/range {v0 .. v8}, Ldef/avl;->a(Landroid/view/View;FFFFIZILandroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static a(Landroid/view/View;FIZLandroid/view/animation/Animation$AnimationListener;)V
    .locals 9

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move v4, p1

    move v5, p2

    move v6, p3

    move-object v8, p4

    .line 158
    invoke-static/range {v0 .. v8}, Ldef/avl;->a(Landroid/view/View;FFFFIZILandroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static a(Landroid/view/View;FZ)V
    .locals 9

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x12c

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move v3, p1

    move v6, p2

    .line 105
    invoke-static/range {v0 .. v8}, Ldef/avl;->a(Landroid/view/View;FFFFIZILandroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static a(Landroid/view/View;FZI)V
    .locals 9

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move v3, p1

    move v5, p3

    move v6, p2

    .line 143
    invoke-static/range {v0 .. v8}, Ldef/avl;->a(Landroid/view/View;FFFFIZILandroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static a(Landroid/view/View;FZILandroid/view/animation/Animation$AnimationListener;)V
    .locals 9

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move v4, p1

    move v5, p3

    move v6, p2

    move-object v8, p4

    .line 128
    invoke-static/range {v0 .. v8}, Ldef/avl;->a(Landroid/view/View;FFFFIZILandroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static a(Landroid/view/View;FZLandroid/view/animation/Animation$AnimationListener;)V
    .locals 9

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x12c

    const/4 v7, 0x0

    move-object v0, p0

    move v3, p1

    move v6, p2

    move-object v8, p3

    .line 117
    invoke-static/range {v0 .. v8}, Ldef/avl;->a(Landroid/view/View;FFFFIZILandroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static a(Landroid/view/View;FZLandroid/view/animation/Interpolator;)V
    .locals 10

    neg-float v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x3e8

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move v6, p2

    move-object v9, p3

    .line 166
    invoke-static/range {v0 .. v9}, Ldef/avl;->a(Landroid/view/View;FFFFIZILandroid/view/animation/Animation$AnimationListener;Landroid/view/animation/Interpolator;)V

    return-void
.end method

.method public static a(Landroid/view/View;IIIILandroid/view/animation/Interpolator;Landroid/animation/Animator$AnimatorListener;)V
    .locals 3

    int-to-float p1, p1

    .line 603
    invoke-virtual {p0, p1}, Landroid/view/View;->setX(F)V

    .line 604
    sget-object p1, Landroid/view/View;->X:Landroid/util/Property;

    const/4 v0, 0x2

    new-array v0, v0, [F

    invoke-virtual {p0}, Landroid/view/View;->getX()F

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    int-to-float p2, p2

    const/4 v1, 0x1

    aput p2, v0, v1

    invoke-static {p0, p1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    int-to-long p1, p3

    .line 605
    invoke-virtual {p0, p1, p2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    int-to-long p1, p4

    .line 606
    invoke-virtual {p0, p1, p2}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    if-eqz p5, :cond_0

    .line 608
    invoke-virtual {p0, p5}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    :cond_0
    if-eqz p6, :cond_1

    .line 611
    invoke-virtual {p0, p6}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 613
    :cond_1
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method public static a(Landroid/view/View;IIILandroid/animation/Animator$AnimatorListener;Landroid/animation/ValueAnimator$AnimatorUpdateListener;Landroid/animation/TimeInterpolator;J)V
    .locals 2

    const/4 v0, 0x2

    .line 377
    new-array v0, v0, [F

    int-to-float p1, p1

    const/4 v1, 0x0

    aput p1, v0, v1

    int-to-float p1, p2

    const/4 p2, 0x1

    aput p1, v0, p2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 378
    invoke-virtual {p1, p0}, Landroid/animation/ValueAnimator;->setTarget(Ljava/lang/Object;)V

    if-eqz p6, :cond_0

    .line 380
    invoke-virtual {p1, p6}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 382
    :cond_0
    new-instance p2, Ldef/avl$3;

    invoke-direct {p2, p0}, Ldef/avl$3;-><init>(Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    if-eqz p5, :cond_1

    .line 392
    invoke-virtual {p1, p5}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    :cond_1
    if-eqz p4, :cond_2

    .line 395
    invoke-virtual {p1, p4}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 397
    :cond_2
    invoke-virtual {p1, p7, p8}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    int-to-long p2, p3

    .line 398
    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public static a(Landroid/view/View;IIILandroid/view/animation/Interpolator;)V
    .locals 4

    .line 593
    sget-object v0, Landroid/view/View;->ROTATION:Landroid/util/Property;

    const/4 v1, 0x2

    new-array v1, v1, [F

    invoke-virtual {p0}, Landroid/view/View;->getRotation()F

    move-result v2

    const/4 v3, 0x0

    aput v2, v1, v3

    int-to-float p1, p1

    const/4 v2, 0x1

    aput p1, v1, v2

    invoke-static {p0, v0, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    int-to-long p1, p2

    .line 594
    invoke-virtual {p0, p1, p2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    if-eqz p4, :cond_0

    .line 596
    invoke-virtual {p0, p4}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    :cond_0
    int-to-long p1, p3

    .line 598
    invoke-virtual {p0, p1, p2}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 599
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method public static a(Landroid/view/View;ILandroid/animation/Animator$AnimatorListener;)V
    .locals 7

    .line 351
    new-instance v4, Landroid/view/animation/OvershootInterpolator;

    invoke-direct {v4}, Landroid/view/animation/OvershootInterpolator;-><init>()V

    const/4 v3, 0x0

    const-wide/16 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    invoke-static/range {v0 .. v6}, Ldef/avl;->a(Landroid/view/View;ILandroid/animation/Animator$AnimatorListener;Landroid/animation/ValueAnimator$AnimatorUpdateListener;Landroid/animation/TimeInterpolator;J)V

    return-void
.end method

.method public static a(Landroid/view/View;ILandroid/animation/Animator$AnimatorListener;Landroid/animation/ValueAnimator$AnimatorUpdateListener;Landroid/animation/TimeInterpolator;J)V
    .locals 1

    const/4 v0, 0x2

    .line 355
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 356
    invoke-virtual {v0, p0}, Landroid/animation/ValueAnimator;->setTarget(Ljava/lang/Object;)V

    .line 357
    invoke-virtual {v0, p4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 358
    new-instance p4, Ldef/avl$2;

    invoke-direct {p4, p0}, Ldef/avl$2;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, p4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    if-eqz p3, :cond_0

    .line 369
    invoke-virtual {v0, p3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 371
    :cond_0
    invoke-virtual {v0, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 372
    invoke-virtual {v0, p5, p6}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    int-to-long p0, p1

    .line 373
    invoke-virtual {v0, p0, p1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x40400000    # 3.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static a(Landroid/view/View;ILandroid/view/animation/Animation$AnimationListener;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    .line 260
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 261
    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/animation/Animation;->cancel()V

    .line 263
    :cond_1
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    int-to-long v1, p1

    .line 264
    invoke-virtual {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    if-eqz p2, :cond_2

    .line 267
    invoke-virtual {v0, p2}, Landroid/view/animation/AlphaAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 269
    :cond_2
    invoke-virtual {p0, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public static a(Landroid/view/View;Landroid/animation/Animator$AnimatorListener;)V
    .locals 7

    .line 347
    new-instance v4, Landroid/view/animation/OvershootInterpolator;

    invoke-direct {v4}, Landroid/view/animation/OvershootInterpolator;-><init>()V

    const/16 v1, 0x12c

    const/4 v3, 0x0

    const-wide/16 v5, 0x0

    move-object v0, p0

    move-object v2, p1

    invoke-static/range {v0 .. v6}, Ldef/avl;->a(Landroid/view/View;ILandroid/animation/Animator$AnimatorListener;Landroid/animation/ValueAnimator$AnimatorUpdateListener;Landroid/animation/TimeInterpolator;J)V

    return-void
.end method

.method public static a(Landroid/view/View;Landroid/view/animation/Animation$AnimationListener;)V
    .locals 1

    const/16 v0, 0x12c

    .line 277
    invoke-static {p0, v0, p1}, Ldef/avl;->a(Landroid/view/View;ILandroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static aH(Landroid/view/View;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    .line 48
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 49
    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/animation/Animation;->cancel()V

    :cond_1
    const/4 v0, 0x0

    .line 51
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 52
    new-instance v1, Landroid/view/animation/AlphaAnimation;

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 53
    new-instance v2, Landroid/view/animation/CycleInterpolator;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {v2, v3}, Landroid/view/animation/CycleInterpolator;-><init>(F)V

    invoke-virtual {v1, v2}, Landroid/view/animation/AlphaAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    const-wide/16 v2, 0x1388

    .line 54
    invoke-virtual {v1, v2, v3}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    const/4 v2, 0x1

    .line 55
    invoke-virtual {v1, v2}, Landroid/view/animation/AlphaAnimation;->setFillAfter(Z)V

    .line 56
    invoke-virtual {v1, v0}, Landroid/view/animation/AlphaAnimation;->setFillEnabled(Z)V

    .line 57
    invoke-virtual {p0, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public static aI(Landroid/view/View;)Landroid/view/animation/RotateAnimation;
    .locals 8

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 68
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 69
    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/animation/Animation;->cancel()V

    .line 71
    :cond_1
    new-instance v0, Landroid/view/animation/RotateAnimation;

    const/4 v2, 0x0

    const/high16 v3, 0x43b40000    # 360.0f

    const/4 v4, 0x1

    const/high16 v5, 0x3f000000    # 0.5f

    const/4 v6, 0x1

    const/high16 v7, 0x3f000000    # 0.5f

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    .line 72
    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/animation/RotateAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    const/4 v1, -0x1

    .line 73
    invoke-virtual {v0, v1}, Landroid/view/animation/RotateAnimation;->setRepeatCount(I)V

    const-wide/16 v1, 0xfa0

    .line 74
    invoke-virtual {v0, v1, v2}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    .line 75
    invoke-virtual {p0, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-object v0
.end method

.method public static aJ(Landroid/view/View;)V
    .locals 1

    const/16 v0, 0x12c

    .line 240
    invoke-static {p0, v0}, Ldef/avl;->l(Landroid/view/View;I)V

    return-void
.end method

.method public static aaF()Ldef/avl;
    .locals 1

    .line 34
    sget-object v0, Ldef/avl;->bUq:Ldef/avl;

    if-nez v0, :cond_0

    .line 35
    new-instance v0, Ldef/avl;

    invoke-direct {v0}, Ldef/avl;-><init>()V

    sput-object v0, Ldef/avl;->bUq:Ldef/avl;

    .line 37
    :cond_0
    sget-object v0, Ldef/avl;->bUq:Ldef/avl;

    return-object v0
.end method

.method public static b(Landroid/os/Handler;Landroid/view/View;FILandroid/animation/Animator$AnimatorListener;Landroid/animation/ValueAnimator$AnimatorUpdateListener;Landroid/animation/TimeInterpolator;J)Landroid/animation/ValueAnimator;
    .locals 2

    const/4 v0, 0x2

    .line 483
    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p2, v0, v1

    const/4 p2, 0x1

    const/high16 v1, 0x3f800000    # 1.0f

    aput v1, v0, p2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p2

    .line 484
    invoke-virtual {p2, p1}, Landroid/animation/ValueAnimator;->setTarget(Ljava/lang/Object;)V

    if-eqz p6, :cond_0

    .line 486
    invoke-virtual {p2, p6}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 488
    :cond_0
    new-instance p6, Ldef/avl$7;

    invoke-direct {p6, p0, p1}, Ldef/avl$7;-><init>(Landroid/os/Handler;Landroid/view/View;)V

    invoke-virtual {p2, p6}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    if-eqz p5, :cond_1

    .line 503
    invoke-virtual {p2, p5}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    :cond_1
    if-eqz p4, :cond_2

    .line 506
    invoke-virtual {p2, p4}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 508
    :cond_2
    invoke-virtual {p2, p7, p8}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    int-to-long p0, p3

    .line 509
    invoke-virtual {p2, p0, p1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-object p2
.end method

.method public static b(Landroid/view/View;FFFFJLandroid/view/animation/Animation$AnimationListener;)V
    .locals 2

    .line 548
    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 549
    new-instance v1, Landroid/view/animation/TranslateAnimation;

    invoke-direct {v1, p1, p2, p3, p4}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 550
    new-instance p1, Landroid/view/animation/AlphaAnimation;

    const/high16 p2, 0x3f800000    # 1.0f

    const/4 p3, 0x0

    invoke-direct {p1, p2, p3}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 551
    invoke-virtual {v1, p5, p6}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    .line 552
    invoke-virtual {p1, p5, p6}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 553
    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 554
    invoke-virtual {v0, p1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    if-eqz p7, :cond_0

    .line 556
    invoke-virtual {v0, p7}, Landroid/view/animation/AnimationSet;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 558
    :cond_0
    invoke-virtual {p0, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public static b(Landroid/view/View;FZ)V
    .locals 9

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/16 v5, 0x12c

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move v4, p1

    move v6, p2

    .line 125
    invoke-static/range {v0 .. v8}, Ldef/avl;->a(Landroid/view/View;FFFFIZILandroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static b(Landroid/view/View;FZI)V
    .locals 10

    const/4 v0, 0x0

    sub-float v3, v0, p1

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x3e8

    const/4 v9, 0x0

    move-object v1, p0

    move v7, p2

    move v8, p3

    .line 178
    invoke-static/range {v1 .. v9}, Ldef/avl;->a(Landroid/view/View;FFFFIZILandroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static b(Landroid/view/View;FZILandroid/view/animation/Animation$AnimationListener;)V
    .locals 9

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move v3, p1

    move v5, p3

    move v6, p2

    move-object v8, p4

    .line 146
    invoke-static/range {v0 .. v8}, Ldef/avl;->a(Landroid/view/View;FFFFIZILandroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static b(Landroid/view/View;FZLandroid/view/animation/Animation$AnimationListener;)V
    .locals 9

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/16 v5, 0x12c

    const/4 v7, 0x0

    move-object v0, p0

    move v4, p1

    move v6, p2

    move-object v8, p3

    .line 135
    invoke-static/range {v0 .. v8}, Ldef/avl;->a(Landroid/view/View;FFFFIZILandroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static b(Landroid/view/View;IIILandroid/animation/Animator$AnimatorListener;Landroid/animation/ValueAnimator$AnimatorUpdateListener;Landroid/animation/TimeInterpolator;J)V
    .locals 2

    const/4 v0, 0x2

    .line 402
    new-array v0, v0, [F

    int-to-float p1, p1

    const/4 v1, 0x0

    aput p1, v0, v1

    int-to-float p1, p2

    const/4 p2, 0x1

    aput p1, v0, p2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 403
    invoke-virtual {p1, p0}, Landroid/animation/ValueAnimator;->setTarget(Ljava/lang/Object;)V

    if-eqz p6, :cond_0

    .line 405
    invoke-virtual {p1, p6}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 407
    :cond_0
    new-instance p2, Ldef/avl$4;

    invoke-direct {p2, p0}, Ldef/avl$4;-><init>(Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    if-eqz p5, :cond_1

    .line 417
    invoke-virtual {p1, p5}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    :cond_1
    if-eqz p4, :cond_2

    .line 420
    invoke-virtual {p1, p4}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 422
    :cond_2
    invoke-virtual {p1, p7, p8}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    int-to-long p2, p3

    .line 423
    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public static c(Landroid/view/View;FF)V
    .locals 2

    const/4 v0, 0x2

    .line 327
    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p2, v0, p1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 328
    invoke-virtual {p1, p0}, Landroid/animation/ValueAnimator;->setTarget(Ljava/lang/Object;)V

    .line 330
    new-instance p2, Ldef/avl$1;

    invoke-direct {p2, p0}, Ldef/avl$1;-><init>(Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    const-wide/16 v0, 0x12c

    .line 339
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public static c(Landroid/view/View;FZ)V
    .locals 9

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x12c

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move v3, p1

    move v6, p2

    .line 139
    invoke-static/range {v0 .. v8}, Ldef/avl;->a(Landroid/view/View;FFFFIZILandroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static c(Landroid/view/View;FZILandroid/view/animation/Animation$AnimationListener;)V
    .locals 10

    const/4 v0, 0x0

    sub-float v3, v0, p1

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x3e8

    move-object v1, p0

    move v7, p2

    move v8, p3

    move-object v9, p4

    .line 186
    invoke-static/range {v1 .. v9}, Ldef/avl;->a(Landroid/view/View;FFFFIZILandroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static c(Landroid/view/View;FZLandroid/view/animation/Animation$AnimationListener;)V
    .locals 9

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/16 v5, 0x12c

    const/4 v7, 0x0

    move-object v0, p0

    move v4, p1

    move v6, p2

    move-object v8, p3

    .line 154
    invoke-static/range {v0 .. v8}, Ldef/avl;->a(Landroid/view/View;FFFFIZILandroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static c(Landroid/view/View;IIILandroid/animation/Animator$AnimatorListener;Landroid/animation/ValueAnimator$AnimatorUpdateListener;Landroid/animation/TimeInterpolator;J)V
    .locals 2

    const/4 v0, 0x2

    .line 427
    new-array v0, v0, [F

    int-to-float p1, p1

    const/4 v1, 0x0

    aput p1, v0, v1

    int-to-float p1, p2

    const/4 p2, 0x1

    aput p1, v0, p2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 428
    invoke-virtual {p1, p0}, Landroid/animation/ValueAnimator;->setTarget(Ljava/lang/Object;)V

    if-eqz p6, :cond_0

    .line 430
    invoke-virtual {p1, p6}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 432
    :cond_0
    new-instance p2, Ldef/avl$5;

    invoke-direct {p2, p0}, Ldef/avl$5;-><init>(Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    if-eqz p5, :cond_1

    .line 442
    invoke-virtual {p1, p5}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    :cond_1
    if-eqz p4, :cond_2

    .line 445
    invoke-virtual {p1, p4}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 447
    :cond_2
    invoke-virtual {p1, p7, p8}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    int-to-long p2, p3

    .line 448
    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public static d(Landroid/view/View;FZ)V
    .locals 9

    neg-float v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x3e8

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move v6, p2

    .line 162
    invoke-static/range {v0 .. v8}, Ldef/avl;->a(Landroid/view/View;FFFFIZILandroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static d(Landroid/view/View;FZLandroid/view/animation/Animation$AnimationListener;)V
    .locals 9

    neg-float v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x3e8

    const/4 v7, 0x0

    move-object v0, p0

    move v6, p2

    move-object v8, p3

    .line 170
    invoke-static/range {v0 .. v8}, Ldef/avl;->a(Landroid/view/View;FFFFIZILandroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static e(Landroid/view/View;FZ)V
    .locals 10

    const/4 v0, 0x0

    sub-float v3, v0, p1

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x3e8

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v1, p0

    move v7, p2

    .line 174
    invoke-static/range {v1 .. v9}, Ldef/avl;->a(Landroid/view/View;FFFFIZILandroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static e(Landroid/view/View;FZLandroid/view/animation/Animation$AnimationListener;)V
    .locals 10

    const/4 v0, 0x0

    sub-float v3, v0, p1

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x3e8

    const/4 v8, 0x0

    move-object v1, p0

    move v7, p2

    move-object v9, p3

    .line 182
    invoke-static/range {v1 .. v9}, Ldef/avl;->a(Landroid/view/View;FFFFIZILandroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static l(Landroid/view/View;I)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    .line 247
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 248
    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/animation/Animation;->cancel()V

    .line 250
    :cond_1
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    int-to-long v1, p1

    .line 251
    invoke-virtual {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 253
    invoke-virtual {p0, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method
