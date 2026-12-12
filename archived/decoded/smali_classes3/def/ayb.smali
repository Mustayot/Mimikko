.class public Ldef/ayb;
.super Lcom/android/launcher3/am;
.source "MimikkoLauncherStateTransitionAnimation.java"


# instance fields
.field private cku:I

.field private ckv:I

.field private ckw:I


# direct methods
.method public constructor <init>(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/allapps/d;)V
    .locals 1

    .line 53
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/am;-><init>(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/allapps/d;)V

    .line 54
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v0, Lcom/android/launcher3/ba$k;->config_overlayTransitionTime:I

    .line 55
    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p2

    iput p2, p0, Ldef/ayb;->cku:I

    .line 56
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/android/launcher3/ba$k;->config_mimikko_applist_animation_duration:I

    .line 57
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    iput p1, p0, Ldef/ayb;->ckv:I

    .line 58
    iget-object p1, p0, Ldef/ayb;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {p1}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Ldef/ayb;->ckw:I

    return-void
.end method

.method static synthetic a(Ldef/ayb;)Lcom/android/launcher3/Launcher;
    .locals 0

    .line 42
    iget-object p0, p0, Ldef/ayb;->pD:Lcom/android/launcher3/Launcher;

    return-object p0
.end method

.method private a(Lcom/android/launcher3/Workspace$State;)V
    .locals 1

    .line 469
    iget-object v0, p0, Ldef/ayb;->pD:Lcom/android/launcher3/Launcher;

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher;->b(Lcom/android/launcher3/Workspace$State;)V

    return-void
.end method

