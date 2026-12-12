.class public Lcom/mimikko/mimikkoui/float_ball/c;
.super Ljava/lang/Object;
.source "FloatAnimationManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "FloatAnimationManager"


# instance fields
.field private Zi:Z

.field private alW:Landroid/animation/TimeInterpolator;

.field private cfA:I

.field private cfB:I

.field private cfC:I

.field private cfD:I

.field private cfE:Z

.field private cfF:Z

.field private cfG:Landroid/animation/TimeInterpolator;

.field private cfH:Landroid/animation/TimeInterpolator;

.field private cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

.field private cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

.field private cfz:Landroid/graphics/Point;

.field private mDuration:I


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;Z)V
    .locals 1
    .param p1    # Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfz:Landroid/graphics/Point;

    .line 58
    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    .line 59
    iput-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    .line 60
    iput-boolean p3, p0, Lcom/mimikko/mimikkoui/float_ball/c;->Zi:Z

    const/16 p1, 0x15e

    .line 61
    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->mDuration:I

    .line 62
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->Zi:Z

    if-eqz p1, :cond_0

    const/16 p1, 0x12c

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->mDuration:I

    :goto_0
    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfD:I

    .line 63
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->Zi:Z

    if-eqz p1, :cond_1

    const/16 p1, 0xc8

    goto :goto_1

    :cond_1
    const/16 p1, 0x96

    :goto_1
    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfB:I

    .line 64
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->Zi:Z

    if-eqz p1, :cond_2

    const/16 p1, 0x118

    goto :goto_2

    :cond_2
    const/4 p1, 0x0

    :goto_2
    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfC:I

    const p1, 0x3f147ae1    # 0.58f

    const/high16 p2, 0x3f800000    # 1.0f

    const/4 p3, 0x0

    .line 65
    invoke-static {p3, p3, p1, p2}, Landroid/support/v4/view/animation/PathInterpolatorCompat;->create(FFFF)Landroid/view/animation/Interpolator;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfG:Landroid/animation/TimeInterpolator;

    .line 66
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfG:Landroid/animation/TimeInterpolator;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfH:Landroid/animation/TimeInterpolator;

    .line 67
    new-instance p1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->alW:Landroid/animation/TimeInterpolator;

    return-void
.end method

