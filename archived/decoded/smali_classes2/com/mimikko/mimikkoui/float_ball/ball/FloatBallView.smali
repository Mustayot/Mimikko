.class public Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;
.super Landroid/widget/FrameLayout;
.source "FloatBallView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;


# static fields
.field private static final TAG:Ljava/lang/String; = "FloatBallView"

.field public static final cfT:F = 0.4f

.field public static final cfU:F = 1.0f

.field public static final cfV:F = 0.6f

.field public static final cfW:J = 0x7d0L

.field public static final cfX:I = 0x1

.field public static final cfY:I = 0x2

.field public static final cfZ:I = 0x3

.field public static final cga:I = 0xd

.field public static final lK:I


# instance fields
.field private akt:F

.field private bVP:Landroid/view/WindowManager$LayoutParams;

.field private bVS:Z

.field private bVT:I

.field private bVu:Landroid/view/WindowManager;

.field private btl:I

.field private cfA:I

.field private cgb:I

.field private cgc:F

.field private cgd:F

.field private cge:F

.field private cgf:F

.field private cgg:F

.field private cgh:F

.field private cgi:I

.field private cgj:Z

.field private cgk:Landroid/graphics/Point;

.field private cgl:Landroid/animation/ValueAnimator;

.field private cgm:Landroid/view/animation/Interpolator;

.field private cgn:Landroid/widget/FrameLayout;

.field private cgo:Landroid/widget/FrameLayout;

.field private cgp:I

.field private cgq:Z

.field private cgr:Ldef/axx;

.field cgs:Lcom/mimikko/mimikkoui/float_ball/e;

.field private cgt:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Landroid/view/View;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final cgu:Ljava/lang/Runnable;

