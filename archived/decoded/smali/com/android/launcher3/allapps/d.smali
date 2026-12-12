.class public Lcom/android/launcher3/allapps/d;
.super Ljava/lang/Object;
.source "AllAppsTransitionController.java"

# interfaces
.implements Lcom/android/launcher3/allapps/g$a;
.implements Lcom/android/launcher3/touch/SwipeDetector$b;
.implements Lcom/android/launcher3/util/ae;


# static fields
.field private static final DBG:Z = false

.field private static final PM:F = 10.0f

.field private static final PN:F = 0.0875f

.field private static final Px:F = 0.125f

.field private static final Py:I = 0x10

.field private static final TAG:Ljava/lang/String; = "AllAppsTrans"


# instance fields
.field private Fg:Landroid/animation/AnimatorSet;

.field private Of:Ldef/gr;

.field private PA:I

.field private PB:I

.field private PC:Lcom/android/launcher3/allapps/b;

.field private PD:F

.field private final PE:Lcom/android/launcher3/touch/SwipeDetector;

.field private final PG:Landroid/animation/ArgbEvaluator;

.field private final PH:Z

.field private PJ:F

.field private PK:F

.field private PL:F

.field private PO:J

.field private PP:Z

.field private PQ:Z

.field private PR:Z

.field private PS:Landroid/animation/Animator;

.field private PT:Lcom/android/launcher3/graphics/GradientView;

.field private PU:Landroid/support/animation/SpringAnimation;

.field private final Ps:Landroid/view/animation/Interpolator;

.field private final Pt:Landroid/view/animation/Interpolator;

.field private final Pu:Landroid/view/animation/Interpolator;

.field private final Pv:Landroid/view/animation/Interpolator;

.field private final Pw:Lcom/android/launcher3/touch/SwipeDetector$c;

.field private Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

.field private mProgress:F

.field private final pD:Lcom/android/launcher3/Launcher;

.field private zQ:Lcom/android/launcher3/Workspace;

