.class public Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;
.super Ljava/lang/Object;
.source "ShortcutMenuAnimationUtil.java"


# static fields
.field public static final DELAY_DURATION:I = 0xc8

.field private static final TAG:Ljava/lang/String; = "ShortcutMenuAnimationUtil"

.field public static final cpA:Landroid/view/animation/Interpolator;

.field public static final cpt:Landroid/view/animation/Interpolator;

.field public static final cpu:Landroid/view/animation/Interpolator;

.field public static final cpv:F = 0.1f

.field public static final cpw:F = 0.1f

.field public static final cpx:I = 0xc8

.field public static final cpy:I = 0x190

.field public static final cpz:Landroid/view/animation/Interpolator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    new-instance v0, Landroid/support/v4/view/animation/LinearOutSlowInInterpolator;

    invoke-direct {v0}, Landroid/support/v4/view/animation/LinearOutSlowInInterpolator;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;->cpt:Landroid/view/animation/Interpolator;

    .line 35
    new-instance v0, Landroid/support/v4/view/animation/FastOutLinearInInterpolator;

    invoke-direct {v0}, Landroid/support/v4/view/animation/FastOutLinearInInterpolator;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;->cpu:Landroid/view/animation/Interpolator;

    .line 43
    new-instance v0, Landroid/support/v4/view/animation/FastOutLinearInInterpolator;

    invoke-direct {v0}, Landroid/support/v4/view/animation/FastOutLinearInInterpolator;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;->cpz:Landroid/view/animation/Interpolator;

    .line 44
    new-instance v0, Landroid/support/v4/view/animation/LinearOutSlowInInterpolator;

    invoke-direct {v0}, Landroid/support/v4/view/animation/LinearOutSlowInInterpolator;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;->cpA:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(IZLandroid/view/View;Landroid/support/v7/widget/RecyclerView;Ljava/lang/Runnable;)Landroid/animation/Animator;
    .locals 26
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

    move/from16 v0, p1

    move-object/from16 v1, p2

    const-string v2, "ShortcutMenuAnimationUtil"

    .line 50
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " ShortcutMenuAnimateInDuration = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v4, Ldef/atg;->bIK:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " , ShortcutMenuAnimateOutDuration = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v4, Ldef/atg;->bIL:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    new-instance v2, Landroid/animation/AnimatorSet;

    invoke-direct {v2}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v4, 0x1

    move/from16 v5, p0

    if-ne v5, v4, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .line 54
    :goto_0
    invoke-virtual/range {p3 .. p3}, Landroid/support/v7/widget/RecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object v6

    check-cast v6, Landroid/support/v7/widget/GridLayoutManager;

    .line 55
    invoke-virtual {v6}, Landroid/support/v7/widget/GridLayoutManager;->getSpanCount()I

    move-result v6

    .line 57
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;->em(Landroid/content/Context;)F

    move-result v7

    if-eqz v0, :cond_1

    .line 58
    sget v8, Ldef/atg;->bIK:I

    goto :goto_1

    :cond_1
    sget v8, Ldef/atg;->bIL:I

    :goto_1
    int-to-float v8, v8

    mul-float v8, v8, v7

    float-to-int v7, v8

    .line 62
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    const/high16 v9, 0x428c0000    # 70.0f

    invoke-static {v8, v9}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v8

    if-eqz v5, :cond_2

    if-nez v0, :cond_3

    :cond_2
    if-nez v5, :cond_4

    if-nez v0, :cond_4

    :cond_3
    const/4 v10, -0x1

    goto :goto_2

    :cond_4
    const/4 v10, 0x1

    :goto_2
    mul-int v8, v8, v10

    if-eqz v0, :cond_5

    move v10, v8

    goto :goto_3

    :cond_5
    const/4 v10, 0x0

    :goto_3
    if-eqz v0, :cond_6

    const/4 v8, 0x0

    :cond_6
    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    if-eqz v0, :cond_7

    const/4 v13, 0x0

    goto :goto_4

    :cond_7
    const/high16 v13, 0x3f800000    # 1.0f

    :goto_4
    if-eqz v0, :cond_8

    goto :goto_5

    :cond_8
    const/4 v11, 0x0

    .line 69
    :goto_5
    new-instance v12, Ldef/gl;

    invoke-direct {v12}, Ldef/gl;-><init>()V

    .line 71
    invoke-virtual/range {p3 .. p3}, Landroid/support/v7/widget/RecyclerView;->getChildCount()I

    move-result v14

    if-eqz v5, :cond_9

    add-int/lit8 v15, v14, -0x1

    goto :goto_6

    :cond_9
    const/4 v15, 0x0

    :goto_6
    move v9, v7

    const/4 v4, 0x0

    :goto_7
    if-ltz v15, :cond_11

    if-ge v15, v14, :cond_11

    move-object/from16 v3, p3

    .line 75
    invoke-virtual {v3, v15}, Landroid/support/v7/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    .line 76
    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v18

    check-cast v18, Landroid/support/v7/widget/GridLayoutManager$LayoutParams;

    .line 77
    invoke-virtual/range {v18 .. v18}, Landroid/support/v7/widget/GridLayoutManager$LayoutParams;->getSpanIndex()I

    move-result v19

    if-eqz v5, :cond_a

    sub-int v20, v6, v19

    .line 78
    invoke-virtual/range {v18 .. v18}, Landroid/support/v7/widget/GridLayoutManager$LayoutParams;->getSpanSize()I

    move-result v21

    sub-int v20, v20, v21

    move/from16 v22, v14

    move/from16 v3, v20

    goto :goto_8

    :cond_a
    move/from16 v22, v14

    move/from16 v3, v19

    :goto_8
    int-to-float v14, v4

    const v20, 0x3dcccccd    # 0.1f

    mul-float v14, v14, v20

    int-to-float v3, v3

    mul-float v3, v3, v20

    add-float/2addr v14, v3

    int-to-float v3, v7

    mul-float v14, v14, v3

    float-to-int v3, v14

    .line 80
    sget-object v14, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    move/from16 v23, v15

    const/4 v1, 0x2

    new-array v15, v1, [F

    int-to-float v1, v10

    const/16 v17, 0x0

    aput v1, v15, v17

    move/from16 v24, v10

    int-to-float v10, v8

    const/16 v16, 0x1

    aput v10, v15, v16

    .line 81
    invoke-static {v14, v15}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v10

    .line 82
    sget-object v14, Landroid/view/View;->ALPHA:Landroid/util/Property;

    move/from16 v25, v4

    const/4 v15, 0x2

    new-array v4, v15, [F

    aput v13, v4, v17

    aput v11, v4, v16

    .line 83
    invoke-static {v14, v4}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v4

    .line 84
    new-array v14, v15, [Landroid/animation/PropertyValuesHolder;

    aput-object v10, v14, v17

    aput-object v4, v14, v16

    invoke-static {v9, v14}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v4

    int-to-long v14, v3

    .line 85
    invoke-virtual {v4, v14, v15}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    int-to-long v14, v7

    .line 86
    invoke-virtual {v4, v14, v15}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 87
    invoke-virtual {v12, v9}, Ldef/gl;->addView(Landroid/view/View;)V

    if-eqz v0, :cond_b

    .line 88
    sget-object v10, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;->cpt:Landroid/view/animation/Interpolator;

    goto :goto_9

    :cond_b
    sget-object v10, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;->cpu:Landroid/view/animation/Interpolator;

    :goto_9
    invoke-virtual {v4, v10}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 89
    new-instance v10, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$1;

    invoke-direct {v10, v9, v11, v8}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$1;-><init>(Landroid/view/View;FI)V

    invoke-virtual {v4, v10}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 97
    invoke-virtual {v2, v4}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    add-int/2addr v3, v7

    if-eqz v0, :cond_c

    .line 100
    invoke-virtual {v9, v13}, Landroid/view/View;->setAlpha(F)V

    .line 101
    invoke-virtual {v9, v1}, Landroid/view/View;->setTranslationY(F)V

    :cond_c
    if-nez v5, :cond_d

    .line 104
    invoke-virtual/range {v18 .. v18}, Landroid/support/v7/widget/GridLayoutManager$LayoutParams;->getSpanSize()I

    move-result v1

    add-int v1, v19, v1

    if-ge v1, v6, :cond_e

    :cond_d
    add-int/lit8 v19, v19, -0x1

    if-gez v19, :cond_f

    :cond_e
    add-int/lit8 v4, v25, 0x1

    goto :goto_a

    :cond_f
    move/from16 v4, v25

    :goto_a
    if-eqz v5, :cond_10

    const/4 v1, -0x1

    goto :goto_b

    :cond_10
    const/4 v1, 0x1

    :goto_b
    add-int v15, v23, v1

    move v9, v3

    move/from16 v14, v22

    move/from16 v10, v24

    move-object/from16 v1, p2

    goto/16 :goto_7

    .line 110
    :cond_11
    sget-object v1, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v3, 0x2

    new-array v3, v3, [F

    const/4 v4, 0x0

    aput v13, v3, v4

    const/4 v4, 0x1

    aput v11, v3, v4

    move-object/from16 v4, p2

    invoke-static {v4, v1, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    if-eqz v0, :cond_12

    int-to-long v5, v9

    .line 112
    invoke-virtual {v1, v5, v6}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    goto :goto_c

    :cond_12
    int-to-float v3, v9

    const v5, 0x3ecccccd    # 0.4f

    mul-float v5, v5, v3

    float-to-long v5, v5

    .line 114
    invoke-virtual {v1, v5, v6}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    const v5, 0x3f19999a    # 0.6f

    mul-float v3, v3, v5

    float-to-long v5, v3

    .line 115
    invoke-virtual {v1, v5, v6}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 117
    :goto_c
    invoke-virtual {v12, v4}, Ldef/gl;->addView(Landroid/view/View;)V

    .line 119
    invoke-virtual {v2, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 120
    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$2;

    move-object/from16 v3, p4

    invoke-direct {v1, v0, v9, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$2;-><init>(ZILjava/lang/Runnable;)V

    invoke-virtual {v2, v1}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-object v2
.end method

.method public static a(ZLandroid/view/View;Landroid/view/View;Landroid/view/View;Ljava/lang/Runnable;)Landroid/animation/AnimatorSet;
    .locals 17
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Ljava/lang/Runnable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    move/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    .line 138
    new-instance v4, Landroid/animation/AnimatorSet;

    invoke-direct {v4}, Landroid/animation/AnimatorSet;-><init>()V

    xor-int/lit8 v5, v0, 0x1

    .line 141
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    const/high16 v7, 0x42a00000    # 80.0f

    invoke-static {v6, v7}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v6

    .line 142
    invoke-virtual/range {p3 .. p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    const/high16 v8, 0x42480000    # 50.0f

    invoke-static {v7, v8}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v7

    if-eqz v5, :cond_0

    move v8, v6

    goto :goto_0

    :cond_0
    move v8, v7

    :goto_0
    const/4 v9, 0x0

    if-eqz v5, :cond_1

    neg-int v10, v8

    goto :goto_1

    :cond_1
    const/4 v10, 0x0

    :goto_1
    if-eqz v5, :cond_2

    const/4 v8, 0x0

    goto :goto_2

    :cond_2
    neg-int v8, v8

    :goto_2
    if-eqz v5, :cond_3

    const/4 v13, 0x0

    goto :goto_3

    :cond_3
    const/high16 v13, 0x3f800000    # 1.0f

    :goto_3
    if-eqz v5, :cond_4

    const/high16 v14, 0x3f800000    # 1.0f

    goto :goto_4

    :cond_4
    const/4 v14, 0x0

    .line 150
    :goto_4
    sget-object v15, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    const/4 v11, 0x2

    new-array v12, v11, [F

    int-to-float v10, v10

    aput v10, v12, v9

    int-to-float v8, v8

    const/4 v10, 0x1

    aput v8, v12, v10

    .line 151
    invoke-static {v15, v12}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v8

    .line 152
    sget-object v12, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v15, v11, [F

    aput v13, v15, v9

    aput v14, v15, v10

    .line 153
    invoke-static {v12, v15}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v12

    .line 155
    new-array v13, v11, [Landroid/animation/PropertyValuesHolder;

    aput-object v8, v13, v9

    aput-object v12, v13, v10

    .line 156
    invoke-static {v1, v13}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v13

    if-eqz v5, :cond_5

    const-wide/16 v14, 0x190

    goto :goto_5

    :cond_5
    const-wide/16 v14, 0xc8

    .line 157
    :goto_5
    invoke-virtual {v13, v14, v15}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    if-eqz v5, :cond_6

    .line 158
    sget-object v14, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;->cpA:Landroid/view/animation/Interpolator;

    goto :goto_6

    :cond_6
    sget-object v14, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;->cpz:Landroid/view/animation/Interpolator;

    :goto_6
    invoke-virtual {v13, v14}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 160
    new-array v14, v11, [Landroid/animation/PropertyValuesHolder;

    aput-object v8, v14, v9

    aput-object v12, v14, v10

    .line 161
    invoke-static {v2, v14}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v8

    if-eqz v5, :cond_7

    const-wide/16 v14, 0x190

    goto :goto_7

    :cond_7
    const-wide/16 v14, 0xc8

    .line 162
    :goto_7
    invoke-virtual {v8, v14, v15}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    if-eqz v5, :cond_8

    .line 163
    sget-object v12, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;->cpA:Landroid/view/animation/Interpolator;

    goto :goto_8

    :cond_8
    sget-object v12, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;->cpz:Landroid/view/animation/Interpolator;

    :goto_8
    invoke-virtual {v8, v12}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 165
    new-instance v12, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$3;

    invoke-direct {v12, v5, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$3;-><init>(ZLandroid/view/View;Landroid/view/View;)V

    invoke-virtual {v13, v12}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    if-eqz v0, :cond_9

    goto :goto_9

    :cond_9
    move v6, v7

    :goto_9
    if-eqz v0, :cond_a

    move v1, v6

    goto :goto_a

    :cond_a
    const/4 v1, 0x0

    :goto_a
    if-eqz v0, :cond_b

    const/4 v6, 0x0

    :cond_b
    if-eqz v0, :cond_c

    const/4 v2, 0x0

    goto :goto_b

    :cond_c
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_b
    if-eqz v0, :cond_d

    const/high16 v16, 0x3f800000    # 1.0f

    goto :goto_c

    :cond_d
    const/16 v16, 0x0

    .line 190
    :goto_c
    sget-object v7, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    new-array v12, v11, [F

    int-to-float v1, v1

    aput v1, v12, v9

    int-to-float v1, v6

    aput v1, v12, v10

    .line 191
    invoke-static {v7, v12}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v1

    .line 192
    sget-object v6, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v7, v11, [F

    aput v2, v7, v9

    aput v16, v7, v10

    .line 193
    invoke-static {v6, v7}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v2

    .line 195
    new-array v6, v11, [Landroid/animation/PropertyValuesHolder;

    aput-object v1, v6, v9

    aput-object v2, v6, v10

    .line 196
    invoke-static {v3, v6}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v1

    if-eqz v0, :cond_e

    const-wide/16 v6, 0x190

    goto :goto_d

    :cond_e
    const-wide/16 v6, 0xc8

    .line 197
    :goto_d
    invoke-virtual {v1, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_f

    .line 198
    sget-object v2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;->cpA:Landroid/view/animation/Interpolator;

    goto :goto_e

    :cond_f
    sget-object v2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;->cpz:Landroid/view/animation/Interpolator;

    :goto_e
    invoke-virtual {v1, v2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 199
    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$4;

    invoke-direct {v2, v0, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$4;-><init>(ZLandroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    if-eqz v5, :cond_10

    const-wide/16 v5, 0xc8

    .line 216
    invoke-virtual {v13, v5, v6}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 217
    invoke-virtual {v8, v5, v6}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    goto :goto_f

    :cond_10
    const-wide/16 v5, 0xc8

    .line 219
    invoke-virtual {v1, v5, v6}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 222
    :goto_f
    invoke-virtual {v4, v13}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object v0

    invoke-virtual {v0, v8}, Landroid/animation/AnimatorSet$Builder;->with(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet$Builder;->with(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 224
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$5;

    move-object/from16 v1, p4

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b$5;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v4, v0}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 232
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$b$UfKAEv8cUh6vyog5D0_XMFwFaME;

    invoke-direct {v0, v4}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/-$$Lambda$b$UfKAEv8cUh6vyog5D0_XMFwFaME;-><init>(Landroid/animation/AnimatorSet;)V

    invoke-virtual {v3, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-object v4
.end method

.method private static synthetic d(Landroid/animation/AnimatorSet;)V
    .locals 0

    .line 232
    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method private static em(Landroid/content/Context;)F
    .locals 2

    const-string v0, "settings_key_new_quick_menu_velocity"

    const/4 v1, 0x0

    .line 237
    invoke-static {p0, v0, v1}, Lcom/mimikko/common/utils/h;->d(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    packed-switch p0, :pswitch_data_0

    const/high16 p0, 0x3f800000    # 1.0f

    goto :goto_0

    :pswitch_0
    const p0, 0x3f19999a    # 0.6f

    goto :goto_0

    :pswitch_1
    const/high16 p0, 0x3f400000    # 0.75f

    :goto_0
    return p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static synthetic lambda$UfKAEv8cUh6vyog5D0_XMFwFaME(Landroid/animation/AnimatorSet;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/b;->d(Landroid/animation/AnimatorSet;)V

    return-void
.end method