.field private mState:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 124
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 64
    iput v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->mState:I

    .line 66
    iput v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cfA:I

    .line 84
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgk:Landroid/graphics/Point;

    .line 102
    new-instance v0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$1;

    const-class v1, Ljava/lang/Float;

    const-string v2, "ballAlpha"

    invoke-direct {v0, p0, v1, v2}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$1;-><init>(Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;Ljava/lang/Class;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgt:Landroid/util/Property;

    .line 116
    new-instance v0, Lcom/mimikko/mimikkoui/float_ball/ball/-$$Lambda$FloatBallView$02Fk05mSk2YwKLSDvB7Q0VlpMDk;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/float_ball/ball/-$$Lambda$FloatBallView$02Fk05mSk2YwKLSDvB7Q0VlpMDk;-><init>(Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgu:Ljava/lang/Runnable;

    .line 125
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 129
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 64
    iput p2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->mState:I

    .line 66
    iput p2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cfA:I

    .line 84
    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2}, Landroid/graphics/Point;-><init>()V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgk:Landroid/graphics/Point;

    .line 102
    new-instance p2, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$1;

    const-class v0, Ljava/lang/Float;

    const-string v1, "ballAlpha"

    invoke-direct {p2, p0, v0, v1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$1;-><init>(Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;Ljava/lang/Class;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgt:Landroid/util/Property;

    .line 116
    new-instance p2, Lcom/mimikko/mimikkoui/float_ball/ball/-$$Lambda$FloatBallView$02Fk05mSk2YwKLSDvB7Q0VlpMDk;

    invoke-direct {p2, p0}, Lcom/mimikko/mimikkoui/float_ball/ball/-$$Lambda$FloatBallView$02Fk05mSk2YwKLSDvB7Q0VlpMDk;-><init>(Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgu:Ljava/lang/Runnable;

    .line 130
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 134
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 64
    iput p2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->mState:I

    .line 66
    iput p2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cfA:I

    .line 84
    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2}, Landroid/graphics/Point;-><init>()V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgk:Landroid/graphics/Point;

    .line 102
    new-instance p2, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$1;

    const-class p3, Ljava/lang/Float;

    const-string v0, "ballAlpha"

    invoke-direct {p2, p0, p3, v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$1;-><init>(Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;Ljava/lang/Class;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgt:Landroid/util/Property;

    .line 116
    new-instance p2, Lcom/mimikko/mimikkoui/float_ball/ball/-$$Lambda$FloatBallView$02Fk05mSk2YwKLSDvB7Q0VlpMDk;

    invoke-direct {p2, p0}, Lcom/mimikko/mimikkoui/float_ball/ball/-$$Lambda$FloatBallView$02Fk05mSk2YwKLSDvB7Q0VlpMDk;-><init>(Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgu:Ljava/lang/Runnable;

    .line 135
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->init(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVP:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method private synthetic a(IIIILandroid/animation/ValueAnimator;)V
    .locals 1

    .line 412
    invoke-virtual {p5}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p5

    int-to-float v0, p1

    sub-int/2addr p2, p1

    int-to-float p1, p2

    mul-float p1, p1, p5

    add-float/2addr v0, p1

    float-to-int p1, v0

    int-to-float p2, p3

    sub-int/2addr p4, p3

    int-to-float p3, p4

    mul-float p3, p3, p5

    add-float/2addr p2, p3

    float-to-int p2, p2

    .line 415
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bn(II)V

    return-void
.end method

.method private synthetic afE()V
    .locals 4

    .line 117
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgt:Landroid/util/Property;

    const/4 v1, 0x2

    new-array v1, v1, [F

    .line 118
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getBallAlpha()F

    move-result v2

    const/4 v3, 0x0

    aput v2, v1, v3

    const/4 v2, 0x1

    const v3, 0x3f19999a    # 0.6f

    aput v3, v1, v2

    .line 117
    invoke-static {p0, v0, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    .line 119
    invoke-virtual {v0, v1, v2}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 120
    invoke-virtual {v0}, Landroid/animation/Animator;->start()V

    return-void
.end method

.method private agV()V
    .locals 5

    .line 379
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVP:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    return-void

    .line 382
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgc:F

    iget v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgg:F

    sub-float/2addr v0, v1

    float-to-int v0, v0

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->kQ(I)I

    move-result v0

    .line 383
    iget v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgd:F

    iget v2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgh:F

    sub-float/2addr v1, v2

    float-to-int v1, v1

    iget v2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVT:I

    sub-int/2addr v1, v2

    invoke-direct {p0, v1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->kR(I)I

    move-result v1

    const-string v2, "FloatBallView"

    .line 384
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updateViewPosition x="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", y="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 385
    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bn(II)V

    return-void
.end method

.method private agW()V
    .locals 1

    .line 389
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getLocationGravity()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->kS(I)V

    return-void
.end method

.method private agX()V
    .locals 1

    .line 439
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getLocationGravity()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->kT(I)V

    return-void
.end method

.method private agY()V
    .locals 3

    .line 511
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->agZ()V

    .line 512
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgu:Ljava/lang/Runnable;

    const-wide/16 v1, 0x7d0

    invoke-static {v0, v1, v2}, Ldef/bhp;->d(Ljava/lang/Runnable;J)V

    return-void
.end method

.method private agZ()V
    .locals 1

    .line 516
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgu:Ljava/lang/Runnable;

    invoke-static {v0}, Ldef/bhp;->G(Ljava/lang/Runnable;)V

    return-void
.end method

.method private eb(Landroid/content/Context;)Landroid/widget/FrameLayout;
    .locals 3

    .line 184
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 185
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    iget v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgp:I

    iget v2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgp:I

    invoke-direct {p1, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x30

    .line 186
    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 187
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private init(Landroid/content/Context;)V
    .locals 4

    .line 140
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 141
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iput v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->akt:F

    .line 142
    invoke-static {p1}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVT:I

    .line 143
    invoke-static {p1}, Ldef/bhm;->gs(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgb:I

    .line 144
    invoke-static {}, Lcom/mimikko/mimikkoui/float_ball/d;->agP()Lcom/mimikko/mimikkoui/float_ball/d;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/mimikko/mimikkoui/float_ball/d;->dA(Landroid/content/Context;)Landroid/view/WindowManager;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVu:Landroid/view/WindowManager;

    .line 145
    invoke-static {p1}, Ldef/bhk;->gj(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object v1

    .line 146
    iget-object v2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgk:Landroid/graphics/Point;

    iget v3, v1, Landroid/graphics/Point;->x:I

    iget v1, v1, Landroid/graphics/Point;->y:I

    invoke-virtual {v2, v3, v1}, Landroid/graphics/Point;->set(II)V

    .line 147
    invoke-static {p1}, Ldef/bgp;->fW(Landroid/content/Context;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVS:Z

    .line 148
    sget v1, Lcom/mimikko/mimikkoui/float_ball/f$g;->float_ball_offset_x:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    iput v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgi:I

    .line 149
    sget v1, Lcom/mimikko/mimikkoui/float_ball/f$g;->float_ball_size:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    iput v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgp:I

    .line 151
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->eb(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgn:Landroid/widget/FrameLayout;

    .line 152
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/float_ball/f$h;->bg_float_ball:I

    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->w(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 154
    iget-object v2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgn:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 155
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->eb(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v1

    iput-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgo:Landroid/widget/FrameLayout;

    .line 156
    sget v1, Lcom/mimikko/mimikkoui/float_ball/f$h;->bg_float_ball_shadow:I

    invoke-static {p1, v1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 157
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgo:Landroid/widget/FrameLayout;

    invoke-static {p1}, Landroid/support/v4/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 158
    sget p1, Lcom/mimikko/mimikkoui/float_ball/f$g;->float_ball_padding_in:I

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    .line 159
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgn:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1, p1, p1, p1}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 160
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgo:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->addView(Landroid/view/View;)V

    .line 161
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgn:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->addView(Landroid/view/View;)V

    .line 163
    new-instance p1, Ldef/axx;

    invoke-direct {p1, p0, p0}, Ldef/axx;-><init>(Landroid/view/View;Landroid/view/View$OnLongClickListener;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgr:Ldef/axx;

    return-void
.end method

.method private kQ(I)I
    .locals 3

    .line 365
    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgi:I

    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgk:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    .line 366
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgi:I

    sub-int/2addr v1, v2

    .line 365
    invoke-static {p1, v0, v1}, Ldef/bha;->c(III)I

    move-result p1

    return p1
.end method

.method private kR(I)I
    .locals 2

    .line 370
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgk:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    .line 372
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVT:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgb:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    .line 370
    invoke-static {p1, v1, v0}, Ldef/bha;->c(III)I

    move-result p1

    return p1
.end method

.method private kS(I)V
    .locals 8

    .line 403
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVP:Landroid/view/WindowManager$LayoutParams;

    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 404
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVP:Landroid/view/WindowManager$LayoutParams;

    iget v5, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 405
    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/ball/a;->kW(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgi:I

    :goto_0
    move v4, v0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgk:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    .line 406
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgi:I

    sub-int/2addr v0, v1

    goto :goto_0

    .line 407
    :goto_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVP:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->kR(I)I

    move-result v6

    const/4 v0, 0x2

    .line 410
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgl:Landroid/animation/ValueAnimator;

    .line 411
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgl:Landroid/animation/ValueAnimator;

    new-instance v7, Lcom/mimikko/mimikkoui/float_ball/ball/-$$Lambda$FloatBallView$MVhO1VUadpwGFs7qFJX8iVVMp-4;

    move-object v1, v7

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/mimikko/mimikkoui/float_ball/ball/-$$Lambda$FloatBallView$MVhO1VUadpwGFs7qFJX8iVVMp-4;-><init>(Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;IIII)V

    invoke-virtual {v0, v7}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 417
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgl:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0xfa

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 418
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgl:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$2;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView$2;-><init>(Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 430
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgm:Landroid/view/animation/Interpolator;

    if-nez v0, :cond_1

    .line 431
    new-instance v0, Landroid/support/v4/view/animation/FastOutSlowInInterpolator;

    invoke-direct {v0}, Landroid/support/v4/view/animation/FastOutSlowInInterpolator;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgm:Landroid/view/animation/Interpolator;

    .line 433
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgl:Landroid/animation/ValueAnimator;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgm:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 434
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgl:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 435
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->kT(I)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private kT(I)V
    .locals 4

    .line 443
    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cfA:I

    if-ne v0, p1, :cond_0

    return-void

    .line 446
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cfA:I

    invoke-static {v0}, Lcom/mimikko/mimikkoui/float_ball/ball/a;->kU(I)I

    move-result v0

    .line 447
    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/ball/a;->kU(I)I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 448
    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cfA:I

    return-void

    .line 451
    :cond_1
    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cfA:I

    .line 452
    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/ball/a;->kW(I)Z

    move-result v0

    if-eqz v0, :cond_2

    const/16 v0, 0xd

    goto :goto_0

    :cond_2
    const/16 v0, -0xd

    .line 454
    :goto_0
    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/ball/a;->kW(I)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    goto :goto_1

    :cond_3
    iget v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgp:I

    int-to-float v1, v1

    .line 455
    :goto_1
    iget v2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgp:I

    .line 456
    iget-object v3, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgo:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v1}, Landroid/widget/FrameLayout;->setPivotX(F)V

    .line 457
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgo:Landroid/widget/FrameLayout;

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setPivotY(F)V

    .line 458
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgo:Landroid/widget/FrameLayout;

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setRotation(F)V

    .line 459
    invoke-static {p1}, Lcom/mimikko/mimikkoui/float_ball/ball/a;->kW(I)Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p1, 0x0

    goto :goto_2

    .line 460
    :cond_4
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/mimikko/mimikkoui/float_ball/f$g;->float_ball_parent_size:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgp:I

    sub-int/2addr p1, v0

    .line 461
    :goto_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgn:Landroid/widget/FrameLayout;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setTranslationX(F)V

    .line 462
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgo:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setTranslationX(F)V

    return-void
.end method

.method public static synthetic lambda$02Fk05mSk2YwKLSDvB7Q0VlpMDk(Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->afE()V

    return-void
.end method

.method public static synthetic lambda$MVhO1VUadpwGFs7qFJX8iVVMp-4(Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;IIIILandroid/animation/ValueAnimator;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->a(IIIILandroid/animation/ValueAnimator;)V

    return-void
.end method

.method private w(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 197
    check-cast p1, Landroid/graphics/drawable/LayerDrawable;

    .line 198
    invoke-virtual {p1}, Landroid/graphics/drawable/LayerDrawable;->getNumberOfLayers()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 200
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/LayerDrawable;->getId(I)I

    move-result v2

    .line 201
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-static {v3}, Landroid/support/v4/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Landroid/graphics/drawable/LayerDrawable;->setDrawableByLayerId(ILandroid/graphics/drawable/Drawable;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method


# virtual methods
.method public a(Landroid/graphics/Point;)I
    .locals 2
    .param p1    # Landroid/graphics/Point;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 538
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVP:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVP:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Point;->set(II)V

    .line 539
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getLocationGravity()I

    move-result p1

    return p1
.end method

.method public bm(II)I
    .locals 2

    .line 359
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgk:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    const/4 v1, 0x2

    div-int/2addr v0, v1

    if-le p1, v0, :cond_0

    const/4 p1, 0x4

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    .line 360
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgk:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    div-int/2addr v0, v1

    if-le p2, v0, :cond_1

    const/16 p2, 0x40

    goto :goto_1

    :cond_1
    const/16 p2, 0x8

    :goto_1
    or-int/2addr p1, p2

    return p1
.end method

.method public bn(II)V
    .locals 1

    .line 393
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVP:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 394
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVP:Landroid/view/WindowManager$LayoutParams;

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 395
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVu:Landroid/view/WindowManager;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVP:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p0, p2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public cancelLongPress()V
    .locals 1

    .line 323
    invoke-super {p0}, Landroid/widget/FrameLayout;->cancelLongPress()V

    .line 324
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgr:Ldef/axx;

    invoke-virtual {v0}, Ldef/axx;->cancelLongPress()V

    return-void
.end method

.method public getBallAlpha()F
    .locals 1

    .line 548
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgn:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getAlpha()F

    move-result v0

    return v0
.end method

.method public getBallSize()I
    .locals 1

    .line 180
    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgp:I

    return v0
.end method

.method public getBallView()Landroid/view/View;
    .locals 1

    .line 172
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgn:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public getFitsSystemWindows()Z
    .locals 2

    const-string v0, "FloatBallView"

    const-string v1, "getFitsSystemWindows "

    .line 329
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 330
    invoke-super {p0}, Landroid/widget/FrameLayout;->getFitsSystemWindows()Z

    move-result v0

    return v0
.end method

.method public getFloatBallProxy()Lcom/mimikko/mimikkoui/float_ball/e;
    .locals 1

    .line 484
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgs:Lcom/mimikko/mimikkoui/float_ball/e;

    return-object v0
.end method

.method public getLocationGravity()I
    .locals 2

    .line 355
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVP:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVP:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bm(II)I

    move-result v0

    return v0
.end method

.method public getShadowView()Landroid/view/View;
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgo:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public getWindowParams()Landroid/view/WindowManager$LayoutParams;
    .locals 1

    .line 212
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVP:Landroid/view/WindowManager$LayoutParams;

    return-object v0
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .line 493
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    const-string v0, "FloatBallView"

    const-string v1, "onAttachedToWindow..."

    .line 494
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 495
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgq:Z

    if-nez v0, :cond_0

    .line 496
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->agY()V

    :cond_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    const-string p1, "FloatBallView"

    const-string v0, "onClick"

    .line 299
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 300
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setState(I)V

    .line 301
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgs:Lcom/mimikko/mimikkoui/float_ball/e;

    if-eqz p1, :cond_0

    .line 302
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgs:Lcom/mimikko/mimikkoui/float_ball/e;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/float_ball/e;->onClick()V

    :cond_0
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    .line 335
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    const-string v0, "FloatBallView"

    .line 336
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onConfigurationChanged newConfig.orientation="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    invoke-static {p1}, Ldef/bgp;->a(Landroid/content/res/Configuration;)Z

    move-result p1

    .line 338
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVS:Z

    if-eq v0, p1, :cond_3

    .line 339
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVS:Z

    .line 340
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVS:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ldef/bhm;->gs(Landroid/content/Context;)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgb:I

    .line 341
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getLocationGravity()I

    move-result p1

    .line 342
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bhk;->gk(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object v0

    .line 343
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgk:Landroid/graphics/Point;

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVS:Z

    if-eqz v2, :cond_1

    iget v2, v0, Landroid/graphics/Point;->x:I

    goto :goto_1

    :cond_1
    iget v2, v0, Landroid/graphics/Point;->y:I

    :goto_1
    iput v2, v1, Landroid/graphics/Point;->x:I

    .line 344
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgk:Landroid/graphics/Point;

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVS:Z

    if-eqz v2, :cond_2

    iget v0, v0, Landroid/graphics/Point;->y:I

    goto :goto_2

    :cond_2
    iget v0, v0, Landroid/graphics/Point;->x:I

    :goto_2
    iput v0, v1, Landroid/graphics/Point;->y:I

    const-string v0, "FloatBallView"

    .line 345
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onConfigurationChanged newConfig mScreenSize="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgk:Landroid/graphics/Point;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 346
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->kS(I)V

    :cond_3
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 502
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    const-string v0, "FloatBallView"

    const-string v1, "onDetachedFromWindow..."

    .line 503
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 504
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgq:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 505
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setFloatBallProxy(Lcom/mimikko/mimikkoui/float_ball/e;)V

    .line 506
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->agZ()V

    :cond_0
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    const-string p1, "FloatBallView"

    const-string v0, "onLongClick"

    .line 308
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 309
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setState(I)V

    .line 310
    invoke-static {}, Lcom/mimikko/mimikkoui/float_ball/d;->agP()Lcom/mimikko/mimikkoui/float_ball/d;

    move-result-object p1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/float_ball/d;->dT(Landroid/content/Context;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 238
    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->mState:I

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_6

    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->mState:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    goto/16 :goto_1

    .line 241
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 255
    :pswitch_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgc:F

    .line 256
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgd:F

    .line 257
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgj:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgr:Ldef/axx;

    invoke-virtual {p1}, Ldef/axx;->hP()Z

    move-result p1

    if-nez p1, :cond_2

    .line 258
    iget p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgc:F

    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cge:F

    sub-float/2addr p1, v0

    .line 259
    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgd:F

    iget v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgf:F

    sub-float/2addr v0, v1

    .line 260
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->akt:F

    cmpl-float p1, p1, v1

    if-gtz p1, :cond_1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->akt:F

    cmpl-float p1, p1, v0

    if-lez p1, :cond_2

    .line 261
    :cond_1
    iput-boolean v2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgj:Z

    .line 265
    :cond_2
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgj:Z

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgr:Ldef/axx;

    invoke-virtual {p1}, Ldef/axx;->hP()Z

    move-result p1

    if-nez p1, :cond_5

    .line 266
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgr:Ldef/axx;

    invoke-virtual {p1}, Ldef/axx;->cancelLongPress()V

    .line 267
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->agV()V

    goto :goto_0

    .line 272
    :pswitch_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgc:F

    .line 273
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgd:F

    .line 274
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgj:Z

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgr:Ldef/axx;

    invoke-virtual {p1}, Ldef/axx;->hP()Z

    move-result p1

    if-nez p1, :cond_3

    .line 275
    invoke-virtual {p0, p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->onClick(Landroid/view/View;)V

    .line 278
    :cond_3
    :pswitch_2
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgj:Z

    if-eqz p1, :cond_4

    .line 279
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->agW()V

    :cond_4
    const/4 p1, 0x0

    .line 281
    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgg:F

    .line 282
    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgh:F

    .line 283
    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cge:F

    .line 284
    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgf:F

    .line 285
    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgc:F

    .line 286
    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgd:F

    .line 287
    iput-boolean v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgj:Z

    .line 288
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgr:Ldef/axx;

    invoke-virtual {p1}, Ldef/axx;->cancelLongPress()V

    .line 289
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setPressed(Z)V

    goto :goto_0

    .line 244
    :pswitch_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgg:F

    .line 245
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgh:F

    .line 246
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cge:F

    .line 247
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgf:F

    .line 248
    iget p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cge:F

    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgc:F

    .line 249
    iget p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgf:F

    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgd:F

    .line 250
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgr:Ldef/axx;

    invoke-virtual {p1}, Ldef/axx;->hO()V

    .line 251
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setState(I)V

    .line 252
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setPressed(Z)V

    .line 294
    :cond_5
    :goto_0
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgj:Z

    return p1

    :cond_6
    :goto_1
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public setBallAlpha(F)V
    .locals 1

    .line 543
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgn:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 544
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgo:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    return-void
.end method

.method public setFloatBallProxy(Lcom/mimikko/mimikkoui/float_ball/e;)V
    .locals 2
    .param p1    # Lcom/mimikko/mimikkoui/float_ball/e;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 467
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgs:Lcom/mimikko/mimikkoui/float_ball/e;

    if-eqz v0, :cond_0

    .line 468
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgs:Lcom/mimikko/mimikkoui/float_ball/e;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/float_ball/e;->agU()V

    .line 470
    :cond_0
    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgs:Lcom/mimikko/mimikkoui/float_ball/e;

    .line 471
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgs:Lcom/mimikko/mimikkoui/float_ball/e;

    if-eqz p1, :cond_1

    .line 472
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgs:Lcom/mimikko/mimikkoui/float_ball/e;

    invoke-interface {p1, p0}, Lcom/mimikko/mimikkoui/float_ball/e;->i(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 473
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgn:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 474
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgs:Lcom/mimikko/mimikkoui/float_ball/e;

    iget v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->btl:I

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/float_ball/e;->kO(I)V

    .line 475
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x11

    .line 477
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 478
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgn:Landroid/widget/FrameLayout;

    invoke-virtual {v1, p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 479
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgs:Lcom/mimikko/mimikkoui/float_ball/e;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/float_ball/e;->agT()V

    :cond_1
    return-void
.end method

.method public setLayoutParams(Landroid/view/WindowManager$LayoutParams;)V
    .locals 0
    .param p1    # Landroid/view/WindowManager$LayoutParams;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 207
    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->bVP:Landroid/view/WindowManager$LayoutParams;

    .line 208
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->agX()V

    return-void
.end method

.method public setPressed(Z)V
    .locals 3

    .line 316
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->setPressed(Z)V

    const-string v0, "FloatBallView"

    .line 317
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setPressed pressed="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    const p1, 0x3ecccccd    # 0.4f

    goto :goto_0

    :cond_0
    const/high16 p1, 0x3f800000    # 1.0f

    .line 318
    :goto_0
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->setBallAlpha(F)V

    return-void
.end method

.method public setState(I)V
    .locals 3

    .line 520
    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->mState:I

    if-eq v0, p1, :cond_0

    const-string v0, "FloatBallView"

    .line 521
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setState oldState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->mState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", newSate="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 522
    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->mState:I

    .line 523
    iget p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->mState:I

    packed-switch p1, :pswitch_data_0

    .line 531
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->agY()V

    goto :goto_0

    .line 527
    :pswitch_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->agZ()V

    :cond_0
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public setTempReorder(Z)V
    .locals 0

    .line 488
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgq:Z

    return-void
.end method

.method public setTintColor(I)V
    .locals 4

    .line 216
    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->btl:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    const-string v0, "FloatBallView"

    .line 219
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setTintColor tintColor=#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->btl:I

    .line 221
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgs:Lcom/mimikko/mimikkoui/float_ball/e;

    if-eqz v0, :cond_1

    .line 222
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgs:Lcom/mimikko/mimikkoui/float_ball/e;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/float_ball/e;->kO(I)V

    .line 224
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgn:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/LayerDrawable;

    .line 225
    sget v1, Lcom/mimikko/mimikkoui/float_ball/f$i;->bg:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 226
    invoke-static {v1, p1}, Landroid/support/v4/graphics/drawable/DrawableCompat;->setTint(Landroid/graphics/drawable/Drawable;I)V

    .line 227
    sget v1, Lcom/mimikko/mimikkoui/float_ball/f$i;->circle:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 228
    invoke-static {p1}, Ldef/bgr;->nV(I)I

    move-result p1

    const-string v1, "FloatBallView"

    .line 229
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setTintColor subColor=#"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    invoke-static {v0, p1}, Landroid/support/v4/graphics/drawable/DrawableCompat;->setTint(Landroid/graphics/drawable/Drawable;I)V

    .line 232
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->cgo:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iget v0, p0, Lcom/mimikko/mimikkoui/float_ball/ball/FloatBallView;->btl:I

    invoke-static {p1, v0}, Landroid/support/v4/graphics/drawable/DrawableCompat;->setTint(Landroid/graphics/drawable/Drawable;I)V

    return-void
.end method