.field private zX:Lcom/android/launcher3/Hotseat;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/Launcher;)V
    .locals 2

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v0, v1}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    iput-object v0, p0, Lcom/android/launcher3/allapps/d;->Ps:Landroid/view/animation/Interpolator;

    .line 53
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-direct {v0, v1}, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V

    iput-object v0, p0, Lcom/android/launcher3/allapps/d;->Pt:Landroid/view/animation/Interpolator;

    .line 54
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x40400000    # 3.0f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    iput-object v0, p0, Lcom/android/launcher3/allapps/d;->Pu:Landroid/view/animation/Interpolator;

    .line 55
    new-instance v0, Landroid/support/v4/view/animation/FastOutSlowInInterpolator;

    invoke-direct {v0}, Landroid/support/v4/view/animation/FastOutSlowInInterpolator;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/allapps/d;->Pv:Landroid/view/animation/Interpolator;

    .line 56
    new-instance v0, Lcom/android/launcher3/touch/SwipeDetector$c;

    invoke-direct {v0}, Lcom/android/launcher3/touch/SwipeDetector$c;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/allapps/d;->Pw:Lcom/android/launcher3/touch/SwipeDetector$c;

    const/4 v0, 0x0

    .line 101
    iput-boolean v0, p0, Lcom/android/launcher3/allapps/d;->PR:Z

    .line 109
    iput-object p1, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    .line 110
    new-instance v0, Lcom/android/launcher3/touch/SwipeDetector;

    sget-object v1, Lcom/android/launcher3/touch/SwipeDetector;->ako:Lcom/android/launcher3/touch/SwipeDetector$a;

    invoke-direct {v0, p1, p0, v1}, Lcom/android/launcher3/touch/SwipeDetector;-><init>(Landroid/content/Context;Lcom/android/launcher3/touch/SwipeDetector$b;Lcom/android/launcher3/touch/SwipeDetector$a;)V

    iput-object v0, p0, Lcom/android/launcher3/allapps/d;->PE:Lcom/android/launcher3/touch/SwipeDetector;

    const/high16 p1, 0x41200000    # 10.0f

    .line 111
    iput p1, p0, Lcom/android/launcher3/allapps/d;->PK:F

    const/high16 p1, 0x3f800000    # 1.0f

    .line 112
    iput p1, p0, Lcom/android/launcher3/allapps/d;->mProgress:F

    .line 114
    new-instance p1, Landroid/animation/ArgbEvaluator;

    invoke-direct {p1}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/allapps/d;->PG:Landroid/animation/ArgbEvaluator;

    .line 118
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {p1}, Lcom/android/launcher3/util/ac;->aU(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/allapps/d;->PA:I

    .line 121
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    sget v0, Lcom/android/launcher3/ba$d;->isMainColorDark:I

    invoke-static {p1, v0}, Lcom/android/launcher3/util/ac;->i(Landroid/content/Context;I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/launcher3/allapps/d;->PH:Z

    return-void
.end method

.method private J(F)V
    .locals 3

    .line 294
    iget v0, p0, Lcom/android/launcher3/allapps/d;->PK:F

    const/high16 v1, 0x40800000    # 4.0f

    div-float/2addr v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    .line 298
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->gX()Lcom/android/launcher3/util/aa;

    move-result-object p1

    iget-boolean v0, p0, Lcom/android/launcher3/allapps/d;->PH:Z

    xor-int/2addr v0, v2

    invoke-virtual {p1, v2, v0}, Lcom/android/launcher3/util/aa;->e(IZ)V

    goto :goto_1

    .line 301
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->gX()Lcom/android/launcher3/util/aa;

    move-result-object p1

    invoke-virtual {p1, v2, v1}, Lcom/android/launcher3/util/aa;->X(II)V

    :goto_1
    return-void
.end method

.method private K(F)V
    .locals 2

    .line 308
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->PT:Lcom/android/launcher3/graphics/GradientView;

    if-nez v0, :cond_0

    .line 309
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    sget v1, Lcom/android/launcher3/ba$j;->gradient_bg:I

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Launcher;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/graphics/GradientView;

    iput-object v0, p0, Lcom/android/launcher3/allapps/d;->PT:Lcom/android/launcher3/graphics/GradientView;

    .line 310
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->PT:Lcom/android/launcher3/graphics/GradientView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/graphics/GradientView;->setVisibility(I)V

    .line 312
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->PT:Lcom/android/launcher3/graphics/GradientView;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/graphics/GradientView;->setProgress(F)V

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/allapps/d;Landroid/animation/Animator;)Landroid/animation/Animator;
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/android/launcher3/allapps/d;->PS:Landroid/animation/Animator;

    return-object p1
.end method

.method static synthetic a(Lcom/android/launcher3/allapps/d;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/android/launcher3/allapps/d;->ob()V

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/allapps/d;Z)Z
    .locals 0

    .line 46
    iput-boolean p1, p0, Lcom/android/launcher3/allapps/d;->PR:Z

    return p1
.end method

.method static synthetic b(Lcom/android/launcher3/allapps/d;)Lcom/android/launcher3/touch/SwipeDetector;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/android/launcher3/allapps/d;->PE:Lcom/android/launcher3/touch/SwipeDetector;

    return-object p0
.end method

.method private bh()V
    .locals 1

    .line 528
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->Fg:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    .line 529
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->Fg:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    const/4 v0, 0x0

    .line 530
    iput-object v0, p0, Lcom/android/launcher3/allapps/d;->Fg:Landroid/animation/AnimatorSet;

    .line 532
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/d;->oa()V

    return-void
.end method

.method static synthetic c(Lcom/android/launcher3/allapps/d;)Landroid/animation/Animator;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/android/launcher3/allapps/d;->PS:Landroid/animation/Animator;

    return-object p0
.end method

.method private k(FF)V
    .locals 1

    .line 371
    iget v0, p0, Lcom/android/launcher3/allapps/d;->PK:F

    div-float/2addr p2, v0

    invoke-static {p1, p2}, Lcom/android/launcher3/touch/SwipeDetector;->p(FF)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/launcher3/allapps/d;->PO:J

    return-void
.end method

.method private nU()Z
    .locals 2

    .line 182
    iget v0, p0, Lcom/android/launcher3/allapps/d;->mProgress:F

    const v1, 0x3db33333    # 0.0875f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private nV()Z
    .locals 2

    .line 186
    iget v0, p0, Lcom/android/launcher3/allapps/d;->mProgress:F

    const v1, 0x3f69999a    # 0.9125f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private ob()V
    .locals 1

    const/4 v0, 0x0

    .line 544
    iput-object v0, p0, Lcom/android/launcher3/allapps/d;->Fg:Landroid/animation/AnimatorSet;

    return-void
.end method

.method private oc()Z
    .locals 1

    .line 560
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->Of:Ldef/gr;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public a(Lcom/android/launcher3/allapps/AllAppsContainerView;Lcom/android/launcher3/Hotseat;Lcom/android/launcher3/Workspace;)V
    .locals 0

    .line 548
    iput-object p1, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    .line 549
    iput-object p2, p0, Lcom/android/launcher3/allapps/d;->zX:Lcom/android/launcher3/Hotseat;

    .line 550
    iput-object p3, p0, Lcom/android/launcher3/allapps/d;->zQ:Lcom/android/launcher3/Workspace;

    .line 551
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->zX:Lcom/android/launcher3/Hotseat;

    invoke-virtual {p1}, Lcom/android/launcher3/Hotseat;->bringToFront()V

    .line 552
    new-instance p1, Lcom/android/launcher3/allapps/b;

    iget-object p2, p0, Lcom/android/launcher3/allapps/d;->zQ:Lcom/android/launcher3/Workspace;

    .line 553
    invoke-virtual {p2}, Lcom/android/launcher3/Workspace;->getPageIndicator()Lcom/android/launcher3/pageindicators/PageIndicator;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/launcher3/pageindicators/PageIndicator;->getCaretDrawable()Lcom/android/launcher3/pageindicators/a;

    move-result-object p2

    iget-object p3, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-direct {p1, p2, p3}, Lcom/android/launcher3/allapps/b;-><init>(Lcom/android/launcher3/pageindicators/a;Lcom/android/launcher3/Launcher;)V

    iput-object p1, p0, Lcom/android/launcher3/allapps/d;->PC:Lcom/android/launcher3/allapps/b;

    .line 554
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    invoke-virtual {p1}, Lcom/android/launcher3/allapps/AllAppsContainerView;->getSearchUiManager()Lcom/android/launcher3/allapps/g;

    move-result-object p1

    invoke-interface {p1, p0}, Lcom/android/launcher3/allapps/g;->a(Lcom/android/launcher3/allapps/g$a;)V

    .line 555
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    invoke-virtual {p1}, Lcom/android/launcher3/allapps/AllAppsContainerView;->getSpringAnimationHandler()Ldef/gr;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/allapps/d;->Of:Ldef/gr;

    .line 556
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    invoke-virtual {p1}, Lcom/android/launcher3/allapps/AllAppsContainerView;->getSearchUiManager()Lcom/android/launcher3/allapps/g;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/launcher3/allapps/g;->getSpringForFling()Landroid/support/animation/SpringAnimation;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/allapps/d;->PU:Landroid/support/animation/SpringAnimation;

    return-void
.end method

.method public a(Landroid/animation/AnimatorSet;J)Z
    .locals 6

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 380
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/allapps/d;->PE:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {v1}, Lcom/android/launcher3/touch/SwipeDetector;->sx()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    .line 381
    invoke-virtual {p0, v0}, Lcom/android/launcher3/allapps/d;->aF(Z)V

    .line 382
    iput-wide p2, p0, Lcom/android/launcher3/allapps/d;->PO:J

    .line 383
    iget-object p2, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    invoke-virtual {p2}, Lcom/android/launcher3/allapps/AllAppsContainerView;->getTranslationY()F

    move-result p2

    iput p2, p0, Lcom/android/launcher3/allapps/d;->PJ:F

    .line 384
    iget-object p2, p0, Lcom/android/launcher3/allapps/d;->Pv:Landroid/view/animation/Interpolator;

    const/4 p3, 0x1

    goto :goto_0

    .line 386
    :cond_1
    iget-object p2, p0, Lcom/android/launcher3/allapps/d;->Pw:Lcom/android/launcher3/touch/SwipeDetector$c;

    iget p3, p0, Lcom/android/launcher3/allapps/d;->PL:F

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/android/launcher3/touch/SwipeDetector$c;->Y(F)V

    .line 387
    iget-object p2, p0, Lcom/android/launcher3/allapps/d;->Pw:Lcom/android/launcher3/touch/SwipeDetector$c;

    .line 388
    iget p3, p0, Lcom/android/launcher3/allapps/d;->mProgress:F

    iget v1, p0, Lcom/android/launcher3/allapps/d;->PL:F

    const/high16 v4, 0x41800000    # 16.0f

    mul-float v1, v1, v4

    iget v4, p0, Lcom/android/launcher3/allapps/d;->PK:F

    div-float/2addr v1, v4

    add-float/2addr p3, v1

    cmpl-float v1, p3, v3

    if-ltz v1, :cond_2

    .line 390
    iput p3, p0, Lcom/android/launcher3/allapps/d;->mProgress:F

    :cond_2
    const/4 p3, 0x0

    :goto_0
    const-string v1, "progress"

    const/4 v4, 0x2

    .line 395
    new-array v4, v4, [F

    iget v5, p0, Lcom/android/launcher3/allapps/d;->mProgress:F

    aput v5, v4, v2

    aput v3, v4, v0

    invoke-static {p0, v1, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 397
    iget-wide v1, p0, Lcom/android/launcher3/allapps/d;->PO:J

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 398
    invoke-virtual {v0, p2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 399
    invoke-virtual {p1, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 401
    new-instance p2, Lcom/android/launcher3/allapps/d$1;

    invoke-direct {p2, p0}, Lcom/android/launcher3/allapps/d$1;-><init>(Lcom/android/launcher3/allapps/d;)V

    invoke-virtual {p1, p2}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 420
    iput-object p1, p0, Lcom/android/launcher3/allapps/d;->Fg:Landroid/animation/AnimatorSet;

    return p3
.end method

.method public aD(Z)V
    .locals 1

    .line 191
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->PC:Lcom/android/launcher3/allapps/b;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/b;->nM()V

    .line 192
    invoke-direct {p0}, Lcom/android/launcher3/allapps/d;->bh()V

    .line 193
    invoke-static {}, Lcom/android/launcher3/ac;->kt()Landroid/animation/AnimatorSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/allapps/d;->Fg:Landroid/animation/AnimatorSet;

    .line 194
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/AllAppsContainerView;->getTranslationY()F

    move-result v0

    iput v0, p0, Lcom/android/launcher3/allapps/d;->PJ:F

    .line 195
    invoke-virtual {p0, p1}, Lcom/android/launcher3/allapps/d;->aF(Z)V

    .line 196
    invoke-direct {p0}, Lcom/android/launcher3/allapps/d;->oc()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 197
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->Of:Ldef/gr;

    invoke-virtual {p1}, Ldef/gr;->skipToEnd()V

    :cond_0
    return-void
.end method

.method public aF(Z)V
    .locals 2

    if-eqz p1, :cond_0

    .line 272
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/dragndrop/DragLayer;->getInsets()Landroid/graphics/Rect;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Rect;->top:I

    int-to-float p1, p1

    iput p1, p0, Lcom/android/launcher3/allapps/d;->PD:F

    .line 273
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->zX:Lcom/android/launcher3/Hotseat;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/android/launcher3/Hotseat;->setVisibility(I)V

    .line 274
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->zX:Lcom/android/launcher3/Hotseat;

    invoke-virtual {p1}, Lcom/android/launcher3/Hotseat;->getBackgroundDrawableColor()I

    move-result p1

    iput p1, p0, Lcom/android/launcher3/allapps/d;->PB:I

    .line 275
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->zX:Lcom/android/launcher3/Hotseat;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/android/launcher3/Hotseat;->setBackgroundTransparent(Z)V

    .line 276
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jL()Z

    move-result p1

    if-nez p1, :cond_0

    .line 277
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jS()V

    .line 278
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/allapps/AllAppsContainerView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public aM(I)V
    .locals 0

    int-to-float p1, p1

    .line 565
    iput p1, p0, Lcom/android/launcher3/allapps/d;->PK:F

    .line 566
    iget p1, p0, Lcom/android/launcher3/allapps/d;->mProgress:F

    invoke-virtual {p0, p1}, Lcom/android/launcher3/allapps/d;->setProgress(F)V

    return-void
.end method

.method public b(FZ)V
    .locals 5

    .line 217
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    if-nez v0, :cond_0

    return-void

    .line 221
    :cond_0
    iget-boolean v0, p0, Lcom/android/launcher3/allapps/d;->PQ:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    :goto_0
    const/4 v2, 0x0

    if-eqz p2, :cond_4

    const/4 p2, 0x0

    cmpg-float v3, p1, p2

    if-gez v3, :cond_3

    .line 226
    iget-object v3, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    invoke-virtual {v3}, Lcom/android/launcher3/allapps/AllAppsContainerView;->getTranslationY()F

    move-result v3

    invoke-direct {p0, p1, v3}, Lcom/android/launcher3/allapps/d;->k(FF)V

    .line 228
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jL()Z

    move-result p1

    if-nez p1, :cond_2

    .line 229
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object p1

    const/4 v3, 0x4

    invoke-virtual {p1, v3, v1, v0}, Ldef/he;->g(III)V

    .line 234
    :cond_2
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1, v1, v2}, Lcom/android/launcher3/Launcher;->f(ZZ)V

    .line 235
    invoke-direct {p0}, Lcom/android/launcher3/allapps/d;->oc()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 236
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->Of:Ldef/gr;

    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->PU:Landroid/support/animation/SpringAnimation;

    invoke-virtual {p1, v0, v1}, Ldef/gr;->a(Landroid/support/animation/SpringAnimation;Z)V

    .line 238
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->Of:Ldef/gr;

    invoke-virtual {p1, p2, v1}, Ldef/gr;->h(FI)V

    goto :goto_1

    .line 241
    :cond_3
    iget p2, p0, Lcom/android/launcher3/allapps/d;->PK:F

    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/AllAppsContainerView;->getTranslationY()F

    move-result v0

    sub-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/allapps/d;->k(FF)V

    .line 242
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1, v1}, Lcom/android/launcher3/Launcher;->ac(Z)Z

    goto :goto_1

    .line 246
    :cond_4
    iget-object p2, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    invoke-virtual {p2}, Lcom/android/launcher3/allapps/AllAppsContainerView;->getTranslationY()F

    move-result p2

    iget v3, p0, Lcom/android/launcher3/allapps/d;->PK:F

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    cmpl-float p2, p2, v3

    if-lez p2, :cond_5

    .line 247
    iget p2, p0, Lcom/android/launcher3/allapps/d;->PK:F

    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/AllAppsContainerView;->getTranslationY()F

    move-result v0

    sub-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/allapps/d;->k(FF)V

    .line 248
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1, v1}, Lcom/android/launcher3/Launcher;->ac(Z)Z

    goto :goto_1

    .line 250
    :cond_5
    iget-object p2, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    invoke-virtual {p2}, Lcom/android/launcher3/allapps/AllAppsContainerView;->getTranslationY()F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/allapps/d;->k(FF)V

    .line 251
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->jL()Z

    move-result p1

    if-nez p1, :cond_6

    .line 252
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->gV()Ldef/he;

    move-result-object p1

    const/4 p2, 0x3

    invoke-virtual {p1, p2, v1, v0}, Ldef/he;->g(III)V

    .line 257
    :cond_6
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {p1, v1, v2}, Lcom/android/launcher3/Launcher;->f(ZZ)V

    :cond_7
    :goto_1
    return-void
.end method

.method public b(Landroid/animation/AnimatorSet;J)Z
    .locals 6

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 463
    :cond_0
    iget-object v1, p0, Lcom/android/launcher3/allapps/d;->PE:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {v1}, Lcom/android/launcher3/touch/SwipeDetector;->sx()Z

    move-result v1

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v1, :cond_1

    .line 464
    invoke-virtual {p0, v0}, Lcom/android/launcher3/allapps/d;->aF(Z)V

    .line 465
    iput-wide p2, p0, Lcom/android/launcher3/allapps/d;->PO:J

    .line 466
    iget-object p2, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    invoke-virtual {p2}, Lcom/android/launcher3/allapps/AllAppsContainerView;->getTranslationY()F

    move-result p2

    iput p2, p0, Lcom/android/launcher3/allapps/d;->PJ:F

    .line 467
    iget-object p2, p0, Lcom/android/launcher3/allapps/d;->Pv:Landroid/view/animation/Interpolator;

    const/4 p3, 0x1

    goto :goto_0

    .line 469
    :cond_1
    iget-object p2, p0, Lcom/android/launcher3/allapps/d;->Pw:Lcom/android/launcher3/touch/SwipeDetector$c;

    iget p3, p0, Lcom/android/launcher3/allapps/d;->PL:F

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    invoke-virtual {p2, p3}, Lcom/android/launcher3/touch/SwipeDetector$c;->Y(F)V

    .line 470
    iget-object p2, p0, Lcom/android/launcher3/allapps/d;->Pw:Lcom/android/launcher3/touch/SwipeDetector$c;

    .line 471
    iget p3, p0, Lcom/android/launcher3/allapps/d;->mProgress:F

    iget v1, p0, Lcom/android/launcher3/allapps/d;->PL:F

    const/high16 v4, 0x41800000    # 16.0f

    mul-float v1, v1, v4

    iget v4, p0, Lcom/android/launcher3/allapps/d;->PK:F

    div-float/2addr v1, v4

    add-float/2addr p3, v1

    cmpg-float v1, p3, v3

    if-gtz v1, :cond_2

    .line 473
    iput p3, p0, Lcom/android/launcher3/allapps/d;->mProgress:F

    :cond_2
    const/4 p3, 0x0

    :goto_0
    const-string v1, "progress"

    const/4 v4, 0x2

    .line 478
    new-array v4, v4, [F

    iget v5, p0, Lcom/android/launcher3/allapps/d;->mProgress:F

    aput v5, v4, v2

    aput v3, v4, v0

    invoke-static {p0, v1, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 480
    iget-wide v1, p0, Lcom/android/launcher3/allapps/d;->PO:J

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 481
    invoke-virtual {v0, p2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 482
    invoke-virtual {p1, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 484
    new-instance p2, Lcom/android/launcher3/allapps/d$4;

    invoke-direct {p2, p0}, Lcom/android/launcher3/allapps/d$4;-><init>(Lcom/android/launcher3/allapps/d;)V

    invoke-virtual {p1, p2}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 503
    iput-object p1, p0, Lcom/android/launcher3/allapps/d;->Fg:Landroid/animation/AnimatorSet;

    return p3
.end method

.method public d(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 175
    invoke-direct {p0}, Lcom/android/launcher3/allapps/d;->oc()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 176
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->Of:Ldef/gr;

    invoke-virtual {v0, p1}, Ldef/gr;->addMovement(Landroid/view/MotionEvent;)V

    .line 178
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->PE:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/touch/SwipeDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public e(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 126
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_7

    .line 127
    iput-boolean v1, p0, Lcom/android/launcher3/allapps/d;->PP:Z

    .line 128
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jq()Lcom/android/launcher3/dragndrop/DragLayer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/launcher3/dragndrop/DragLayer;->q(Landroid/view/MotionEvent;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/launcher3/allapps/d;->PQ:Z

    .line 129
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jL()Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jt()Lcom/android/launcher3/Workspace;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/launcher3/Workspace;->nm()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 130
    iput-boolean v2, p0, Lcom/android/launcher3/allapps/d;->PP:Z

    goto :goto_3

    .line 131
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jL()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    .line 132
    invoke-virtual {v0, p1}, Lcom/android/launcher3/allapps/AllAppsContainerView;->o(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 133
    iput-boolean v2, p0, Lcom/android/launcher3/allapps/d;->PP:Z

    goto :goto_3

    .line 134
    :cond_1
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-static {v0}, Lcom/android/launcher3/AbstractFloatingView;->b(Lcom/android/launcher3/Launcher;)Lcom/android/launcher3/AbstractFloatingView;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 135
    iput-boolean v2, p0, Lcom/android/launcher3/allapps/d;->PP:Z

    goto :goto_3

    .line 142
    :cond_2
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->PE:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {v0}, Lcom/android/launcher3/touch/SwipeDetector;->sx()Z

    move-result v0

    const/4 v3, 0x2

    if-eqz v0, :cond_4

    .line 143
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0}, Lcom/android/launcher3/Launcher;->jL()Z

    move-result v0

    if-eqz v0, :cond_3

    :goto_0
    const/4 v0, 0x0

    const/4 v2, 0x2

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v0, 0x0

    goto :goto_2

    .line 149
    :cond_4
    invoke-direct {p0}, Lcom/android/launcher3/allapps/d;->nV()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_1

    .line 151
    :cond_5
    invoke-direct {p0}, Lcom/android/launcher3/allapps/d;->nU()Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_0

    :cond_6
    const/4 v0, 0x3

    const/4 v0, 0x1

    const/4 v2, 0x3

    .line 158
    :goto_2
    iget-object v3, p0, Lcom/android/launcher3/allapps/d;->PE:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {v3, v2, v0}, Lcom/android/launcher3/touch/SwipeDetector;->d(IZ)V

    .line 163
    :cond_7
    :goto_3
    iget-boolean v0, p0, Lcom/android/launcher3/allapps/d;->PP:Z

    if-eqz v0, :cond_8

    return v1

    .line 166
    :cond_8
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->PE:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/touch/SwipeDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 167
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->PE:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {p1}, Lcom/android/launcher3/touch/SwipeDetector;->sy()Z

    move-result p1

    if-eqz p1, :cond_a

    invoke-direct {p0}, Lcom/android/launcher3/allapps/d;->nV()Z

    move-result p1

    if-nez p1, :cond_9

    invoke-direct {p0}, Lcom/android/launcher3/allapps/d;->nU()Z

    move-result p1

    if-eqz p1, :cond_a

    :cond_9
    return v1

    .line 170
    :cond_a
    iget-object p1, p0, Lcom/android/launcher3/allapps/d;->PE:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {p1}, Lcom/android/launcher3/touch/SwipeDetector;->sw()Z

    move-result p1

    return p1
.end method

.method public getProgress()F
    .locals 1

    .line 367
    iget v0, p0, Lcom/android/launcher3/allapps/d;->mProgress:F

    return v0
.end method

.method public j(FF)Z
    .locals 1

    .line 203
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 207
    :cond_0
    iput p2, p0, Lcom/android/launcher3/allapps/d;->PL:F

    const/4 p2, 0x0

    .line 209
    iget v0, p0, Lcom/android/launcher3/allapps/d;->PJ:F

    add-float/2addr v0, p1

    invoke-static {p2, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget p2, p0, Lcom/android/launcher3/allapps/d;->PK:F

    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 210
    iget p2, p0, Lcom/android/launcher3/allapps/d;->PK:F

    div-float/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/android/launcher3/allapps/d;->setProgress(F)V

    const/4 p1, 0x1

    return p1
.end method

.method public nW()Z
    .locals 1

    .line 263
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->PE:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {v0}, Lcom/android/launcher3/touch/SwipeDetector;->sw()Z

    move-result v0

    return v0
.end method

.method public nX()V
    .locals 2

    .line 426
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/d;->oa()V

    .line 429
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    sget v1, Lcom/android/launcher3/ba$b;->discovery_bounce:I

    invoke-static {v0, v1}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/allapps/d;->PS:Landroid/animation/Animator;

    .line 431
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->PS:Landroid/animation/Animator;

    new-instance v1, Lcom/android/launcher3/allapps/d$2;

    invoke-direct {v1, p0}, Lcom/android/launcher3/allapps/d$2;-><init>(Lcom/android/launcher3/allapps/d;)V

    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 445
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->PS:Landroid/animation/Animator;

    invoke-virtual {v0, p0}, Landroid/animation/Animator;->setTarget(Ljava/lang/Object;)V

    .line 446
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    new-instance v1, Lcom/android/launcher3/allapps/d$3;

    invoke-direct {v1, p0}, Lcom/android/launcher3/allapps/d$3;-><init>(Lcom/android/launcher3/allapps/d;)V

    invoke-virtual {v0, v1}, Lcom/android/launcher3/allapps/AllAppsContainerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public nY()V
    .locals 2

    .line 508
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->zX:Lcom/android/launcher3/Hotseat;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Hotseat;->setVisibility(I)V

    .line 509
    invoke-direct {p0}, Lcom/android/launcher3/allapps/d;->oc()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 510
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->Of:Ldef/gr;

    iget-object v1, p0, Lcom/android/launcher3/allapps/d;->PU:Landroid/support/animation/SpringAnimation;

    invoke-virtual {v0, v1}, Ldef/gr;->b(Landroid/support/animation/SpringAnimation;)V

    .line 511
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->Of:Ldef/gr;

    invoke-virtual {v0}, Ldef/gr;->reset()V

    :cond_0
    const/4 v0, 0x0

    .line 513
    invoke-virtual {p0, v0}, Lcom/android/launcher3/allapps/d;->setProgress(F)V

    return-void
.end method

.method public nZ()V
    .locals 2

    .line 517
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/android/launcher3/allapps/AllAppsContainerView;->setVisibility(I)V

    .line 518
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->zX:Lcom/android/launcher3/Hotseat;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Hotseat;->setBackgroundTransparent(Z)V

    .line 519
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->zX:Lcom/android/launcher3/Hotseat;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Hotseat;->setVisibility(I)V

    .line 520
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/AllAppsContainerView;->reset()V

    .line 521
    invoke-direct {p0}, Lcom/android/launcher3/allapps/d;->oc()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 522
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->Of:Ldef/gr;

    invoke-virtual {v0}, Ldef/gr;->reset()V

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    .line 524
    invoke-virtual {p0, v0}, Lcom/android/launcher3/allapps/d;->setProgress(F)V

    return-void
.end method

.method public oa()V
    .locals 1

    .line 536
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->PS:Landroid/animation/Animator;

    if-nez v0, :cond_0

    return-void

    .line 539
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->PS:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    const/4 v0, 0x0

    .line 540
    iput-object v0, p0, Lcom/android/launcher3/allapps/d;->PS:Landroid/animation/Animator;

    return-void
.end method

.method public setProgress(F)V
    .locals 9

    .line 319
    iget v0, p0, Lcom/android/launcher3/allapps/d;->mProgress:F

    iget v1, p0, Lcom/android/launcher3/allapps/d;->PK:F

    mul-float v0, v0, v1

    .line 320
    iput p1, p0, Lcom/android/launcher3/allapps/d;->mProgress:F

    .line 321
    iget v1, p0, Lcom/android/launcher3/allapps/d;->PK:F

    mul-float v1, v1, p1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    .line 323
    invoke-static {p1, v3, v2}, Lcom/android/launcher3/bf;->b(FFF)F

    move-result v3

    sub-float/2addr v2, v3

    .line 325
    iget-object v4, p0, Lcom/android/launcher3/allapps/d;->Ps:Landroid/view/animation/Interpolator;

    invoke-interface {v4, v3}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v4

    .line 326
    iget-object v5, p0, Lcom/android/launcher3/allapps/d;->Pt:Landroid/view/animation/Interpolator;

    invoke-interface {v5, v3}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v3

    .line 328
    iget-object v5, p0, Lcom/android/launcher3/allapps/d;->PG:Landroid/animation/ArgbEvaluator;

    iget-object v6, p0, Lcom/android/launcher3/allapps/d;->Pu:Landroid/view/animation/Interpolator;

    invoke-interface {v6, v2}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v6

    iget v7, p0, Lcom/android/launcher3/allapps/d;->PB:I

    .line 329
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v8, p0, Lcom/android/launcher3/allapps/d;->PA:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 328
    invoke-virtual {v5, v6, v7, v8}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 330
    iget-object v5, p0, Lcom/android/launcher3/allapps/d;->PG:Landroid/animation/ArgbEvaluator;

    iget v6, p0, Lcom/android/launcher3/allapps/d;->PB:I

    .line 331
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget v7, p0, Lcom/android/launcher3/allapps/d;->PA:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 330
    invoke-virtual {v5, v2, v6, v7}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {v5}, Landroid/graphics/Color;->alpha(I)I

    .line 334
    invoke-direct {p0, v2}, Lcom/android/launcher3/allapps/d;->K(F)V

    .line 339
    iget-object v5, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    invoke-virtual {v5}, Lcom/android/launcher3/allapps/AllAppsContainerView;->getContentView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/view/View;->setAlpha(F)V

    .line 340
    iget-object v2, p0, Lcom/android/launcher3/allapps/d;->Pz:Lcom/android/launcher3/allapps/AllAppsContainerView;

    invoke-virtual {v2, v1}, Lcom/android/launcher3/allapps/AllAppsContainerView;->setTranslationY(F)V

    .line 342
    iget-object v2, p0, Lcom/android/launcher3/allapps/d;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v2}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/launcher3/k;->ih()Z

    move-result v2

    const/high16 v5, 0x3e000000    # 0.125f

    if-nez v2, :cond_0

    .line 343
    iget-object v2, p0, Lcom/android/launcher3/allapps/d;->zQ:Lcom/android/launcher3/Workspace;

    sget-object v6, Lcom/android/launcher3/Workspace$Direction;->Y:Lcom/android/launcher3/Workspace$Direction;

    iget v7, p0, Lcom/android/launcher3/allapps/d;->PK:F

    neg-float v7, v7

    add-float/2addr v7, v1

    invoke-virtual {v2, v6, v7, v3}, Lcom/android/launcher3/Workspace;->setHotseatTranslationAndAlpha(Lcom/android/launcher3/Workspace$Direction;FF)V

    goto :goto_0

    .line 346
    :cond_0
    iget-object v2, p0, Lcom/android/launcher3/allapps/d;->zQ:Lcom/android/launcher3/Workspace;

    sget-object v6, Lcom/android/launcher3/Workspace$Direction;->Y:Lcom/android/launcher3/Workspace$Direction;

    iget v7, p0, Lcom/android/launcher3/allapps/d;->PK:F

    neg-float v7, v7

    add-float/2addr v7, v1

    mul-float v7, v7, v5

    invoke-virtual {v2, v6, v7, v3}, Lcom/android/launcher3/Workspace;->setHotseatTranslationAndAlpha(Lcom/android/launcher3/Workspace$Direction;FF)V

    .line 351
    :goto_0
    iget-boolean v2, p0, Lcom/android/launcher3/allapps/d;->PR:Z

    if-eqz v2, :cond_1

    return-void

    .line 354
    :cond_1
    iget-object v2, p0, Lcom/android/launcher3/allapps/d;->zQ:Lcom/android/launcher3/Workspace;

    iget v3, p0, Lcom/android/launcher3/allapps/d;->PK:F

    neg-float v3, v3

    add-float/2addr v3, v1

    mul-float v3, v3, v5

    invoke-virtual {v2, v3, v4}, Lcom/android/launcher3/Workspace;->setWorkspaceYTranslationAndAlpha(FF)V

    .line 357
    iget-object v2, p0, Lcom/android/launcher3/allapps/d;->PE:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {v2}, Lcom/android/launcher3/touch/SwipeDetector;->sz()Z

    move-result v2

    if-nez v2, :cond_2

    .line 358
    iget-object v2, p0, Lcom/android/launcher3/allapps/d;->PE:Lcom/android/launcher3/touch/SwipeDetector;

    sub-float v0, v1, v0

    .line 359
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 358
    invoke-virtual {v2, v0, v3, v4}, Lcom/android/launcher3/touch/SwipeDetector;->a(FJ)F

    move-result v0

    iput v0, p0, Lcom/android/launcher3/allapps/d;->PL:F

    .line 362
    :cond_2
    iget-object v0, p0, Lcom/android/launcher3/allapps/d;->PC:Lcom/android/launcher3/allapps/b;

    iget v2, p0, Lcom/android/launcher3/allapps/d;->PL:F

    iget-object v3, p0, Lcom/android/launcher3/allapps/d;->PE:Lcom/android/launcher3/touch/SwipeDetector;

    invoke-virtual {v3}, Lcom/android/launcher3/touch/SwipeDetector;->sz()Z

    move-result v3

    invoke-virtual {v0, p1, v2, v3}, Lcom/android/launcher3/allapps/b;->a(FFZ)V

    .line 363
    invoke-direct {p0, v1}, Lcom/android/launcher3/allapps/d;->J(F)V

    return-void
.end method