.method private a(ZLcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V
    .locals 14

    move-object v6, p0

    move-object/from16 v7, p5

    .line 518
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v8

    .line 519
    new-instance v9, Ldef/gl;

    invoke-direct {v9}, Ldef/gl;-><init>()V

    .line 521
    invoke-virtual {p0}, Ldef/ayb;->bh()V

    const/4 v3, 0x1

    move-object v0, p0

    move-object/from16 v1, p3

    move/from16 v2, p4

    move-object v4, v8

    move-object v5, v9

    .line 532
    invoke-virtual/range {v0 .. v5}, Ldef/ayb;->a(Lcom/android/launcher3/Workspace$State;ZZLandroid/animation/AnimatorSet;Ldef/gl;)V

    const/4 v0, 0x0

    if-eqz p4, :cond_0

    .line 535
    iget v1, v6, Ldef/ayb;->ckv:I

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 537
    :goto_0
    iget-object v2, v6, Ldef/ayb;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v2}, Lcom/android/launcher3/Launcher;->jr()Lcom/android/launcher3/BaseContainerView;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    .line 539
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getAppListContainer()Landroid/view/View;

    move-result-object v3

    const/high16 v4, 0x3f800000    # 1.0f

    .line 540
    invoke-virtual {v3, v4}, Landroid/view/View;->setScaleX(F)V

    .line 541
    invoke-virtual {v3, v4}, Landroid/view/View;->setScaleY(F)V

    const/4 v5, 0x0

    if-eqz p1, :cond_1

    .line 543
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getCurrentLauncherBackgroundWithoutSelf()V

    .line 544
    invoke-virtual {v3, v5}, Landroid/view/View;->setAlpha(F)V

    .line 545
    invoke-virtual {v2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->setVisibility(I)V

    .line 546
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->bringToFront()V

    .line 549
    :cond_1
    iget v10, v6, Ldef/ayb;->ckw:I

    const/4 v11, 0x4

    div-int/2addr v10, v11

    if-eqz p1, :cond_2

    int-to-float v12, v10

    goto :goto_1

    :cond_2
    const/4 v12, 0x0

    :goto_1
    if-eqz p1, :cond_3

    const/4 v10, 0x0

    goto :goto_2

    :cond_3
    int-to-float v10, v10

    :goto_2
    if-eqz p1, :cond_4

    const/4 v13, 0x0

    goto :goto_3

    :cond_4
    const/high16 v13, 0x3f800000    # 1.0f

    :goto_3
    if-eqz p1, :cond_5

    goto :goto_4

    :cond_5
    const/4 v4, 0x0

    .line 560
    :goto_4
    sget-object v5, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    const/4 v11, 0x2

    new-array v7, v11, [F

    aput v12, v7, v0

    const/4 v12, 0x1

    aput v10, v7, v12

    invoke-static {v5, v7}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v5

    .line 573
    sget-object v7, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v10, v11, [F

    aput v13, v10, v0

    aput v4, v10, v12

    invoke-static {v7, v10}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v4

    .line 577
    new-array v7, v11, [Landroid/animation/PropertyValuesHolder;

    aput-object v5, v7, v0

    aput-object v4, v7, v12

    invoke-static {v3, v7}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v4

    if-eqz p1, :cond_6

    .line 584
    new-instance v5, Landroid/support/v4/view/animation/LinearOutSlowInInterpolator;

    invoke-direct {v5}, Landroid/support/v4/view/animation/LinearOutSlowInInterpolator;-><init>()V

    invoke-virtual {v4, v5}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    goto :goto_5

    .line 586
    :cond_6
    new-instance v5, Landroid/support/v4/view/animation/LinearOutSlowInInterpolator;

    invoke-direct {v5}, Landroid/support/v4/view/animation/LinearOutSlowInInterpolator;-><init>()V

    invoke-virtual {v4, v5}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 587
    new-instance v5, Ldef/ayb$7;

    invoke-direct {v5, p0, v2}, Ldef/ayb$7;-><init>(Ldef/ayb;Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;)V

    invoke-virtual {v4, v5}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    :goto_5
    int-to-long v10, v1

    .line 595
    invoke-virtual {v4, v10, v11}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 596
    invoke-virtual {v8, v4}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 597
    invoke-virtual {v9, v3}, Ldef/gl;->addView(Landroid/view/View;)V

    if-eqz p1, :cond_7

    .line 600
    invoke-virtual {v2, v12}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->dJ(Z)Landroid/animation/Animator;

    move-result-object v1

    .line 601
    new-instance v3, Lcom/android/launcher3/ao;

    const/16 v4, 0x64

    invoke-direct {v3, v4, v0}, Lcom/android/launcher3/ao;-><init>(II)V

    invoke-virtual {v1, v3}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 602
    invoke-virtual {v1, v10, v11}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 603
    invoke-virtual {v8, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 604
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getBlurBackgroundView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v9, v0}, Ldef/gl;->addView(Landroid/view/View;)V

    goto :goto_6

    .line 606
    :cond_7
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getBlurBackgroundView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 609
    :goto_6
    iput-object v8, v6, Ldef/ayb;->Fg:Landroid/animation/AnimatorSet;

    .line 610
    iget-object v0, v6, Ldef/ayb;->Fg:Landroid/animation/AnimatorSet;

    invoke-virtual {v0, v9}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    if-eqz p4, :cond_8

    .line 613
    new-instance v0, Ldef/ayb$8;

    move-object/from16 v1, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p5

    invoke-direct {v0, p0, v4, v1, v3}, Ldef/ayb$8;-><init>(Ldef/ayb;Ljava/lang/Runnable;Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;)V

    invoke-virtual {v8, v0}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 629
    invoke-virtual {v8, v9}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    goto :goto_7

    :cond_8
    move-object/from16 v4, p5

    if-eqz v4, :cond_9

    .line 633
    invoke-interface/range {p5 .. p5}, Ljava/lang/Runnable;->run()V

    .line 636
    :cond_9
    :goto_7
    new-instance v0, Lcom/android/launcher3/am$b;

    invoke-direct {v0, p0, v8, v2}, Lcom/android/launcher3/am$b;-><init>(Lcom/android/launcher3/am;Landroid/animation/AnimatorSet;Landroid/view/View;)V

    invoke-virtual {v2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic b(Ldef/ayb;)Lcom/android/launcher3/Launcher;
    .locals 0

    .line 42
    iget-object p0, p0, Ldef/ayb;->pD:Lcom/android/launcher3/Launcher;

    return-object p0
.end method

.method static synthetic c(Ldef/ayb;)V
    .locals 0

    .line 42
    invoke-virtual {p0}, Ldef/ayb;->lt()V

    return-void
.end method

.method static synthetic d(Ldef/ayb;)V
    .locals 0

    .line 42
    invoke-virtual {p0}, Ldef/ayb;->lt()V

    return-void
.end method

.method static synthetic e(Ldef/ayb;)Lcom/android/launcher3/Launcher;
    .locals 0

    .line 42
    iget-object p0, p0, Ldef/ayb;->pD:Lcom/android/launcher3/Launcher;

    return-object p0
.end method

.method static synthetic f(Ldef/ayb;)Lcom/android/launcher3/Launcher;
    .locals 0

    .line 42
    iget-object p0, p0, Ldef/ayb;->pD:Lcom/android/launcher3/Launcher;

    return-object p0
.end method

.method static synthetic g(Ldef/ayb;)V
    .locals 0

    .line 42
    invoke-virtual {p0}, Ldef/ayb;->lt()V

    return-void
.end method

.method static synthetic h(Ldef/ayb;)V
    .locals 0

    .line 42
    invoke-virtual {p0}, Ldef/ayb;->lt()V

    return-void
.end method


# virtual methods
.method protected a(Landroid/view/View;Lcom/android/launcher3/BaseContainerView;ZILcom/android/launcher3/am$a;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p5

    .line 344
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v4

    .line 345
    iget-object v5, v0, Ldef/ayb;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v5}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    .line 346
    sget v6, Lcom/android/launcher3/ba$k;->config_overlayRevealTime:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v6

    .line 348
    sget v7, Lcom/android/launcher3/ba$k;->config_overlayItemsAlphaStagger:I

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v5

    .line 350
    new-instance v7, Ldef/gl;

    invoke-direct {v7}, Ldef/gl;-><init>()V

    if-eqz v1, :cond_0

    const/4 v10, 0x1

    goto :goto_0

    :cond_0
    const/4 v10, 0x0

    .line 356
    :goto_0
    invoke-virtual/range {p0 .. p0}, Ldef/ayb;->bh()V

    .line 358
    invoke-virtual/range {p2 .. p2}, Lcom/android/launcher3/BaseContainerView;->getContentView()Landroid/view/View;

    move-result-object v11

    .line 359
    sget-object v12, Lcom/android/launcher3/Workspace$State;->LAUNCHER_MENU_HIDE:Lcom/android/launcher3/Workspace$State;

    invoke-direct {v0, v12}, Ldef/ayb;->a(Lcom/android/launcher3/Workspace$State;)V

    if-eqz p3, :cond_5

    if-nez v10, :cond_1

    goto/16 :goto_2

    :cond_1
    if-nez p4, :cond_4

    .line 378
    invoke-virtual/range {p2 .. p2}, Lcom/android/launcher3/BaseContainerView;->getRevealView()Landroid/view/View;

    move-result-object v10

    .line 380
    invoke-virtual {v10}, Landroid/view/View;->getMeasuredWidth()I

    move-result v14

    .line 381
    invoke-virtual {v10}, Landroid/view/View;->getMeasuredHeight()I

    move-result v15

    const/4 v12, 0x2

    .line 382
    div-int/2addr v14, v12

    int-to-double v8, v14

    div-int/2addr v15, v12

    int-to-double v12, v15

    invoke-static {v8, v9, v12, v13}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    double-to-float v8, v8

    const/4 v9, 0x0

    .line 383
    invoke-virtual {v10, v9}, Landroid/view/View;->setVisibility(I)V

    const/4 v12, 0x0

    .line 384
    invoke-virtual {v10, v12}, Landroid/view/View;->setAlpha(F)V

    .line 385
    invoke-virtual {v10, v12}, Landroid/view/View;->setTranslationY(F)V

    .line 386
    invoke-virtual {v10, v12}, Landroid/view/View;->setTranslationX(F)V

    .line 390
    invoke-static {v10, v1}, Lcom/android/launcher3/bf;->b(Landroid/view/View;Landroid/view/View;)[I

    move-result-object v12

    .line 391
    iget v13, v3, Lcom/android/launcher3/am$a;->Fq:F

    .line 392
    aget v2, v12, v9

    int-to-float v2, v2

    const/16 v17, 0x1

    .line 393
    aget v12, v12, v17

    int-to-float v12, v12

    .line 396
    sget-object v0, Landroid/view/View;->ALPHA:Landroid/util/Property;

    move/from16 v18, v8

    move/from16 v19, v14

    const/4 v8, 0x2

    new-array v14, v8, [F

    aput v13, v14, v9

    const/high16 v13, 0x3f800000    # 1.0f

    aput v13, v14, v17

    .line 397
    invoke-static {v0, v14}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    .line 398
    sget-object v13, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    new-array v14, v8, [F

    aput v12, v14, v9

    const/16 v16, 0x0

    aput v16, v14, v17

    .line 399
    invoke-static {v13, v14}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v13

    .line 400
    sget-object v14, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    move/from16 v20, v15

    new-array v15, v8, [F

    aput v2, v15, v9

    aput v16, v15, v17

    .line 401
    invoke-static {v14, v15}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v2

    const/4 v14, 0x3

    .line 402
    new-array v14, v14, [Landroid/animation/PropertyValuesHolder;

    aput-object v0, v14, v9

    aput-object v13, v14, v17

    aput-object v2, v14, v8

    invoke-static {v10, v14}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    int-to-long v13, v6

    .line 404
    invoke-virtual {v0, v13, v14}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 405
    new-instance v2, Lcom/android/launcher3/ao;

    const/16 v6, 0x64

    invoke-direct {v2, v6, v9}, Lcom/android/launcher3/ao;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 408
    invoke-virtual {v7, v10}, Ldef/gl;->addView(Landroid/view/View;)V

    .line 409
    invoke-virtual {v4, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 412
    invoke-virtual {v11, v9}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x0

    .line 413
    invoke-virtual {v11, v0}, Landroid/view/View;->setAlpha(F)V

    .line 414
    invoke-virtual {v11, v12}, Landroid/view/View;->setTranslationY(F)V

    .line 415
    invoke-virtual {v7, v11}, Ldef/gl;->addView(Landroid/view/View;)V

    const-string v2, "translationY"

    const/4 v8, 0x2

    .line 418
    new-array v15, v8, [F

    aput v12, v15, v9

    const/4 v8, 0x1

    aput v0, v15, v8

    invoke-static {v11, v2, v15}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 420
    invoke-virtual {v0, v13, v14}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 421
    new-instance v2, Lcom/android/launcher3/ao;

    invoke-direct {v2, v6, v9}, Lcom/android/launcher3/ao;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    int-to-long v8, v5

    .line 422
    invoke-virtual {v0, v8, v9}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 423
    invoke-virtual {v4, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    const-string v0, "alpha"

    const/4 v2, 0x2

    .line 425
    new-array v2, v2, [F

    fill-array-data v2, :array_0

    invoke-static {v11, v0, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 426
    invoke-virtual {v0, v13, v14}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 427
    new-instance v2, Landroid/view/animation/AccelerateInterpolator;

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-direct {v2, v5}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 428
    invoke-virtual {v0, v8, v9}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 429
    invoke-virtual {v4, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 431
    invoke-virtual/range {p5 .. p5}, Lcom/android/launcher3/am$a;->lu()F

    move-result v0

    .line 432
    invoke-virtual {v3, v10, v1}, Lcom/android/launcher3/am$a;->a(Landroid/view/View;Landroid/view/View;)Landroid/animation/AnimatorListenerAdapter;

    move-result-object v1

    .line 435
    sget-boolean v2, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v2, :cond_3

    .line 436
    new-instance v2, Ldef/gm;

    move/from16 v8, v18

    move/from16 v5, v19

    move/from16 v15, v20

    invoke-direct {v2, v5, v15, v0, v8}, Ldef/gm;-><init>(IIFF)V

    .line 437
    invoke-virtual {v2, v10}, Ldef/gm;->H(Landroid/view/View;)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 438
    invoke-virtual {v0, v13, v14}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 439
    new-instance v2, Lcom/android/launcher3/ao;

    const/4 v5, 0x0

    invoke-direct {v2, v6, v5}, Lcom/android/launcher3/ao;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    if-eqz v1, :cond_2

    .line 441
    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 443
    :cond_2
    invoke-virtual {v4, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 446
    :cond_3
    new-instance v0, Ldef/ayb$6;

    move-object/from16 v1, p0

    invoke-direct {v0, v1, v10, v3}, Ldef/ayb$6;-><init>(Ldef/ayb;Landroid/view/View;Lcom/android/launcher3/am$a;)V

    invoke-virtual {v4, v0}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 459
    invoke-virtual/range {p2 .. p2}, Lcom/android/launcher3/BaseContainerView;->bringToFront()V

    move-object/from16 v0, p2

    const/4 v2, 0x0

    .line 460
    invoke-virtual {v0, v2}, Lcom/android/launcher3/BaseContainerView;->setVisibility(I)V

    .line 462
    invoke-virtual {v4, v7}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 463
    new-instance v2, Lcom/android/launcher3/am$b;

    invoke-direct {v2, v1, v4, v0}, Lcom/android/launcher3/am$b;-><init>(Lcom/android/launcher3/am;Landroid/animation/AnimatorSet;Landroid/view/View;)V

    invoke-virtual {v0, v2}, Lcom/android/launcher3/BaseContainerView;->post(Ljava/lang/Runnable;)Z

    .line 464
    iput-object v4, v1, Ldef/ayb;->Fg:Landroid/animation/AnimatorSet;

    goto :goto_1

    :cond_4
    move-object v1, v0

    :goto_1
    return-void

    :cond_5
    :goto_2
    move-object v1, v0

    move-object v0, v2

    const/4 v2, 0x0

    .line 364
    invoke-virtual {v0, v2}, Lcom/android/launcher3/BaseContainerView;->setTranslationX(F)V

    .line 365
    invoke-virtual {v0, v2}, Lcom/android/launcher3/BaseContainerView;->setTranslationY(F)V

    const/high16 v2, 0x3f800000    # 1.0f

    .line 366
    invoke-virtual {v0, v2}, Lcom/android/launcher3/BaseContainerView;->setScaleX(F)V

    .line 367
    invoke-virtual {v0, v2}, Lcom/android/launcher3/BaseContainerView;->setScaleY(F)V

    .line 368
    invoke-virtual {v0, v2}, Lcom/android/launcher3/BaseContainerView;->setAlpha(F)V

    const/4 v2, 0x0

    .line 369
    invoke-virtual {v0, v2}, Lcom/android/launcher3/BaseContainerView;->setVisibility(I)V

    .line 372
    invoke-virtual {v11, v2}, Landroid/view/View;->setVisibility(I)V

    .line 373
    invoke-virtual/range {p5 .. p5}, Lcom/android/launcher3/am$a;->lv()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method protected a(Landroid/view/View;Lcom/android/launcher3/BaseContainerView;ZILjava/lang/Runnable;Lcom/android/launcher3/am$a;)V
    .locals 23

    move-object/from16 v6, p0

    move-object/from16 v0, p1

    move-object/from16 v7, p2

    move-object/from16 v5, p6

    .line 188
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v8

    .line 189
    iget-object v1, v6, Ldef/ayb;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v1}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 190
    sget v2, Lcom/android/launcher3/ba$k;->config_overlayRevealTime:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    .line 191
    sget v3, Lcom/android/launcher3/ba$k;->config_overlayItemsAlphaStagger:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 193
    invoke-virtual/range {p2 .. p2}, Lcom/android/launcher3/BaseContainerView;->getRevealView()Landroid/view/View;

    move-result-object v3

    .line 194
    invoke-virtual/range {p2 .. p2}, Lcom/android/launcher3/BaseContainerView;->getContentView()Landroid/view/View;

    move-result-object v4

    .line 196
    new-instance v9, Ldef/gl;

    invoke-direct {v9}, Ldef/gl;-><init>()V

    if-eqz v0, :cond_0

    const/4 v12, 0x1

    goto :goto_0

    :cond_0
    const/4 v12, 0x0

    .line 202
    :goto_0
    invoke-virtual/range {p0 .. p0}, Ldef/ayb;->bh()V

    .line 203
    sget-object v13, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    invoke-direct {v6, v13}, Ldef/ayb;->a(Lcom/android/launcher3/Workspace$State;)V

    if-eqz p3, :cond_6

    if-nez v12, :cond_1

    goto/16 :goto_1

    :cond_1
    if-nez p4, :cond_5

    .line 221
    invoke-virtual/range {p2 .. p2}, Lcom/android/launcher3/BaseContainerView;->getVisibility()I

    move-result v12

    if-nez v12, :cond_4

    .line 222
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v12

    .line 223
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v13

    const/4 v14, 0x2

    .line 224
    div-int/2addr v12, v14

    int-to-double v10, v12

    div-int/2addr v13, v14

    int-to-double v14, v13

    invoke-static {v10, v11, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v10

    double-to-float v10, v10

    const/4 v11, 0x0

    .line 225
    invoke-virtual {v3, v11}, Landroid/view/View;->setVisibility(I)V

    const/high16 v14, 0x3f800000    # 1.0f

    .line 226
    invoke-virtual {v3, v14}, Landroid/view/View;->setAlpha(F)V

    const/4 v15, 0x0

    .line 227
    invoke-virtual {v3, v15}, Landroid/view/View;->setTranslationY(F)V

    .line 228
    invoke-virtual {v9, v3}, Ldef/gl;->addView(Landroid/view/View;)V

    .line 231
    invoke-static {v3, v0}, Lcom/android/launcher3/bf;->b(Landroid/view/View;Landroid/view/View;)[I

    move-result-object v16

    .line 232
    aget v14, v16, v11

    int-to-float v14, v14

    const/16 v18, 0x1

    .line 233
    aget v15, v16, v18

    int-to-float v15, v15

    .line 238
    new-instance v7, Lcom/android/launcher3/ao;

    move/from16 v19, v10

    const/16 v10, 0x64

    invoke-direct {v7, v10, v11}, Lcom/android/launcher3/ao;-><init>(II)V

    const-string v10, "translationY"

    move/from16 v20, v12

    move/from16 v21, v13

    const/4 v12, 0x2

    .line 239
    new-array v13, v12, [F

    const/4 v12, 0x0

    aput v12, v13, v11

    aput v15, v13, v18

    move v11, v15

    invoke-static {v3, v10, v13}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v10

    add-int/lit8 v13, v2, -0x10

    int-to-long v12, v13

    .line 241
    invoke-virtual {v10, v12, v13}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    add-int/lit8 v15, v1, 0x10

    move/from16 v22, v1

    int-to-long v0, v15

    .line 242
    invoke-virtual {v10, v0, v1}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 243
    invoke-virtual {v10, v7}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 244
    invoke-virtual {v8, v10}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    const-string v10, "translationX"

    const/4 v15, 0x2

    .line 246
    new-array v6, v15, [F

    const/4 v15, 0x0

    const/16 v16, 0x0

    aput v16, v6, v15

    const/4 v15, 0x1

    aput v14, v6, v15

    invoke-static {v3, v10, v6}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v6

    .line 248
    invoke-virtual {v6, v12, v13}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 249
    invoke-virtual {v6, v0, v1}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 250
    invoke-virtual {v6, v7}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 251
    invoke-virtual {v8, v6}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 254
    iget v6, v5, Lcom/android/launcher3/am$a;->Fq:F

    const/high16 v10, 0x3f800000    # 1.0f

    cmpl-float v6, v6, v10

    if-eqz v6, :cond_2

    const-string v6, "alpha"

    const/4 v14, 0x2

    .line 255
    new-array v15, v14, [F

    const/4 v14, 0x0

    aput v10, v15, v14

    iget v10, v5, Lcom/android/launcher3/am$a;->Fq:F

    const/4 v14, 0x1

    aput v10, v15, v14

    invoke-static {v3, v6, v15}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v6

    int-to-long v14, v2

    .line 257
    invoke-virtual {v6, v14, v15}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 258
    invoke-virtual {v6, v7}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 259
    invoke-virtual {v8, v6}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 263
    :cond_2
    invoke-virtual {v9, v4}, Ldef/gl;->addView(Landroid/view/View;)V

    const-string v6, "translationY"

    const/4 v14, 0x2

    .line 266
    new-array v15, v14, [F

    const/4 v10, 0x0

    const/16 v16, 0x0

    aput v10, v15, v16

    const/16 v17, 0x1

    aput v11, v15, v17

    invoke-static {v4, v6, v15}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v6

    .line 268
    invoke-virtual {v4, v10}, Landroid/view/View;->setTranslationY(F)V

    .line 269
    invoke-virtual {v6, v12, v13}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 270
    invoke-virtual {v6, v7}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 271
    invoke-virtual {v6, v0, v1}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 272
    invoke-virtual {v8, v6}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 274
    invoke-virtual {v4, v0}, Landroid/view/View;->setAlpha(F)V

    const-string v0, "alpha"

    .line 275
    new-array v1, v14, [F

    fill-array-data v1, :array_0

    invoke-static {v4, v0, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v10, 0x64

    .line 276
    invoke-virtual {v0, v10, v11}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 277
    invoke-virtual {v0, v7}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 278
    invoke-virtual {v8, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 282
    new-array v0, v14, [F

    fill-array-data v0, :array_1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 283
    new-instance v1, Ldef/ayb$4;

    move-object/from16 v6, p0

    invoke-direct {v1, v6}, Ldef/ayb$4;-><init>(Ldef/ayb;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 289
    invoke-virtual {v8, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 291
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_4

    .line 293
    invoke-virtual/range {p6 .. p6}, Lcom/android/launcher3/am$a;->lu()F

    move-result v0

    move-object/from16 v1, p1

    .line 295
    invoke-virtual {v5, v3, v1}, Lcom/android/launcher3/am$a;->a(Landroid/view/View;Landroid/view/View;)Landroid/animation/AnimatorListenerAdapter;

    move-result-object v1

    .line 296
    new-instance v7, Ldef/gm;

    move/from16 v10, v19

    move/from16 v12, v20

    move/from16 v13, v21

    invoke-direct {v7, v12, v13, v10, v0}, Ldef/gm;-><init>(IIFF)V

    .line 297
    invoke-virtual {v7, v3}, Ldef/gm;->H(Landroid/view/View;)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 298
    new-instance v3, Lcom/android/launcher3/ao;

    const/4 v7, 0x0

    const/16 v10, 0x64

    invoke-direct {v3, v10, v7}, Lcom/android/launcher3/ao;-><init>(II)V

    invoke-virtual {v0, v3}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    int-to-long v2, v2

    .line 299
    invoke-virtual {v0, v2, v3}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    move/from16 v2, v22

    int-to-long v2, v2

    .line 300
    invoke-virtual {v0, v2, v3}, Landroid/animation/Animator;->setStartDelay(J)V

    if-eqz v1, :cond_3

    .line 302
    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 304
    :cond_3
    invoke-virtual {v8, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 309
    :cond_4
    new-instance v7, Ldef/ayb$5;

    move-object v0, v7

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p5

    move-object/from16 v5, p6

    invoke-direct/range {v0 .. v5}, Ldef/ayb$5;-><init>(Ldef/ayb;Lcom/android/launcher3/BaseContainerView;Ljava/lang/Runnable;Landroid/view/View;Lcom/android/launcher3/am$a;)V

    invoke-virtual {v8, v7}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 331
    iput-object v8, v6, Ldef/ayb;->Fg:Landroid/animation/AnimatorSet;

    .line 332
    iget-object v0, v6, Ldef/ayb;->Fg:Landroid/animation/AnimatorSet;

    invoke-virtual {v0, v9}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 333
    new-instance v0, Lcom/android/launcher3/am$b;

    const/4 v1, 0x0

    invoke-direct {v0, v6, v8, v1}, Lcom/android/launcher3/am$b;-><init>(Lcom/android/launcher3/am;Landroid/animation/AnimatorSet;Landroid/view/View;)V

    move-object/from16 v1, p2

    invoke-virtual {v1, v0}, Lcom/android/launcher3/BaseContainerView;->post(Ljava/lang/Runnable;)Z

    :cond_5
    return-void

    :cond_6
    :goto_1
    move-object v1, v7

    .line 206
    iget-object v0, v6, Ldef/ayb;->Ac:Lcom/android/launcher3/allapps/d;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/d;->nZ()V

    const/16 v0, 0x8

    .line 208
    invoke-virtual {v1, v0}, Lcom/android/launcher3/BaseContainerView;->setVisibility(I)V

    .line 209
    invoke-virtual/range {p6 .. p6}, Lcom/android/launcher3/am$a;->lv()V

    if-eqz p5, :cond_7

    .line 213
    invoke-interface/range {p5 .. p5}, Ljava/lang/Runnable;->run()V

    :cond_7
    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public a(Lcom/android/launcher3/Launcher$State;Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V
    .locals 6

    .line 793
    sget-object v0, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    if-eq p3, v0, :cond_0

    sget-object v0, Lcom/android/launcher3/Workspace$State;->SPRING_LOADED:Lcom/android/launcher3/Workspace$State;

    if-eq p3, v0, :cond_0

    sget-object v0, Lcom/android/launcher3/Workspace$State;->OVERVIEW:Lcom/android/launcher3/Workspace$State;

    if-eq p3, v0, :cond_0

    const-string v0, "LSTAnimation"

    const-string v1, "Unexpected call to startAnimationToWorkspace"

    .line 796
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 799
    :cond_0
    sget-object v0, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    if-eq p1, v0, :cond_6

    sget-object v0, Lcom/android/launcher3/Launcher$State;->APPS_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    if-ne p1, v0, :cond_1

    goto :goto_1

    .line 803
    :cond_1
    sget-object v0, Lcom/android/launcher3/Launcher$State;->WIDGETS:Lcom/android/launcher3/Launcher$State;

    if-eq p1, v0, :cond_5

    sget-object v0, Lcom/android/launcher3/Launcher$State;->WIDGETS_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    if-ne p1, v0, :cond_2

    goto :goto_0

    .line 807
    :cond_2
    sget-object v0, Lcom/android/launcher3/Launcher$State;->WORKSPACE:Lcom/android/launcher3/Launcher$State;

    if-ne p1, v0, :cond_4

    sget-object p1, Lcom/android/launcher3/Workspace$State;->LAUNCHER_MENU_HIDE:Lcom/android/launcher3/Workspace$State;

    if-ne p2, p1, :cond_4

    .line 809
    iget-object p1, p0, Ldef/ayb;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jr()Lcom/android/launcher3/BaseContainerView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/BaseContainerView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_3

    .line 810
    sget-object v2, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    const/4 v4, 0x1

    move-object v0, p0

    move-object v1, p2

    move v3, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Ldef/ayb;->a(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZILjava/lang/Runnable;)V

    goto :goto_2

    .line 812
    :cond_3
    iget-object p1, p0, Ldef/ayb;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->js()Lcom/android/launcher3/widget/WidgetsContainerView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/widget/WidgetsContainerView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_7

    .line 813
    invoke-virtual {p0, p2, p3, p4, p5}, Ldef/ayb;->a(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V

    goto :goto_2

    .line 817
    :cond_4
    invoke-virtual {p0, p2, p3, p4, p5}, Ldef/ayb;->b(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V

    goto :goto_2

    .line 805
    :cond_5
    :goto_0
    invoke-virtual {p0, p2, p3, p4, p5}, Ldef/ayb;->a(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V

    goto :goto_2

    :cond_6
    :goto_1
    const/4 v4, 0x1

    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move v3, p4

    move-object v5, p5

    .line 801
    invoke-virtual/range {v0 .. v5}, Ldef/ayb;->a(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZILjava/lang/Runnable;)V

    :cond_7
    :goto_2
    return-void
.end method

.method public a(Lcom/android/launcher3/Launcher$State;ZLjava/lang/Runnable;)V
    .locals 7

    .line 65
    sget-object v0, Lcom/android/launcher3/Launcher$State;->LAUNCHER_MENU:Lcom/android/launcher3/Launcher$State;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 67
    :goto_0
    iget-object v0, p0, Ldef/ayb;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jv()Landroid/view/ViewGroup;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;

    .line 68
    iget-object v3, p0, Ldef/ayb;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v3}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v3

    .line 70
    invoke-virtual {p0}, Ldef/ayb;->bh()V

    if-eqz p1, :cond_1

    .line 75
    invoke-virtual {v3}, Lcom/android/launcher3/Workspace;->lM()V

    .line 76
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->bringToFront()V

    goto :goto_1

    .line 78
    :cond_1
    invoke-virtual {v3}, Lcom/android/launcher3/Workspace;->lL()Z

    :goto_1
    if-eqz p1, :cond_2

    .line 80
    sget-object v3, Lcom/android/launcher3/Workspace$State;->NORMAL_HIDDEN:Lcom/android/launcher3/Workspace$State;

    goto :goto_2

    :cond_2
    sget-object v3, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    :goto_2
    invoke-direct {p0, v3}, Ldef/ayb;->a(Lcom/android/launcher3/Workspace$State;)V

    if-eqz p2, :cond_4

    .line 85
    new-instance p2, Ldef/gl;

    invoke-direct {p2}, Ldef/gl;-><init>()V

    .line 87
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v3

    iput-object v3, p0, Ldef/ayb;->Fg:Landroid/animation/AnimatorSet;

    .line 88
    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->dJ(Z)Landroid/animation/Animator;

    move-result-object v3

    .line 89
    iget v4, p0, Ldef/ayb;->cku:I

    int-to-long v4, v4

    invoke-virtual {v3, v4, v5}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 91
    sget-object v4, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v5, v2, [F

    int-to-float v6, p1

    aput v6, v5, v1

    invoke-static {v0, v4, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 93
    new-instance v4, Lcom/android/launcher3/c;

    invoke-direct {v4, v0, v2}, Lcom/android/launcher3/c;-><init>(Landroid/view/View;Z)V

    invoke-virtual {v1, v4}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 95
    iget v2, p0, Ldef/ayb;->cku:I

    int-to-long v4, v2

    invoke-virtual {v1, v4, v5}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 97
    invoke-virtual {p2, v0}, Ldef/gl;->addView(Landroid/view/View;)V

    if-eqz p1, :cond_3

    .line 100
    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v3, p1}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 101
    iget-object p1, p0, Ldef/ayb;->Fg:Landroid/animation/AnimatorSet;

    invoke-virtual {p1, v3}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 103
    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v1, p1}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 104
    new-instance p1, Ldef/ayb$1;

    invoke-direct {p1, p0, p3}, Ldef/ayb$1;-><init>(Ldef/ayb;Ljava/lang/Runnable;)V

    invoke-virtual {v1, p1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 112
    iget-object p1, p0, Ldef/ayb;->Fg:Landroid/animation/AnimatorSet;

    invoke-virtual {p1, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_3

    :cond_3
    const/4 p1, 0x0

    .line 114
    invoke-virtual {v3, p1}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 115
    iget-object p1, p0, Ldef/ayb;->Fg:Landroid/animation/AnimatorSet;

    invoke-virtual {p1, v3}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 118
    :goto_3
    iget-object p1, p0, Ldef/ayb;->Fg:Landroid/animation/AnimatorSet;

    invoke-virtual {p1, p2}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 120
    new-instance p1, Lcom/android/launcher3/am$b;

    iget-object p2, p0, Ldef/ayb;->Fg:Landroid/animation/AnimatorSet;

    invoke-direct {p1, p0, p2, v0}, Lcom/android/launcher3/am$b;-><init>(Lcom/android/launcher3/am;Landroid/animation/AnimatorSet;Landroid/view/View;)V

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->post(Ljava/lang/Runnable;)Z

    goto :goto_4

    :cond_4
    if-eqz p1, :cond_5

    const/high16 p1, 0x3f800000    # 1.0f

    .line 124
    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->setAlpha(F)V

    .line 125
    invoke-virtual {v0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->dT(Z)V

    if-eqz p3, :cond_6

    .line 127
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    goto :goto_4

    :cond_5
    const/4 p1, 0x0

    .line 130
    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->setAlpha(F)V

    .line 131
    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->dT(Z)V

    :cond_6
    :goto_4
    return-void
.end method

.method protected a(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZILjava/lang/Runnable;)V
    .locals 6

    const/4 v1, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p5

    .line 494
    invoke-virtual/range {v0 .. v5}, Ldef/ayb;->b(ZLcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V

    return-void
.end method

.method public al(Z)V
    .locals 6

    .line 479
    sget-object v2, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    sget-object v3, Lcom/android/launcher3/Workspace$State;->NORMAL_HIDDEN:Lcom/android/launcher3/Workspace$State;

    const/4 v1, 0x1

    const/4 v5, 0x0

    move-object v0, p0

    move v4, p1

    invoke-direct/range {v0 .. v5}, Ldef/ayb;->a(ZLcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V

    return-void
.end method

.method public b(ZLcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V
    .locals 9

    .line 654
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object p2

    .line 655
    new-instance v6, Ldef/gl;

    invoke-direct {v6}, Ldef/gl;-><init>()V

    .line 657
    invoke-virtual {p0}, Ldef/ayb;->bh()V

    const/4 v3, 0x1

    move-object v0, p0

    move-object v1, p3

    move v2, p4

    move-object v4, p2

    move-object v5, v6

    .line 668
    invoke-virtual/range {v0 .. v5}, Ldef/ayb;->a(Lcom/android/launcher3/Workspace$State;ZZLandroid/animation/AnimatorSet;Ldef/gl;)V

    const/high16 p3, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_0
    if-eqz p1, :cond_1

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .line 674
    :goto_1
    iget-object v3, p0, Ldef/ayb;->pD:Lcom/android/launcher3/Launcher;

    .line 675
    invoke-virtual {v3}, Lcom/android/launcher3/Launcher;->jr()Lcom/android/launcher3/BaseContainerView;

    move-result-object v3

    check-cast v3, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    .line 676
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getAppListContainer()Landroid/view/View;

    move-result-object v4

    const/4 v5, 0x0

    if-eqz p1, :cond_2

    .line 678
    invoke-virtual {v4, v0}, Landroid/view/View;->setAlpha(F)V

    .line 679
    invoke-virtual {v3, v5}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->setVisibility(I)V

    .line 680
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->bringToFront()V

    .line 683
    :cond_2
    sget-object v0, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v7, 0x2

    new-array v8, v7, [F

    aput v1, v8, v5

    const/4 v1, 0x1

    aput v2, v8, v1

    invoke-static {v0, v8}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    .line 687
    new-array v1, v1, [Landroid/animation/PropertyValuesHolder;

    aput-object v0, v1, v5

    invoke-static {v4, v1}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    if-eqz p1, :cond_3

    .line 693
    iget p1, p0, Ldef/ayb;->ckv:I

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 694
    new-instance p1, Lcom/android/launcher3/ao;

    const/16 p3, 0x64

    invoke-direct {p1, p3, v5}, Lcom/android/launcher3/ao;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    goto :goto_2

    .line 697
    :cond_3
    invoke-virtual {v3, v5}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->dJ(Z)Landroid/animation/Animator;

    move-result-object p1

    .line 698
    iget v1, p0, Ldef/ayb;->ckv:I

    int-to-long v1, v1

    invoke-virtual {p1, v1, v2}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 699
    invoke-virtual {p2, p1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 700
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getBlurBackgroundView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {v6, p1}, Ldef/gl;->addView(Landroid/view/View;)V

    .line 702
    iget p1, p0, Ldef/ayb;->ckv:I

    div-int/2addr p1, v7

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 703
    new-instance p1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {p1, p3}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, p1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 704
    new-instance p1, Ldef/ayb$9;

    invoke-direct {p1, p0, v3}, Ldef/ayb$9;-><init>(Ldef/ayb;Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;)V

    invoke-virtual {v0, p1}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 712
    :goto_2
    invoke-virtual {p2, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 714
    iput-object p2, p0, Ldef/ayb;->Fg:Landroid/animation/AnimatorSet;

    if-eqz p4, :cond_4

    .line 718
    new-instance p1, Ldef/ayb$10;

    invoke-direct {p1, p0, p5}, Ldef/ayb$10;-><init>(Ldef/ayb;Ljava/lang/Runnable;)V

    invoke-virtual {p2, p1}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 729
    invoke-virtual {p2, v6}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    goto :goto_3

    :cond_4
    if-eqz p5, :cond_5

    .line 733
    invoke-interface {p5}, Ljava/lang/Runnable;->run()V

    .line 736
    :cond_5
    :goto_3
    new-instance p1, Lcom/android/launcher3/am$b;

    invoke-direct {p1, p0, p2, v3}, Lcom/android/launcher3/am$b;-><init>(Lcom/android/launcher3/am;Landroid/animation/AnimatorSet;Landroid/view/View;)V

    invoke-virtual {v3, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public dy(Z)V
    .locals 8

    .line 138
    iget-object v0, p0, Ldef/ayb;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->js()Lcom/android/launcher3/widget/WidgetsContainerView;

    move-result-object v3

    .line 139
    new-instance v7, Ldef/ayb$3;

    const v0, 0x3e99999a    # 0.3f

    invoke-direct {v7, p0, v0}, Ldef/ayb$3;-><init>(Ldef/ayb;F)V

    .line 158
    iget-object v0, p0, Ldef/ayb;->pD:Lcom/android/launcher3/Launcher;

    .line 159
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jp()Landroid/view/View;

    move-result-object v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move v4, p1

    .line 158
    invoke-virtual/range {v1 .. v7}, Ldef/ayb;->a(Landroid/view/View;Lcom/android/launcher3/BaseContainerView;ZILjava/lang/Runnable;Lcom/android/launcher3/am$a;)V

    return-void
.end method

.method public dz(Z)V
    .locals 10

    .line 740
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v0

    .line 741
    new-instance v1, Ldef/gl;

    invoke-direct {v1}, Ldef/gl;-><init>()V

    .line 742
    invoke-virtual {p0}, Ldef/ayb;->bh()V

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    .line 744
    iget p1, p0, Ldef/ayb;->ckv:I

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 746
    :goto_0
    sget-object v3, Lcom/android/launcher3/Workspace$State;->NORMAL_HIDDEN:Lcom/android/launcher3/Workspace$State;

    invoke-direct {p0, v3}, Ldef/ayb;->a(Lcom/android/launcher3/Workspace$State;)V

    .line 748
    iget-object v3, p0, Ldef/ayb;->pD:Lcom/android/launcher3/Launcher;

    .line 749
    invoke-virtual {v3}, Lcom/android/launcher3/Launcher;->jr()Lcom/android/launcher3/BaseContainerView;

    move-result-object v3

    check-cast v3, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;

    .line 750
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getAppListContainer()Landroid/view/View;

    move-result-object v4

    const/4 v5, 0x0

    .line 752
    invoke-virtual {v4, v5}, Landroid/view/View;->setAlpha(F)V

    .line 753
    invoke-virtual {v3, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->setVisibility(I)V

    .line 754
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->bringToFront()V

    .line 756
    iget-object v5, p0, Ldef/ayb;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v5}, Lcom/android/launcher3/Launcher;->jv()Landroid/view/ViewGroup;

    move-result-object v5

    check-cast v5, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;

    .line 757
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getBlurBackgroundView()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6, v2}, Landroid/view/View;->setVisibility(I)V

    .line 758
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getBlurBackgroundView()Landroid/view/View;

    move-result-object v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual {v6, v7}, Landroid/view/View;->setAlpha(F)V

    .line 759
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getBlurBackgroundView()Landroid/view/View;

    move-result-object v6

    new-instance v7, Landroid/graphics/drawable/BitmapDrawable;

    .line 760
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    .line 761
    invoke-virtual {v5}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->getBlurBitmap()Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-static {v9}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 759
    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 763
    sget-object v6, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v7, 0x2

    new-array v7, v7, [F

    fill-array-data v7, :array_0

    invoke-static {v6, v7}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v6

    const/4 v7, 0x1

    .line 767
    new-array v7, v7, [Landroid/animation/PropertyValuesHolder;

    aput-object v6, v7, v2

    invoke-static {v4, v7}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v2

    int-to-long v6, p1

    .line 770
    invoke-virtual {v2, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 771
    new-instance p1, Ldef/ayb$2;

    invoke-direct {p1, p0, v5}, Ldef/ayb$2;-><init>(Ldef/ayb;Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;)V

    invoke-virtual {v2, p1}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 778
    invoke-virtual {v1, v4}, Ldef/gl;->addView(Landroid/view/View;)V

    .line 779
    invoke-virtual {v0, v2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 781
    iput-object v0, p0, Ldef/ayb;->Fg:Landroid/animation/AnimatorSet;

    .line 782
    iget-object p1, p0, Ldef/ayb;->Fg:Landroid/animation/AnimatorSet;

    invoke-virtual {p1, v1}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 784
    new-instance p1, Lcom/android/launcher3/am$b;

    invoke-direct {p1, p0, v0, v3}, Lcom/android/launcher3/am$b;-><init>(Lcom/android/launcher3/am;Landroid/animation/AnimatorSet;Landroid/view/View;)V

    invoke-virtual {v3, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->post(Ljava/lang/Runnable;)Z

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
