.class public Lcom/android/launcher3/am;
.super Ljava/lang/Object;
.source "LauncherStateTransitionAnimation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/am$b;,
        Lcom/android/launcher3/am$a;
    }
.end annotation


# static fields
.field public static final Fc:I = 0x0

.field public static final Fd:I = 0x1

.field protected static final Fe:F = 0.3f

.field public static final Ff:I = 0x10

.field public static final TAG:Ljava/lang/String; = "LSTAnimation"


# instance fields
.field protected Ac:Lcom/android/launcher3/allapps/d;

.field protected Fg:Landroid/animation/AnimatorSet;

.field protected pD:Lcom/android/launcher3/Launcher;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/allapps/d;)V
    .locals 0

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    iput-object p1, p0, Lcom/android/launcher3/am;->pD:Lcom/android/launcher3/Launcher;

    .line 123
    iput-object p2, p0, Lcom/android/launcher3/am;->Ac:Lcom/android/launcher3/allapps/d;

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/Launcher$State;Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V
    .locals 7

    .line 184
    sget-object v0, Lcom/android/launcher3/Workspace$State;->NORMAL:Lcom/android/launcher3/Workspace$State;

    if-eq p3, v0, :cond_0

    sget-object v0, Lcom/android/launcher3/Workspace$State;->SPRING_LOADED:Lcom/android/launcher3/Workspace$State;

    if-eq p3, v0, :cond_0

    sget-object v0, Lcom/android/launcher3/Workspace$State;->OVERVIEW:Lcom/android/launcher3/Workspace$State;

    if-eq p3, v0, :cond_0

    const-string v0, "LSTAnimation"

    const-string v1, "Unexpected call to startAnimationToWorkspace"

    .line 187
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    :cond_0
    sget-object v0, Lcom/android/launcher3/Launcher$State;->APPS:Lcom/android/launcher3/Launcher$State;

    if-eq p1, v0, :cond_4

    sget-object v0, Lcom/android/launcher3/Launcher$State;->APPS_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    if-eq p1, v0, :cond_4

    iget-object v0, p0, Lcom/android/launcher3/am;->Ac:Lcom/android/launcher3/allapps/d;

    .line 191
    invoke-virtual {v0}, Lcom/android/launcher3/allapps/d;->nW()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 194
    :cond_1
    sget-object v0, Lcom/android/launcher3/Launcher$State;->WIDGETS:Lcom/android/launcher3/Launcher$State;

    if-eq p1, v0, :cond_3

    sget-object v0, Lcom/android/launcher3/Launcher$State;->WIDGETS_SPRING_LOADED:Lcom/android/launcher3/Launcher$State;

    if-ne p1, v0, :cond_2

    goto :goto_0

    .line 199
    :cond_2
    invoke-virtual {p0, p2, p3, p4, p5}, Lcom/android/launcher3/am;->b(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V

    goto :goto_2

    .line 196
    :cond_3
    :goto_0
    invoke-virtual {p0, p2, p3, p4, p5}, Lcom/android/launcher3/am;->a(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V

    goto :goto_2

    :cond_4
    :goto_1
    const/4 v5, 0x1

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v6, p5

    .line 192
    invoke-virtual/range {v1 .. v6}, Lcom/android/launcher3/am;->a(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZILjava/lang/Runnable;)V

    :goto_2
    return-void
.end method

.method protected a(Lcom/android/launcher3/Workspace$State;Landroid/view/View;Lcom/android/launcher3/BaseContainerView;ZILcom/android/launcher3/am$a;)V
    .locals 21

    move-object/from16 v6, p0

    move-object/from16 v7, p2

    move-object/from16 v8, p3

    move/from16 v9, p5

    move-object/from16 v10, p6

    .line 211
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v11

    .line 212
    iget-object v0, v6, Lcom/android/launcher3/am;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 213
    sget v1, Lcom/android/launcher3/ba$k;->config_overlayRevealTime:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v12

    .line 214
    sget v1, Lcom/android/launcher3/ba$k;->config_overlaySlideRevealTime:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v13

    .line 216
    sget v1, Lcom/android/launcher3/ba$k;->config_overlayItemsAlphaStagger:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v14

    .line 218
    new-instance v15, Ldef/gl;

    invoke-direct {v15}, Ldef/gl;-><init>()V

    const/4 v5, 0x1

    const/4 v4, 0x0

    if-eqz v7, :cond_0

    const/16 v16, 0x1

    goto :goto_0

    :cond_0
    const/16 v16, 0x0

    .line 224
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/am;->bh()V

    .line 226
    invoke-virtual/range {p3 .. p3}, Lcom/android/launcher3/BaseContainerView;->getContentView()Landroid/view/View;

    move-result-object v3

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    move/from16 v17, v13

    move-object v13, v3

    move/from16 v3, v16

    const/4 v8, 0x0

    move-object v4, v11

    move-object v5, v15

    .line 227
    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/am;->a(Lcom/android/launcher3/Workspace$State;ZZLandroid/animation/AnimatorSet;Ldef/gl;)V

    if-eqz p4, :cond_7

    if-nez v16, :cond_1

    goto/16 :goto_2

    :cond_1
    if-nez v9, :cond_4

    .line 247
    invoke-virtual/range {p3 .. p3}, Lcom/android/launcher3/BaseContainerView;->getRevealView()Landroid/view/View;

    move-result-object v2

    .line 249
    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    .line 250
    invoke-virtual {v2}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    const/4 v5, 0x2

    .line 251
    div-int/2addr v3, v5

    int-to-double v0, v3

    div-int/2addr v4, v5

    int-to-double v5, v4

    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float v0, v0

    .line 252
    invoke-virtual {v2, v8}, Landroid/view/View;->setVisibility(I)V

    const/4 v1, 0x0

    .line 253
    invoke-virtual {v2, v1}, Landroid/view/View;->setAlpha(F)V

    .line 254
    invoke-virtual {v2, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 255
    invoke-virtual {v2, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 259
    invoke-static {v2, v7}, Lcom/android/launcher3/bf;->b(Landroid/view/View;Landroid/view/View;)[I

    move-result-object v1

    .line 260
    iget v5, v10, Lcom/android/launcher3/am$a;->Fq:F

    .line 261
    aget v6, v1, v8

    int-to-float v6, v6

    const/4 v9, 0x1

    .line 262
    aget v1, v1, v9

    int-to-float v1, v1

    .line 265
    sget-object v9, Landroid/view/View;->ALPHA:Landroid/util/Property;

    move/from16 v18, v0

    move/from16 v19, v3

    const/4 v0, 0x2

    new-array v3, v0, [F

    aput v5, v3, v8

    const/4 v5, 0x1

    const/high16 v16, 0x3f800000    # 1.0f

    aput v16, v3, v5

    .line 266
    invoke-static {v9, v3}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v3

    .line 267
    sget-object v9, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    move/from16 v20, v4

    new-array v4, v0, [F

    aput v1, v4, v8

    const/16 v16, 0x0

    aput v16, v4, v5

    .line 268
    invoke-static {v9, v4}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v4

    .line 269
    sget-object v9, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    new-array v7, v0, [F

    aput v6, v7, v8

    aput v16, v7, v5

    .line 270
    invoke-static {v9, v7}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v6

    const/4 v7, 0x3

    .line 271
    new-array v7, v7, [Landroid/animation/PropertyValuesHolder;

    aput-object v3, v7, v8

    aput-object v4, v7, v5

    aput-object v6, v7, v0

    invoke-static {v2, v7}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    int-to-long v3, v12

    .line 273
    invoke-virtual {v0, v3, v4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 274
    new-instance v5, Lcom/android/launcher3/ao;

    const/16 v6, 0x64

    invoke-direct {v5, v6, v8}, Lcom/android/launcher3/ao;-><init>(II)V

    invoke-virtual {v0, v5}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 277
    invoke-virtual {v15, v2}, Ldef/gl;->addView(Landroid/view/View;)V

    .line 278
    invoke-virtual {v11, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 281
    invoke-virtual {v13, v8}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x0

    .line 282
    invoke-virtual {v13, v0}, Landroid/view/View;->setAlpha(F)V

    .line 283
    invoke-virtual {v13, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 284
    invoke-virtual {v15, v13}, Ldef/gl;->addView(Landroid/view/View;)V

    const-string v5, "translationY"

    const/4 v7, 0x2

    .line 287
    new-array v9, v7, [F

    aput v1, v9, v8

    const/4 v1, 0x1

    aput v0, v9, v1

    invoke-static {v13, v5, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 289
    invoke-virtual {v0, v3, v4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 290
    new-instance v1, Lcom/android/launcher3/ao;

    invoke-direct {v1, v6, v8}, Lcom/android/launcher3/ao;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    int-to-long v6, v14

    .line 291
    invoke-virtual {v0, v6, v7}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 292
    invoke-virtual {v11, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    const-string v0, "alpha"

    const/4 v1, 0x2

    .line 294
    new-array v1, v1, [F

    fill-array-data v1, :array_0

    invoke-static {v13, v0, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 295
    invoke-virtual {v0, v3, v4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 296
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-direct {v1, v5}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 297
    invoke-virtual {v0, v6, v7}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 298
    invoke-virtual {v11, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 300
    invoke-virtual/range {p6 .. p6}, Lcom/android/launcher3/am$a;->lu()F

    move-result v0

    move-object/from16 v1, p2

    .line 301
    invoke-virtual {v10, v2, v1}, Lcom/android/launcher3/am$a;->a(Landroid/view/View;Landroid/view/View;)Landroid/animation/AnimatorListenerAdapter;

    move-result-object v1

    .line 304
    sget-boolean v5, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v5, :cond_3

    .line 305
    new-instance v5, Ldef/gm;

    move/from16 v9, v18

    move/from16 v6, v19

    move/from16 v7, v20

    invoke-direct {v5, v6, v7, v0, v9}, Ldef/gm;-><init>(IIFF)V

    .line 306
    invoke-virtual {v5, v2}, Ldef/gm;->H(Landroid/view/View;)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 307
    invoke-virtual {v0, v3, v4}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 308
    new-instance v3, Lcom/android/launcher3/ao;

    const/16 v4, 0x64

    invoke-direct {v3, v4, v8}, Lcom/android/launcher3/ao;-><init>(II)V

    invoke-virtual {v0, v3}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    if-eqz v1, :cond_2

    .line 310
    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 312
    :cond_2
    invoke-virtual {v11, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 315
    :cond_3
    new-instance v0, Lcom/android/launcher3/am$4;

    move-object/from16 v1, p0

    invoke-direct {v0, v1, v2, v10}, Lcom/android/launcher3/am$4;-><init>(Lcom/android/launcher3/am;Landroid/view/View;Lcom/android/launcher3/am$a;)V

    invoke-virtual {v11, v0}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 328
    invoke-virtual/range {p3 .. p3}, Lcom/android/launcher3/BaseContainerView;->bringToFront()V

    move-object/from16 v0, p3

    const/4 v2, 0x0

    .line 329
    invoke-virtual {v0, v2}, Lcom/android/launcher3/BaseContainerView;->setVisibility(I)V

    .line 331
    invoke-virtual {v11, v15}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 332
    new-instance v2, Lcom/android/launcher3/am$b;

    invoke-direct {v2, v1, v11, v0}, Lcom/android/launcher3/am$b;-><init>(Lcom/android/launcher3/am;Landroid/animation/AnimatorSet;Landroid/view/View;)V

    invoke-virtual {v0, v2}, Lcom/android/launcher3/BaseContainerView;->post(Ljava/lang/Runnable;)Z

    .line 333
    iput-object v11, v1, Lcom/android/launcher3/am;->Fg:Landroid/animation/AnimatorSet;

    goto :goto_1

    :cond_4
    move-object v1, v6

    move-object/from16 v0, p3

    const/4 v2, 0x1

    if-ne v9, v2, :cond_6

    .line 340
    new-instance v2, Lcom/android/launcher3/am$5;

    invoke-direct {v2, v1, v10}, Lcom/android/launcher3/am$5;-><init>(Lcom/android/launcher3/am;Lcom/android/launcher3/am$a;)V

    invoke-virtual {v11, v2}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 347
    iget-object v2, v1, Lcom/android/launcher3/am;->Ac:Lcom/android/launcher3/allapps/d;

    move/from16 v3, v17

    int-to-long v3, v3

    invoke-virtual {v2, v11, v3, v4}, Lcom/android/launcher3/allapps/d;->a(Landroid/animation/AnimatorSet;J)Z

    move-result v2

    .line 349
    new-instance v3, Lcom/android/launcher3/am$b;

    invoke-direct {v3, v1, v11, v0}, Lcom/android/launcher3/am$b;-><init>(Lcom/android/launcher3/am;Landroid/animation/AnimatorSet;Landroid/view/View;)V

    .line 350
    iput-object v11, v1, Lcom/android/launcher3/am;->Fg:Landroid/animation/AnimatorSet;

    .line 351
    iget-object v4, v1, Lcom/android/launcher3/am;->Fg:Landroid/animation/AnimatorSet;

    invoke-virtual {v4, v15}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    if-eqz v2, :cond_5

    .line 353
    invoke-virtual {v0, v3}, Lcom/android/launcher3/BaseContainerView;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    .line 355
    :cond_5
    invoke-interface {v3}, Ljava/lang/Runnable;->run()V

    :cond_6
    :goto_1
    return-void

    :cond_7
    :goto_2
    move-object v1, v6

    move-object/from16 v0, p3

    const/4 v2, 0x0

    .line 230
    sget-object v3, Lcom/android/launcher3/Workspace$State;->NORMAL_HIDDEN:Lcom/android/launcher3/Workspace$State;

    move-object/from16 v4, p1

    if-ne v4, v3, :cond_8

    .line 231
    iget-object v3, v1, Lcom/android/launcher3/am;->Ac:Lcom/android/launcher3/allapps/d;

    invoke-virtual {v3}, Lcom/android/launcher3/allapps/d;->nY()V

    :cond_8
    const/4 v3, 0x0

    .line 233
    invoke-virtual {v0, v3}, Lcom/android/launcher3/BaseContainerView;->setTranslationX(F)V

    .line 234
    invoke-virtual {v0, v3}, Lcom/android/launcher3/BaseContainerView;->setTranslationY(F)V

    const/high16 v3, 0x3f800000    # 1.0f

    .line 235
    invoke-virtual {v0, v3}, Lcom/android/launcher3/BaseContainerView;->setScaleX(F)V

    .line 236
    invoke-virtual {v0, v3}, Lcom/android/launcher3/BaseContainerView;->setScaleY(F)V

    .line 237
    invoke-virtual {v0, v3}, Lcom/android/launcher3/BaseContainerView;->setAlpha(F)V

    .line 238
    invoke-virtual {v0, v2}, Lcom/android/launcher3/BaseContainerView;->setVisibility(I)V

    .line 241
    invoke-virtual {v13, v2}, Landroid/view/View;->setVisibility(I)V

    .line 242
    invoke-virtual/range {p6 .. p6}, Lcom/android/launcher3/am$a;->lv()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method protected a(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;Landroid/view/View;Lcom/android/launcher3/BaseContainerView;ZILjava/lang/Runnable;Lcom/android/launcher3/am$a;)V
    .locals 25

    move-object/from16 v6, p0

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    move/from16 v9, p6

    move-object/from16 v10, p7

    move-object/from16 v11, p8

    .line 503
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v12

    .line 504
    iget-object v0, v6, Lcom/android/launcher3/am;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 505
    sget v1, Lcom/android/launcher3/ba$k;->config_overlayRevealTime:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v13

    .line 506
    sget v1, Lcom/android/launcher3/ba$k;->config_overlaySlideRevealTime:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v14

    .line 507
    sget v1, Lcom/android/launcher3/ba$k;->config_overlayItemsAlphaStagger:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v15

    .line 509
    iget-object v0, v6, Lcom/android/launcher3/am;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v5

    .line 510
    invoke-virtual/range {p4 .. p4}, Lcom/android/launcher3/BaseContainerView;->getRevealView()Landroid/view/View;

    move-result-object v4

    .line 511
    invoke-virtual/range {p4 .. p4}, Lcom/android/launcher3/BaseContainerView;->getContentView()Landroid/view/View;

    move-result-object v3

    .line 513
    new-instance v2, Ldef/gl;

    invoke-direct {v2}, Ldef/gl;-><init>()V

    const/4 v1, 0x1

    const/4 v0, 0x0

    if-eqz v7, :cond_0

    const/16 v16, 0x1

    goto :goto_0

    :cond_0
    const/16 v16, 0x0

    .line 519
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/am;->bh()V

    move/from16 v17, v14

    const/4 v14, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v18, v2

    move/from16 v2, p5

    move-object/from16 v19, v3

    move/from16 v3, v16

    move-object/from16 v20, v4

    move-object v4, v12

    move-object/from16 v21, v5

    move-object/from16 v5, v18

    .line 521
    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/am;->a(Lcom/android/launcher3/Workspace$State;ZZLandroid/animation/AnimatorSet;Ldef/gl;)V

    if-eqz p5, :cond_9

    if-nez v16, :cond_1

    goto/16 :goto_3

    :cond_1
    if-nez v9, :cond_6

    .line 540
    invoke-virtual/range {p4 .. p4}, Lcom/android/launcher3/BaseContainerView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_4

    .line 541
    invoke-virtual/range {v20 .. v20}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    .line 542
    invoke-virtual/range {v20 .. v20}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    const/4 v2, 0x2

    .line 543
    div-int/2addr v0, v2

    int-to-double v3, v0

    div-int/2addr v1, v2

    move/from16 v22, v15

    int-to-double v14, v1

    invoke-static {v3, v4, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    double-to-float v3, v3

    move-object/from16 v4, v20

    const/4 v5, 0x0

    .line 544
    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    const/high16 v9, 0x3f800000    # 1.0f

    .line 545
    invoke-virtual {v4, v9}, Landroid/view/View;->setAlpha(F)V

    const/4 v14, 0x0

    .line 546
    invoke-virtual {v4, v14}, Landroid/view/View;->setTranslationY(F)V

    move-object/from16 v15, v18

    .line 547
    invoke-virtual {v15, v4}, Ldef/gl;->addView(Landroid/view/View;)V

    .line 550
    invoke-static {v4, v7}, Lcom/android/launcher3/bf;->b(Landroid/view/View;Landroid/view/View;)[I

    move-result-object v16

    .line 551
    aget v9, v16, v5

    int-to-float v9, v9

    const/4 v14, 0x1

    .line 552
    aget v2, v16, v14

    int-to-float v2, v2

    .line 557
    new-instance v14, Lcom/android/launcher3/ao;

    const/16 v10, 0x64

    invoke-direct {v14, v10, v5}, Lcom/android/launcher3/ao;-><init>(II)V

    const-string v10, "translationY"

    move/from16 v23, v0

    const/4 v8, 0x2

    .line 558
    new-array v0, v8, [F

    const/4 v8, 0x0

    aput v8, v0, v5

    const/4 v5, 0x1

    aput v2, v0, v5

    invoke-static {v4, v10, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    add-int/lit8 v5, v13, -0x10

    int-to-long v7, v5

    .line 560
    invoke-virtual {v0, v7, v8}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    add-int/lit8 v5, v22, 0x10

    int-to-long v5, v5

    .line 561
    invoke-virtual {v0, v5, v6}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 562
    invoke-virtual {v0, v14}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 563
    invoke-virtual {v12, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    const-string v0, "translationX"

    move/from16 v24, v1

    const/4 v10, 0x2

    .line 565
    new-array v1, v10, [F

    const/4 v10, 0x0

    const/16 v16, 0x0

    aput v16, v1, v10

    const/4 v10, 0x1

    aput v9, v1, v10

    invoke-static {v4, v0, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 567
    invoke-virtual {v0, v7, v8}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 568
    invoke-virtual {v0, v5, v6}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 569
    invoke-virtual {v0, v14}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 570
    invoke-virtual {v12, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 573
    iget v0, v11, Lcom/android/launcher3/am$a;->Fq:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_2

    const-string v0, "alpha"

    const/4 v9, 0x2

    .line 574
    new-array v10, v9, [F

    const/4 v9, 0x0

    aput v1, v10, v9

    iget v1, v11, Lcom/android/launcher3/am$a;->Fq:F

    const/4 v9, 0x1

    aput v1, v10, v9

    invoke-static {v4, v0, v10}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    int-to-long v9, v13

    .line 576
    invoke-virtual {v0, v9, v10}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 577
    invoke-virtual {v0, v14}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 578
    invoke-virtual {v12, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    :cond_2
    move-object/from16 v10, v19

    .line 582
    invoke-virtual {v15, v10}, Ldef/gl;->addView(Landroid/view/View;)V

    const-string v0, "translationY"

    const/4 v1, 0x2

    .line 585
    new-array v9, v1, [F

    const/4 v1, 0x0

    const/16 v16, 0x0

    aput v1, v9, v16

    const/16 v16, 0x1

    aput v2, v9, v16

    invoke-static {v10, v0, v9}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 587
    invoke-virtual {v10, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 588
    invoke-virtual {v0, v7, v8}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 589
    invoke-virtual {v0, v14}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 590
    invoke-virtual {v0, v5, v6}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 591
    invoke-virtual {v12, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 593
    invoke-virtual {v10, v0}, Landroid/view/View;->setAlpha(F)V

    const-string v0, "alpha"

    const/4 v1, 0x2

    .line 594
    new-array v2, v1, [F

    fill-array-data v2, :array_0

    invoke-static {v10, v0, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v5, 0x64

    .line 595
    invoke-virtual {v0, v5, v6}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 596
    invoke-virtual {v0, v14}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 597
    invoke-virtual {v12, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 601
    new-array v0, v1, [F

    fill-array-data v0, :array_1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 602
    new-instance v1, Lcom/android/launcher3/am$9;

    move-object/from16 v6, p0

    invoke-direct {v1, v6}, Lcom/android/launcher3/am$9;-><init>(Lcom/android/launcher3/am;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 608
    invoke-virtual {v12, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 610
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_5

    .line 612
    invoke-virtual/range {p8 .. p8}, Lcom/android/launcher3/am$a;->lu()F

    move-result v0

    move-object/from16 v1, p3

    .line 614
    invoke-virtual {v11, v4, v1}, Lcom/android/launcher3/am$a;->a(Landroid/view/View;Landroid/view/View;)Landroid/animation/AnimatorListenerAdapter;

    move-result-object v1

    .line 615
    new-instance v2, Ldef/gm;

    move/from16 v5, v23

    move/from16 v7, v24

    invoke-direct {v2, v5, v7, v3, v0}, Ldef/gm;-><init>(IIFF)V

    .line 616
    invoke-virtual {v2, v4}, Ldef/gm;->H(Landroid/view/View;)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 617
    new-instance v2, Lcom/android/launcher3/ao;

    const/4 v3, 0x0

    const/16 v4, 0x64

    invoke-direct {v2, v4, v3}, Lcom/android/launcher3/ao;-><init>(II)V

    invoke-virtual {v0, v2}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    int-to-long v2, v13

    .line 618
    invoke-virtual {v0, v2, v3}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    move/from16 v2, v22

    int-to-long v2, v2

    .line 619
    invoke-virtual {v0, v2, v3}, Landroid/animation/Animator;->setStartDelay(J)V

    if-eqz v1, :cond_3

    .line 621
    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 623
    :cond_3
    invoke-virtual {v12, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_1

    :cond_4
    move-object/from16 v15, v18

    move-object/from16 v10, v19

    .line 628
    :cond_5
    :goto_1
    new-instance v7, Lcom/android/launcher3/am$10;

    move-object v0, v7

    move-object/from16 v1, p0

    move-object/from16 v2, p4

    move-object/from16 v3, p7

    move-object v4, v10

    move-object/from16 v5, p8

    invoke-direct/range {v0 .. v5}, Lcom/android/launcher3/am$10;-><init>(Lcom/android/launcher3/am;Lcom/android/launcher3/BaseContainerView;Ljava/lang/Runnable;Landroid/view/View;Lcom/android/launcher3/am$a;)V

    invoke-virtual {v12, v7}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 650
    iput-object v12, v6, Lcom/android/launcher3/am;->Fg:Landroid/animation/AnimatorSet;

    .line 651
    iget-object v0, v6, Lcom/android/launcher3/am;->Fg:Landroid/animation/AnimatorSet;

    invoke-virtual {v0, v15}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 652
    new-instance v0, Lcom/android/launcher3/am$b;

    const/4 v1, 0x0

    invoke-direct {v0, v6, v12, v1}, Lcom/android/launcher3/am$b;-><init>(Lcom/android/launcher3/am;Landroid/animation/AnimatorSet;Landroid/view/View;)V

    move-object/from16 v1, p4

    invoke-virtual {v1, v0}, Lcom/android/launcher3/BaseContainerView;->post(Ljava/lang/Runnable;)Z

    goto :goto_2

    :cond_6
    move-object v1, v8

    move-object/from16 v15, v18

    move-object/from16 v10, v19

    const/4 v0, 0x1

    if-ne v9, v0, :cond_8

    .line 655
    invoke-virtual {v15, v10}, Ldef/gl;->addView(Landroid/view/View;)V

    .line 657
    new-instance v0, Lcom/android/launcher3/am$2;

    move-object/from16 v2, p7

    invoke-direct {v0, v6, v2, v11}, Lcom/android/launcher3/am$2;-><init>(Lcom/android/launcher3/am;Ljava/lang/Runnable;Lcom/android/launcher3/am$a;)V

    invoke-virtual {v12, v0}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 679
    iget-object v0, v6, Lcom/android/launcher3/am;->Ac:Lcom/android/launcher3/allapps/d;

    move/from16 v2, v17

    int-to-long v2, v2

    invoke-virtual {v0, v12, v2, v3}, Lcom/android/launcher3/allapps/d;->b(Landroid/animation/AnimatorSet;J)Z

    move-result v0

    .line 681
    new-instance v2, Lcom/android/launcher3/am$b;

    move-object/from16 v3, v21

    invoke-direct {v2, v6, v12, v3}, Lcom/android/launcher3/am$b;-><init>(Lcom/android/launcher3/am;Landroid/animation/AnimatorSet;Landroid/view/View;)V

    .line 682
    iput-object v12, v6, Lcom/android/launcher3/am;->Fg:Landroid/animation/AnimatorSet;

    .line 683
    iget-object v3, v6, Lcom/android/launcher3/am;->Fg:Landroid/animation/AnimatorSet;

    invoke-virtual {v3, v15}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    if-eqz v0, :cond_7

    .line 685
    invoke-virtual {v1, v2}, Lcom/android/launcher3/BaseContainerView;->post(Ljava/lang/Runnable;)Z

    goto :goto_2

    .line 687
    :cond_7
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    :cond_8
    :goto_2
    return-void

    :cond_9
    :goto_3
    move-object v1, v8

    move-object v2, v10

    .line 524
    sget-object v0, Lcom/android/launcher3/Workspace$State;->NORMAL_HIDDEN:Lcom/android/launcher3/Workspace$State;

    move-object/from16 v3, p1

    if-ne v3, v0, :cond_a

    .line 525
    iget-object v0, v6, Lcom/android/launcher3/am;->Ac:Lcom/android/launcher3/allapps/d;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/d;->nZ()V

    :cond_a
    const/16 v0, 0x8

    .line 527
    invoke-virtual {v1, v0}, Lcom/android/launcher3/BaseContainerView;->setVisibility(I)V

    .line 528
    invoke-virtual/range {p8 .. p8}, Lcom/android/launcher3/am$a;->lv()V

    if-eqz v2, :cond_b

    .line 532
    invoke-interface/range {p7 .. p7}, Ljava/lang/Runnable;->run()V

    :cond_b
    return-void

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

.method protected a(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZILjava/lang/Runnable;)V
    .locals 9

    .line 387
    new-instance v8, Lcom/android/launcher3/am$6;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {v8, p0, v0}, Lcom/android/launcher3/am$6;-><init>(Lcom/android/launcher3/am;F)V

    .line 418
    iget-object v0, p0, Lcom/android/launcher3/am;->pD:Lcom/android/launcher3/Launcher;

    .line 419
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jo()Landroid/view/View;

    move-result-object v3

    iget-object v0, p0, Lcom/android/launcher3/am;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jr()Lcom/android/launcher3/BaseContainerView;

    move-result-object v4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v5, p3

    move v6, p4

    move-object v7, p5

    .line 418
    invoke-virtual/range {v0 .. v8}, Lcom/android/launcher3/am;->a(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;Landroid/view/View;Lcom/android/launcher3/BaseContainerView;ZILjava/lang/Runnable;Lcom/android/launcher3/am$a;)V

    return-void
.end method

.method protected a(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V
    .locals 10

    .line 429
    iget-object v0, p0, Lcom/android/launcher3/am;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->js()Lcom/android/launcher3/widget/WidgetsContainerView;

    move-result-object v5

    .line 430
    new-instance v9, Lcom/android/launcher3/am$7;

    const v0, 0x3e99999a    # 0.3f

    invoke-direct {v9, p0, v0}, Lcom/android/launcher3/am$7;-><init>(Lcom/android/launcher3/am;F)V

    .line 447
    iget-object v0, p0, Lcom/android/launcher3/am;->pD:Lcom/android/launcher3/Launcher;

    .line 449
    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jp()Landroid/view/View;

    move-result-object v4

    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v6, p3

    move-object v8, p4

    .line 447
    invoke-virtual/range {v1 .. v9}, Lcom/android/launcher3/am;->a(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;Landroid/view/View;Lcom/android/launcher3/BaseContainerView;ZILjava/lang/Runnable;Lcom/android/launcher3/am$a;)V

    return-void
.end method

.method protected a(Lcom/android/launcher3/Workspace$State;ZZLandroid/animation/AnimatorSet;Ldef/gl;)V
    .locals 1

    .line 369
    iget-object v0, p0, Lcom/android/launcher3/am;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, p1, p2, p5}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/Workspace$State;ZLdef/gl;)Landroid/animation/Animator;

    move-result-object p1

    if-eqz p2, :cond_0

    if-eqz p3, :cond_0

    if-eqz p1, :cond_0

    .line 375
    invoke-virtual {p4, p1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    :cond_0
    return-void
.end method

.method public al(Z)V
    .locals 8

    .line 130
    iget-object v0, p0, Lcom/android/launcher3/am;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jr()Lcom/android/launcher3/BaseContainerView;

    move-result-object v4

    .line 131
    iget-object v0, p0, Lcom/android/launcher3/am;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jo()Landroid/view/View;

    move-result-object v3

    .line 132
    new-instance v7, Lcom/android/launcher3/am$1;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {v7, p0, v0}, Lcom/android/launcher3/am$1;-><init>(Lcom/android/launcher3/am;F)V

    .line 158
    sget-object v2, Lcom/android/launcher3/Workspace$State;->NORMAL_HIDDEN:Lcom/android/launcher3/Workspace$State;

    const/4 v6, 0x1

    move-object v1, p0

    move v5, p1

    invoke-virtual/range {v1 .. v7}, Lcom/android/launcher3/am;->a(Lcom/android/launcher3/Workspace$State;Landroid/view/View;Lcom/android/launcher3/BaseContainerView;ZILcom/android/launcher3/am$a;)V

    return-void
.end method

.method public am(Z)V
    .locals 8

    .line 166
    iget-object v0, p0, Lcom/android/launcher3/am;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->js()Lcom/android/launcher3/widget/WidgetsContainerView;

    move-result-object v4

    .line 167
    iget-object v0, p0, Lcom/android/launcher3/am;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jp()Landroid/view/View;

    move-result-object v3

    .line 168
    sget-object v2, Lcom/android/launcher3/Workspace$State;->OVERVIEW_HIDDEN:Lcom/android/launcher3/Workspace$State;

    new-instance v7, Lcom/android/launcher3/am$3;

    const v0, 0x3e99999a    # 0.3f

    invoke-direct {v7, p0, v0}, Lcom/android/launcher3/am$3;-><init>(Lcom/android/launcher3/am;F)V

    const/4 v6, 0x0

    move-object v1, p0

    move v5, p1

    invoke-virtual/range {v1 .. v7}, Lcom/android/launcher3/am;->a(Lcom/android/launcher3/Workspace$State;Landroid/view/View;Lcom/android/launcher3/BaseContainerView;ZILcom/android/launcher3/am$a;)V

    return-void
.end method

.method protected b(Lcom/android/launcher3/Workspace$State;Lcom/android/launcher3/Workspace$State;ZLjava/lang/Runnable;)V
    .locals 8

    .line 459
    iget-object p1, p0, Lcom/android/launcher3/am;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object p1

    .line 460
    new-instance v6, Ldef/gl;

    invoke-direct {v6}, Ldef/gl;-><init>()V

    .line 461
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v7

    .line 464
    invoke-virtual {p0}, Lcom/android/launcher3/am;->bh()V

    move-object v0, p0

    move-object v1, p2

    move v2, p3

    move v3, p3

    move-object v4, v7

    move-object v5, v6

    .line 466
    invoke-virtual/range {v0 .. v5}, Lcom/android/launcher3/am;->a(Lcom/android/launcher3/Workspace$State;ZZLandroid/animation/AnimatorSet;Ldef/gl;)V

    .line 467
    iget-object p2, p0, Lcom/android/launcher3/am;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p2}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object p2

    invoke-virtual {p2}, Ldef/he;->rg()V

    const/4 p2, 0x0

    if-eqz p3, :cond_0

    .line 470
    new-instance p3, Lcom/android/launcher3/am$8;

    invoke-direct {p3, p0, p4}, Lcom/android/launcher3/am$8;-><init>(Lcom/android/launcher3/am;Ljava/lang/Runnable;)V

    invoke-virtual {v7, p3}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 482
    invoke-virtual {v7, v6}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 483
    new-instance p3, Lcom/android/launcher3/am$b;

    invoke-direct {p3, p0, v7, p2}, Lcom/android/launcher3/am$b;-><init>(Lcom/android/launcher3/am;Landroid/animation/AnimatorSet;Landroid/view/View;)V

    invoke-virtual {p1, p3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 484
    iput-object v7, p0, Lcom/android/launcher3/am;->Fg:Landroid/animation/AnimatorSet;

    goto :goto_0

    :cond_0
    if-eqz p4, :cond_1

    .line 488
    invoke-interface {p4}, Ljava/lang/Runnable;->run()V

    .line 491
    :cond_1
    iput-object p2, p0, Lcom/android/launcher3/am;->Fg:Landroid/animation/AnimatorSet;

    :goto_0
    return-void
.end method

.method protected bh()V
    .locals 3

    .line 696
    iget-object v0, p0, Lcom/android/launcher3/am;->Fg:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    .line 697
    iget-object v0, p0, Lcom/android/launcher3/am;->Fg:Landroid/animation/AnimatorSet;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 698
    iget-object v0, p0, Lcom/android/launcher3/am;->Fg:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    const/4 v0, 0x0

    .line 699
    iput-object v0, p0, Lcom/android/launcher3/am;->Fg:Landroid/animation/AnimatorSet;

    :cond_0
    return-void
.end method

.method protected lt()V
    .locals 1

    const/4 v0, 0x0

    .line 704
    iput-object v0, p0, Lcom/android/launcher3/am;->Fg:Landroid/animation/AnimatorSet;

    return-void
.end method
