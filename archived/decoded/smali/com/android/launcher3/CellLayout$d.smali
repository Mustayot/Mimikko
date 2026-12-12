.class Lcom/android/launcher3/CellLayout$d;
.super Ljava/lang/Object;
.source "CellLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/CellLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "d"
.end annotation


# static fields
.field private static final ug:I = 0x12c

.field private static final uh:I = 0x15e

.field private static final ui:F = 4.0f

.field public static final uj:I = 0x0

.field public static final uk:I = 0x1


# instance fields
.field final mode:I

.field final tY:Landroid/view/View;

.field tZ:F

.field final synthetic tz:Lcom/android/launcher3/CellLayout;

.field ua:F

.field ub:F

.field uc:F

.field final ud:F

.field ue:F

.field uf:Z

.field ul:Landroid/animation/Animator;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/CellLayout;Landroid/view/View;IIIIIII)V
    .locals 14

    move-object v0, p0

    move-object v7, p1

    move/from16 v8, p3

    .line 2130
    iput-object v7, v0, Lcom/android/launcher3/CellLayout$d;->tz:Lcom/android/launcher3/CellLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v9, 0x0

    .line 2118
    iput-boolean v9, v0, Lcom/android/launcher3/CellLayout$d;->uf:Z

    .line 2131
    iget-object v6, v7, Lcom/android/launcher3/CellLayout;->st:[I

    move-object v1, p1

    move/from16 v2, p4

    move/from16 v3, p5

    move/from16 v4, p8

    move/from16 v5, p9

    invoke-virtual/range {v1 .. v6}, Lcom/android/launcher3/CellLayout;->a(IIII[I)V

    .line 2132
    iget-object v1, v7, Lcom/android/launcher3/CellLayout;->st:[I

    aget v10, v1, v9

    .line 2133
    iget-object v1, v7, Lcom/android/launcher3/CellLayout;->st:[I

    const/4 v11, 0x1

    aget v12, v1, v11

    .line 2134
    iget-object v6, v7, Lcom/android/launcher3/CellLayout;->st:[I

    move-object v1, p1

    move/from16 v2, p6

    move/from16 v3, p7

    invoke-virtual/range {v1 .. v6}, Lcom/android/launcher3/CellLayout;->a(IIII[I)V

    .line 2135
    iget-object v1, v7, Lcom/android/launcher3/CellLayout;->st:[I

    aget v1, v1, v9

    .line 2136
    iget-object v2, v7, Lcom/android/launcher3/CellLayout;->st:[I

    aget v2, v2, v11

    sub-int/2addr v1, v10

    sub-int/2addr v2, v12

    move-object/from16 v3, p2

    .line 2140
    iput-object v3, v0, Lcom/android/launcher3/CellLayout$d;->tY:Landroid/view/View;

    .line 2141
    iput v8, v0, Lcom/android/launcher3/CellLayout$d;->mode:I

    .line 2142
    invoke-virtual {p0, v9}, Lcom/android/launcher3/CellLayout$d;->V(Z)V

    .line 2143
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40800000    # 4.0f

    div-float/2addr v4, v3

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v3, v4

    iget v4, v0, Lcom/android/launcher3/CellLayout$d;->ue:F

    mul-float v3, v3, v4

    iput v3, v0, Lcom/android/launcher3/CellLayout$d;->ud:F

    .line 2144
    iget v3, v0, Lcom/android/launcher3/CellLayout$d;->ub:F

    iput v3, v0, Lcom/android/launcher3/CellLayout$d;->tZ:F

    .line 2145
    iget v3, v0, Lcom/android/launcher3/CellLayout$d;->uc:F

    iput v3, v0, Lcom/android/launcher3/CellLayout$d;->ua:F

    if-nez v8, :cond_0

    const/4 v11, -0x1

    :cond_0
    if-ne v1, v2, :cond_1

    if-nez v1, :cond_1

    goto/16 :goto_0

    :cond_1
    if-nez v2, :cond_2

    .line 2150
    iget v2, v0, Lcom/android/launcher3/CellLayout$d;->tZ:F

    neg-int v3, v11

    int-to-float v3, v3

    int-to-float v1, v1

    invoke-static {v1}, Ljava/lang/Math;->signum(F)F

    move-result v1

    mul-float v3, v3, v1

    iget v1, v7, Lcom/android/launcher3/CellLayout;->tk:F

    mul-float v3, v3, v1

    add-float/2addr v2, v3

    iput v2, v0, Lcom/android/launcher3/CellLayout$d;->tZ:F

    goto :goto_0

    :cond_2
    if-nez v1, :cond_3

    .line 2152
    iget v1, v0, Lcom/android/launcher3/CellLayout$d;->ua:F

    neg-int v3, v11

    int-to-float v3, v3

    int-to-float v2, v2

    invoke-static {v2}, Ljava/lang/Math;->signum(F)F

    move-result v2

    mul-float v3, v3, v2

    iget v2, v7, Lcom/android/launcher3/CellLayout;->tk:F

    mul-float v3, v3, v2

    add-float/2addr v1, v3

    iput v1, v0, Lcom/android/launcher3/CellLayout$d;->ua:F

    goto :goto_0

    :cond_3
    int-to-float v2, v2

    int-to-float v1, v1

    div-float v3, v2, v1

    float-to-double v3, v3

    .line 2154
    invoke-static {v3, v4}, Ljava/lang/Math;->atan(D)D

    move-result-wide v3

    .line 2155
    iget v5, v0, Lcom/android/launcher3/CellLayout$d;->tZ:F

    neg-int v6, v11

    int-to-float v6, v6

    invoke-static {v1}, Ljava/lang/Math;->signum(F)F

    move-result v1

    mul-float v1, v1, v6

    float-to-double v8, v1

    .line 2156
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    iget v1, v7, Lcom/android/launcher3/CellLayout;->tk:F

    float-to-double v12, v1

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v10, v10, v12

    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v8, v8, v10

    double-to-int v1, v8

    int-to-float v1, v1

    add-float/2addr v5, v1

    iput v5, v0, Lcom/android/launcher3/CellLayout$d;->tZ:F

    .line 2157
    iget v1, v0, Lcom/android/launcher3/CellLayout$d;->ua:F

    invoke-static {v2}, Ljava/lang/Math;->signum(F)F

    move-result v2

    mul-float v6, v6, v2

    float-to-double v5, v6

    .line 2158
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    iget v4, v7, Lcom/android/launcher3/CellLayout;->tk:F

    float-to-double v7, v4

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v7

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v2

    double-to-int v2, v5

    int-to-float v2, v2

    add-float/2addr v1, v2

    iput v1, v0, Lcom/android/launcher3/CellLayout$d;->ua:F

    :goto_0
    return-void
.end method

.method private cancel()V
    .locals 1

    .line 2236
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$d;->ul:Landroid/animation/Animator;

    if-eqz v0, :cond_0

    .line 2237
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$d;->ul:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    :cond_0
    return-void
.end method


# virtual methods
.method V(Z)V
    .locals 1

    if-eqz p1, :cond_1

    .line 2165
    iget-object p1, p0, Lcom/android/launcher3/CellLayout$d;->tY:Landroid/view/View;

    instance-of p1, p1, Lcom/android/launcher3/LauncherAppWidgetHostView;

    if-eqz p1, :cond_0

    .line 2166
    iget-object p1, p0, Lcom/android/launcher3/CellLayout$d;->tY:Landroid/view/View;

    check-cast p1, Lcom/android/launcher3/LauncherAppWidgetHostView;

    .line 2167
    invoke-virtual {p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getScaleToFit()F

    move-result v0

    iput v0, p0, Lcom/android/launcher3/CellLayout$d;->ue:F

    .line 2168
    invoke-virtual {p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getTranslationForCentering()Landroid/graphics/PointF;

    move-result-object v0

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iput v0, p0, Lcom/android/launcher3/CellLayout$d;->ub:F

    .line 2169
    invoke-virtual {p1}, Lcom/android/launcher3/LauncherAppWidgetHostView;->getTranslationForCentering()Landroid/graphics/PointF;

    move-result-object p1

    iget p1, p1, Landroid/graphics/PointF;->y:F

    iput p1, p0, Lcom/android/launcher3/CellLayout$d;->uc:F

    goto :goto_0

    :cond_0
    const/high16 p1, 0x3f800000    # 1.0f

    .line 2171
    iput p1, p0, Lcom/android/launcher3/CellLayout$d;->ue:F

    const/4 p1, 0x0

    .line 2172
    iput p1, p0, Lcom/android/launcher3/CellLayout$d;->ub:F

    .line 2173
    iput p1, p0, Lcom/android/launcher3/CellLayout$d;->uc:F

    goto :goto_0

    .line 2176
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/CellLayout$d;->tY:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result p1

    iput p1, p0, Lcom/android/launcher3/CellLayout$d;->ue:F

    .line 2177
    iget-object p1, p0, Lcom/android/launcher3/CellLayout$d;->tY:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getTranslationX()F

    move-result p1

    iput p1, p0, Lcom/android/launcher3/CellLayout$d;->ub:F

    .line 2178
    iget-object p1, p0, Lcom/android/launcher3/CellLayout$d;->tY:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result p1

    iput p1, p0, Lcom/android/launcher3/CellLayout$d;->uc:F

    :goto_0
    return-void
.end method

.method hK()V
    .locals 6

    .line 2183
    iget v0, p0, Lcom/android/launcher3/CellLayout$d;->tZ:F

    iget v1, p0, Lcom/android/launcher3/CellLayout$d;->ub:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/CellLayout$d;->ua:F

    iget v1, p0, Lcom/android/launcher3/CellLayout$d;->uc:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 2185
    :goto_0
    iget-object v1, p0, Lcom/android/launcher3/CellLayout$d;->tz:Lcom/android/launcher3/CellLayout;

    iget-object v1, v1, Lcom/android/launcher3/CellLayout;->sP:Landroid/util/ArrayMap;

    iget-object v2, p0, Lcom/android/launcher3/CellLayout$d;->tY:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2186
    iget-object v1, p0, Lcom/android/launcher3/CellLayout$d;->tz:Lcom/android/launcher3/CellLayout;

    iget-object v1, v1, Lcom/android/launcher3/CellLayout;->sP:Landroid/util/ArrayMap;

    iget-object v2, p0, Lcom/android/launcher3/CellLayout$d;->tY:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/CellLayout$d;

    .line 2187
    invoke-direct {v1}, Lcom/android/launcher3/CellLayout$d;->cancel()V

    .line 2188
    iget-object v1, p0, Lcom/android/launcher3/CellLayout$d;->tz:Lcom/android/launcher3/CellLayout;

    iget-object v1, v1, Lcom/android/launcher3/CellLayout;->sP:Landroid/util/ArrayMap;

    iget-object v2, p0, Lcom/android/launcher3/CellLayout$d;->tY:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v0, :cond_1

    .line 2190
    invoke-virtual {p0}, Lcom/android/launcher3/CellLayout$d;->hL()V

    return-void

    :cond_1
    if-eqz v0, :cond_2

    return-void

    :cond_2
    const/4 v0, 0x2

    .line 2197
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Lcom/android/launcher3/ac;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    .line 2198
    iput-object v1, p0, Lcom/android/launcher3/CellLayout$d;->ul:Landroid/animation/Animator;

    .line 2203
    iget-object v2, p0, Lcom/android/launcher3/CellLayout$d;->tz:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v2}, Lcom/android/launcher3/CellLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/android/launcher3/bf;->ag(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 2204
    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->setRepeatMode(I)V

    const/4 v0, -0x1

    .line 2205
    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 2208
    :cond_3
    iget v0, p0, Lcom/android/launcher3/CellLayout$d;->mode:I

    if-nez v0, :cond_4

    const-wide/16 v2, 0x15e

    goto :goto_1

    :cond_4
    const-wide/16 v2, 0x12c

    :goto_1
    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 2209
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v4, 0x404e000000000000L    # 60.0

    mul-double v2, v2, v4

    double-to-int v0, v2

    int-to-long v2, v0

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    .line 2210
    new-instance v0, Lcom/android/launcher3/CellLayout$d$1;

    invoke-direct {v0, p0}, Lcom/android/launcher3/CellLayout$d$1;-><init>(Lcom/android/launcher3/CellLayout$d;)V

    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 2224
    new-instance v0, Lcom/android/launcher3/CellLayout$d$2;

    invoke-direct {v0, p0}, Lcom/android/launcher3/CellLayout$d$2;-><init>(Lcom/android/launcher3/CellLayout$d;)V

    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 2231
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$d;->tz:Lcom/android/launcher3/CellLayout;

    iget-object v0, v0, Lcom/android/launcher3/CellLayout;->sP:Landroid/util/ArrayMap;

    iget-object v2, p0, Lcom/android/launcher3/CellLayout$d;->tY:Landroid/view/View;

    invoke-virtual {v0, v2, p0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2232
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method hL()V
    .locals 3

    .line 2242
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$d;->ul:Landroid/animation/Animator;

    if-eqz v0, :cond_0

    .line 2243
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$d;->ul:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    :cond_0
    const/4 v0, 0x1

    .line 2246
    invoke-virtual {p0, v0}, Lcom/android/launcher3/CellLayout$d;->V(Z)V

    .line 2247
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$d;->tY:Landroid/view/View;

    new-instance v1, Ldef/gn;

    invoke-direct {v1}, Ldef/gn;-><init>()V

    iget v2, p0, Lcom/android/launcher3/CellLayout$d;->ue:F

    .line 2249
    invoke-virtual {v1, v2}, Ldef/gn;->P(F)Ldef/gn;

    move-result-object v1

    iget v2, p0, Lcom/android/launcher3/CellLayout$d;->ub:F

    .line 2250
    invoke-virtual {v1, v2}, Ldef/gn;->L(F)Ldef/gn;

    move-result-object v1

    iget v2, p0, Lcom/android/launcher3/CellLayout$d;->uc:F

    .line 2251
    invoke-virtual {v1, v2}, Ldef/gn;->M(F)Ldef/gn;

    move-result-object v1

    .line 2252
    invoke-virtual {v1}, Ldef/gn;->oC()[Landroid/animation/PropertyValuesHolder;

    move-result-object v1

    .line 2247
    invoke-static {v0, v1}, Lcom/android/launcher3/ac;->a(Landroid/view/View;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v1, 0x96

    .line 2253
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/CellLayout$d;->ul:Landroid/animation/Animator;

    .line 2254
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$d;->ul:Landroid/animation/Animator;

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 2255
    iget-object v0, p0, Lcom/android/launcher3/CellLayout$d;->ul:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->start()V

    return-void
.end method