.method private a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;
    .locals 4
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/Property;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Landroid/util/Property<",
            "Landroid/view/View;",
            "Ljava/lang/Float;",
            ">;FF)",
            "Landroid/animation/Animator;"
        }
    .end annotation

    .line 221
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/float_ball/c;->Zi:Z

    if-eqz v0, :cond_0

    move v0, p3

    goto :goto_0

    :cond_0
    move v0, p4

    :goto_0
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Landroid/util/Property;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 222
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/float_ball/c;->Zi:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v0, :cond_1

    new-array v0, v3, [F

    aput p3, v0, v2

    aput p4, v0, v1

    .line 223
    invoke-static {p1, p2, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    goto :goto_1

    :cond_1
    new-array v0, v3, [F

    aput p4, v0, v2

    aput p3, v0, v1

    .line 224
    invoke-static {p1, p2, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    :goto_1
    return-object p1
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/float_ball/c;)Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    return-object p0
.end method

.method private synthetic a(IIILandroid/animation/ValueAnimator;)V
    .locals 1

    .line 120
    invoke-virtual {p4}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Float;

    invoke-virtual {p4}, Ljava/lang/Float;->floatValue()F

    move-result p4

    int-to-float v0, p1

    sub-int/2addr p2, p1

    int-to-float p1, p2

    mul-float p1, p1, p4

    add-float/2addr v0, p1

    float-to-int p1, v0

    .line 122
    iget-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p4

    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setBallAlpha(F)V

    .line 123
    iget-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-virtual {p2, p3, p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bn(II)V

    return-void
.end method

.method private a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V
    .locals 6

    .line 229
    invoke-virtual {p2}, Landroid/animation/Animator;->getStartDelay()J

    move-result-wide v3

    iget v5, p0, Lcom/mimikko/mimikkoui/float_ball/c;->mDuration:I

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;JI)V

    return-void
.end method

.method private a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;JI)V
    .locals 0

    .line 233
    invoke-virtual {p2, p3, p4}, Landroid/animation/Animator;->setStartDelay(J)V

    int-to-long p3, p5

    .line 234
    invoke-virtual {p2, p3, p4}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 235
    invoke-virtual {p1, p2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/float_ball/c;)Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    return-object p0
.end method

.method private b(Landroid/animation/AnimatorSet;)V
    .locals 6
    .param p1    # Landroid/animation/AnimatorSet;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 110
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getShadowView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 111
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setVisibility(I)V

    .line 112
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {v0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    .line 113
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfz:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    .line 114
    iget-object v2, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfz:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    .line 115
    iget-object v3, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfz:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    iget v4, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfA:I

    invoke-static {v4}, Lcom/mimikko/mimikkoui/float_ball/ball/a;->kX(I)Z

    move-result v4

    if-eqz v4, :cond_0

    neg-int v0, v0

    :cond_0
    add-int/2addr v3, v0

    .line 116
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/float_ball/c;->Zi:Z

    const/4 v4, 0x2

    if-eqz v0, :cond_1

    new-array v0, v4, [F

    fill-array-data v0, :array_0

    :goto_0
    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    goto :goto_1

    :cond_1
    new-array v0, v4, [F

    fill-array-data v0, :array_1

    goto :goto_0

    .line 117
    :goto_1
    iget v4, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfD:I

    int-to-long v4, v4

    invoke-virtual {v0, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 118
    iget-object v4, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfH:Landroid/animation/TimeInterpolator;

    invoke-virtual {v0, v4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 119
    new-instance v4, Lcom/mimikko/mimikkoui/float_ball/-$$Lambda$c$sSStszcfosgTLgklE1ebAFK4MxM;

    invoke-direct {v4, p0, v2, v3, v1}, Lcom/mimikko/mimikkoui/float_ball/-$$Lambda$c$sSStszcfosgTLgklE1ebAFK4MxM;-><init>(Lcom/mimikko/mimikkoui/float_ball/c;III)V

    invoke-virtual {v0, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 125
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    .line 126
    new-instance v0, Lcom/mimikko/mimikkoui/float_ball/c$2;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/float_ball/c$2;-><init>(Lcom/mimikko/mimikkoui/float_ball/c;)V

    invoke-virtual {p1, v0}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private c(Landroid/animation/AnimatorSet;)V
    .locals 12
    .param p1    # Landroid/animation/AnimatorSet;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 144
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->getBackgroundView()Landroid/view/View;

    move-result-object v0

    .line 145
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->getContent()Landroid/view/ViewGroup;

    move-result-object v6

    .line 146
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->getContentSize()I

    move-result v1

    .line 147
    iget-object v2, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getBallSize()I

    move-result v2

    const/4 v7, 0x0

    .line 148
    invoke-virtual {v0, v7}, Landroid/view/View;->setAlpha(F)V

    .line 149
    iget-object v3, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-virtual {v3, v8}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->setAlpha(F)V

    int-to-float v1, v1

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v4, v1, v3

    .line 155
    invoke-virtual {v6, v4}, Landroid/view/ViewGroup;->setPivotX(F)V

    .line 156
    invoke-virtual {v6, v4}, Landroid/view/ViewGroup;->setPivotY(F)V

    int-to-float v4, v2

    div-float/2addr v4, v1

    .line 160
    iget-object v5, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfy:Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;

    invoke-virtual {v5}, Lcom/mimikko/mimikkoui/float_ball/menu/FloatMenuView;->getContentLocation()Landroid/graphics/Point;

    move-result-object v5

    .line 161
    iget v9, v5, Landroid/graphics/Point;->x:I

    mul-float v10, v1, v4

    sub-float/2addr v1, v10

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v1, v10

    float-to-int v1, v1

    add-int/2addr v9, v1

    .line 162
    iget v5, v5, Landroid/graphics/Point;->y:I

    add-int/2addr v5, v1

    .line 164
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfz:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, v9

    iget-boolean v9, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfE:Z

    const/4 v10, 0x0

    if-eqz v9, :cond_0

    const/4 v9, 0x0

    goto :goto_0

    :cond_0
    iget-object v9, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfx:Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;

    invoke-virtual {v9}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getWidth()I

    move-result v9

    sub-int/2addr v9, v2

    :goto_0
    add-int/2addr v1, v9

    .line 165
    iget-object v9, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfz:Landroid/graphics/Point;

    iget v9, v9, Landroid/graphics/Point;->y:I

    sub-int/2addr v9, v5

    .line 166
    invoke-static {v2}, Lcom/mimikko/mimikkoui/float_ball/g;->kP(I)Landroid/graphics/Point;

    move-result-object v2

    .line 168
    iget-boolean v5, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfE:Z

    if-eqz v5, :cond_1

    iget v5, v2, Landroid/graphics/Point;->x:I

    goto :goto_1

    :cond_1
    iget v5, v2, Landroid/graphics/Point;->x:I

    neg-int v5, v5

    :goto_1
    add-int/2addr v1, v5

    .line 169
    iget v2, v2, Landroid/graphics/Point;->y:I

    add-int/2addr v9, v2

    .line 172
    iget v2, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfA:I

    const/16 v5, 0xa

    if-ne v2, v5, :cond_2

    const/16 v2, -0x4d

    goto :goto_2

    .line 174
    :cond_2
    iget v2, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfA:I

    const/16 v5, 0x42

    if-ne v2, v5, :cond_3

    const/16 v2, 0x67

    goto :goto_2

    .line 176
    :cond_3
    iget v2, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfA:I

    const/16 v5, 0xc

    if-ne v2, v5, :cond_4

    const/16 v2, 0x4d

    goto :goto_2

    :cond_4
    const/16 v2, -0x67

    :goto_2
    int-to-float v2, v2

    .line 181
    invoke-virtual {v6, v2}, Landroid/view/ViewGroup;->setRotation(F)V

    .line 184
    sget-object v5, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    invoke-direct {p0, v6, v5, v4, v8}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;

    move-result-object v5

    invoke-direct {p0, p1, v5}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    .line 185
    sget-object v5, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    invoke-direct {p0, v6, v5, v4, v8}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;

    move-result-object v5

    invoke-direct {p0, p1, v5}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    .line 187
    sget-object v5, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    int-to-float v1, v1

    invoke-direct {p0, v6, v5, v1, v7}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;

    move-result-object v5

    invoke-direct {p0, p1, v5}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    .line 188
    sget-object v5, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    int-to-float v9, v9

    invoke-direct {p0, v6, v5, v9, v7}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;

    move-result-object v5

    invoke-direct {p0, p1, v5}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    .line 189
    sget-object v5, Landroid/view/View;->ROTATION:Landroid/util/Property;

    int-to-float v11, v10

    invoke-direct {p0, v6, v5, v2, v11}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;

    move-result-object v5

    invoke-direct {p0, p1, v5}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    .line 191
    sget-object v5, Landroid/view/View;->ALPHA:Landroid/util/Property;

    invoke-direct {p0, v6, v5, v3, v8}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;

    move-result-object v3

    invoke-direct {p0, p1, v3}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    .line 193
    iget-boolean v3, p0, Lcom/mimikko/mimikkoui/float_ball/c;->Zi:Z

    if-nez v3, :cond_5

    .line 194
    sget-object v3, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    invoke-direct {p0, v0, v3, v4, v8}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;

    move-result-object v3

    invoke-direct {p0, p1, v3}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    .line 195
    sget-object v3, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    invoke-direct {p0, v0, v3, v4, v8}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;

    move-result-object v3

    invoke-direct {p0, p1, v3}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    .line 197
    sget-object v3, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    invoke-direct {p0, v0, v3, v1, v7}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    .line 198
    sget-object v1, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    invoke-direct {p0, v0, v1, v9, v7}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    .line 199
    sget-object v1, Landroid/view/View;->ROTATION:Landroid/util/Property;

    invoke-direct {p0, v0, v1, v2, v11}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;)V

    .line 202
    :cond_5
    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->getChildAnimations()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/animation/Animator;

    .line 203
    iget-object v3, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfG:Landroid/animation/TimeInterpolator;

    invoke-virtual {v2, v3}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    goto :goto_3

    .line 206
    :cond_6
    sget-object v1, Landroid/view/View;->ALPHA:Landroid/util/Property;

    invoke-direct {p0, v0, v1, v7, v8}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;

    move-result-object v2

    .line 207
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/c;->alW:Landroid/animation/TimeInterpolator;

    invoke-virtual {v2, v0}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 208
    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfC:I

    int-to-long v3, v0

    iget v5, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfB:I

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;JI)V

    .line 209
    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v9

    :goto_4
    if-ge v10, v9, :cond_7

    .line 211
    invoke-virtual {v6, v10}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 212
    sget-object v1, Landroid/view/View;->ALPHA:Landroid/util/Property;

    invoke-direct {p0, v0, v1, v7, v8}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/view/View;Landroid/util/Property;FF)Landroid/animation/Animator;

    move-result-object v2

    .line 213
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/c;->alW:Landroid/animation/TimeInterpolator;

    invoke-virtual {v2, v0}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 214
    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfC:I

    int-to-long v3, v0

    iget v5, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfB:I

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/mimikko/mimikkoui/float_ball/c;->a(Landroid/animation/AnimatorSet;Landroid/animation/Animator;JI)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    .line 216
    :cond_7
    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/float_ball/c;)Z
    .locals 0

    .line 32
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/float_ball/c;->Zi:Z

    return p0
.end method

.method public static synthetic lambda$sSStszcfosgTLgklE1ebAFK4MxM(Lcom/mimikko/mimikkoui/float_ball/c;IIILandroid/animation/ValueAnimator;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/mimikkoui/float_ball/c;->a(IIILandroid/animation/ValueAnimator;)V

    return-void
.end method


# virtual methods
.method public getAnimator()Landroid/animation/Animator;
    .locals 3

    .line 79
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    .line 80
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/float_ball/c;->c(Landroid/animation/AnimatorSet;)V

    .line 81
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/float_ball/c;->b(Landroid/animation/AnimatorSet;)V

    .line 82
    new-instance v1, Lcom/mimikko/mimikkoui/float_ball/c$1;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/float_ball/c$1;-><init>(Lcom/mimikko/mimikkoui/float_ball/c;)V

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    const-string v1, "FloatAnimationManager"

    const-string v2, "getAnimator..."

    .line 105
    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public q(III)V
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfz:Landroid/graphics/Point;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Point;->set(II)V

    .line 72
    iput p3, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfA:I

    .line 73
    iget p1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfA:I

    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/ball/a;->kW(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfE:Z

    .line 74
    iget p1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfA:I

    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/ball/a;->kX(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/float_ball/c;->cfF:Z

    return-void
.end method
