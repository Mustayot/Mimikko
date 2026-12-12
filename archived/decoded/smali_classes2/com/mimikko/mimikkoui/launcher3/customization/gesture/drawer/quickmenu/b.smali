.class public Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/b;
.super Ljava/lang/Object;
.source "QuickMenuAnimationUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(IZLandroid/view/View;Landroid/support/v7/widget/RecyclerView;Ljava/lang/Runnable;)Landroid/animation/Animator;
    .locals 19
    .param p2    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/support/v7/widget/RecyclerView;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Ljava/lang/Runnable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 28
    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x1

    move/from16 v4, p0

    if-ne v4, v3, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 30
    :goto_0
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const/high16 v6, 0x428c0000    # 70.0f

    invoke-static {v5, v6}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v5

    if-eqz v4, :cond_1

    if-nez p1, :cond_2

    :cond_1
    if-nez v4, :cond_3

    if-nez p1, :cond_3

    :cond_2
    const/4 v7, -0x1

    goto :goto_1

    :cond_3
    const/4 v7, 0x1

    :goto_1
    mul-int v5, v5, v7

    if-eqz p1, :cond_4

    move v7, v5

    goto :goto_2

    :cond_4
    const/4 v7, 0x0

    :goto_2
    if-eqz p1, :cond_5

    const/4 v5, 0x0

    :cond_5
    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    if-eqz p1, :cond_6

    const/4 v10, 0x0

    goto :goto_3

    :cond_6
    const/high16 v10, 0x3f800000    # 1.0f

    :goto_3
    if-eqz p1, :cond_7

    goto :goto_4

    :cond_7
    const/4 v8, 0x0

    .line 41
    :goto_4
    invoke-virtual/range {p3 .. p3}, Landroid/support/v7/widget/RecyclerView;->getChildCount()I

    move-result v11

    if-eqz v4, :cond_8

    add-int/lit8 v12, v11, -0x1

    goto :goto_5

    :cond_8
    const/4 v12, 0x0

    :goto_5
    const/16 v13, 0xc8

    :goto_6
    const/4 v14, 0x2

    if-ltz v12, :cond_c

    if-ge v12, v11, :cond_c

    move-object/from16 v15, p3

    .line 44
    invoke-virtual {v15, v12}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v13

    if-eqz v4, :cond_9

    sub-int v16, v11, v12

    add-int/lit8 v16, v16, -0x1

    mul-int/lit8 v16, v16, 0x1e

    :goto_7
    move/from16 v6, v16

    goto :goto_8

    :cond_9
    mul-int/lit8 v16, v12, 0x1e

    goto :goto_7

    .line 48
    :goto_8
    sget-object v9, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    new-array v3, v14, [F

    int-to-float v14, v7

    aput v14, v3, v2

    int-to-float v2, v5

    const/16 v16, 0x1

    aput v2, v3, v16

    .line 49
    invoke-static {v9, v3}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v2

    .line 50
    sget-object v3, Landroid/view/View;->ALPHA:Landroid/util/Property;

    move/from16 v18, v7

    const/4 v9, 0x2

    new-array v7, v9, [F

    const/16 v17, 0x0

    aput v10, v7, v17

    aput v8, v7, v16

    .line 51
    invoke-static {v3, v7}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v3

    .line 52
    new-array v7, v9, [Landroid/animation/PropertyValuesHolder;

    aput-object v2, v7, v17

    aput-object v3, v7, v16

    invoke-static {v13, v7}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v2

    int-to-long v6, v6

    .line 53
    invoke-virtual {v2, v6, v7}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    const/16 v3, 0xc8

    int-to-long v6, v3

    .line 54
    invoke-virtual {v2, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 55
    new-instance v6, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/b$1;

    invoke-direct {v6, v13, v8, v5}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/b$1;-><init>(Landroid/view/View;FI)V

    invoke-virtual {v2, v6}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    const/16 v6, 0xe6

    if-eqz p1, :cond_a

    .line 64
    invoke-virtual {v13, v10}, Landroid/view/View;->setAlpha(F)V

    .line 65
    invoke-virtual {v13, v14}, Landroid/view/View;->setTranslationY(F)V

    .line 67
    :cond_a
    invoke-virtual {v1, v2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    if-eqz v4, :cond_b

    const/4 v2, -0x1

    goto :goto_9

    :cond_b
    const/4 v2, 0x1

    :goto_9
    add-int/2addr v12, v2

    move/from16 v7, v18

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v13, 0xe6

    goto :goto_6

    .line 70
    :cond_c
    sget-object v2, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v3, 0x2

    new-array v3, v3, [F

    const/4 v4, 0x0

    aput v10, v3, v4

    const/4 v4, 0x1

    aput v8, v3, v4

    move-object/from16 v4, p2

    invoke-static {v4, v2, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    if-eqz p1, :cond_d

    int-to-float v0, v13

    const/high16 v3, 0x3f400000    # 0.75f

    mul-float v0, v0, v3

    float-to-long v3, v0

    .line 72
    invoke-virtual {v2, v3, v4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    goto :goto_a

    :cond_d
    int-to-float v0, v13

    const v3, 0x3ecccccd    # 0.4f

    mul-float v3, v3, v0

    float-to-long v3, v3

    .line 74
    invoke-virtual {v2, v3, v4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    const v3, 0x3f19999a    # 0.6f

    mul-float v0, v0, v3

    float-to-long v3, v0

    .line 75
    invoke-virtual {v2, v3, v4}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 78
    :goto_a
    invoke-virtual {v1, v2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 79
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/b$2;

    move-object/from16 v2, p4

    invoke-direct {v0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/b$2;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1, v0}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-object v1
.end method
