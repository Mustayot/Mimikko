.class public Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;
.super Landroid/view/View;
.source "SwitchButton.java"

# interfaces
.implements Landroid/widget/Checkable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;,
        Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$a;
    }
.end annotation


# static fields
.field private static final DEFAULT_HEIGHT:I

.field private static final DEFAULT_WIDTH:I

.field private static final TAG:Ljava/lang/String; = "SwitchButton"

.field private static final cUU:I = 0x66000000

.field private static final cUV:I = 0x66000000

.field private static final crY:I = 0x12c


# instance fields
.field private RU:Landroid/graphics/Paint;

.field private cCW:Landroid/graphics/RectF;

.field private cIH:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

.field private cIJ:F

.field private cIK:F

.field private cUW:I

.field private cUX:Z

.field private cUY:F

.field private cUZ:F

.field private cVa:F

.field private cVb:F

.field private cVc:F

.field private cVd:F

.field private cVe:I

.field private cVf:I

.field private cVg:Landroid/graphics/Paint;

.field private cVh:F

.field private cVi:F

.field private cVj:I

.field private cVk:I

.field private cVl:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

.field private cVm:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

.field private cVn:Z

.field private cVo:Z

.field private cVp:Z

.field private cVq:J

.field private cVr:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$a;

.field private final mArgbEvaluator:Landroid/animation/ArgbEvaluator;

.field private mRadius:F

.field private mShadowColor:I

.field private mShadowRadius:I

.field private yy:Landroid/animation/ValueAnimator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/high16 v0, 0x42400000    # 48.0f

    .line 27
    invoke-static {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->bs(F)I

    move-result v0

    sput v0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->DEFAULT_WIDTH:I

    const/high16 v0, 0x41f00000    # 30.0f

    .line 28
    invoke-static {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->bs(F)I

    move-result v0

    sput v0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->DEFAULT_HEIGHT:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 104
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 62
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cCW:Landroid/graphics/RectF;

    const/4 v0, 0x0

    .line 68
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVp:Z

    const-wide/16 v0, 0x0

    .line 70
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVq:J

    .line 72
    new-instance v0, Landroid/animation/ArgbEvaluator;

    invoke-direct {v0}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->mArgbEvaluator:Landroid/animation/ArgbEvaluator;

    .line 77
    new-instance v0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;-><init>(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cIH:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    const/4 v0, 0x0

    .line 105
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 109
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 62
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cCW:Landroid/graphics/RectF;

    const/4 v0, 0x0

    .line 68
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVp:Z

    const-wide/16 v0, 0x0

    .line 70
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVq:J

    .line 72
    new-instance v0, Landroid/animation/ArgbEvaluator;

    invoke-direct {v0}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->mArgbEvaluator:Landroid/animation/ArgbEvaluator;

    .line 77
    new-instance v0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;-><init>(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cIH:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    .line 110
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 114
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 62
    new-instance p3, Landroid/graphics/RectF;

    invoke-direct {p3}, Landroid/graphics/RectF;-><init>()V

    iput-object p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cCW:Landroid/graphics/RectF;

    const/4 p3, 0x0

    .line 68
    iput-boolean p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVp:Z

    const-wide/16 v0, 0x0

    .line 70
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVq:J

    .line 72
    new-instance p3, Landroid/animation/ArgbEvaluator;

    invoke-direct {p3}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->mArgbEvaluator:Landroid/animation/ArgbEvaluator;

    .line 77
    new-instance p3, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;

    invoke-direct {p3, p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;-><init>(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)V

    iput-object p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cIH:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    .line 115
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    .line 120
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 62
    new-instance p3, Landroid/graphics/RectF;

    invoke-direct {p3}, Landroid/graphics/RectF;-><init>()V

    iput-object p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cCW:Landroid/graphics/RectF;

    const/4 p3, 0x0

    .line 68
    iput-boolean p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVp:Z

    const-wide/16 p3, 0x0

    .line 70
    iput-wide p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVq:J

    .line 72
    new-instance p3, Landroid/animation/ArgbEvaluator;

    invoke-direct {p3}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->mArgbEvaluator:Landroid/animation/ArgbEvaluator;

    .line 77
    new-instance p3, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;

    invoke-direct {p3, p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$1;-><init>(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)V

    iput-object p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cIH:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    .line 121
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)F
    .locals 0

    .line 25
    iget p0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVi:F

    return p0
.end method

.method private a(Landroid/graphics/Canvas;FFFFFLandroid/graphics/Paint;)V
    .locals 8

    .line 323
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    move-object v0, p1

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    move v5, p6

    move v6, p6

    move-object v7, p7

    .line 324
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    goto :goto_0

    .line 327
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cCW:Landroid/graphics/RectF;

    invoke-virtual {v0, p2, p3, p4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 328
    iget-object p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cCW:Landroid/graphics/RectF;

    invoke-virtual {p1, p2, p6, p6, p7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :goto_0
    return-void
.end method

.method private a(Landroid/graphics/Canvas;FFI)V
    .locals 5

    .line 334
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cUX:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 335
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVg:Landroid/graphics/Paint;

    iget v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->mShadowRadius:I

    int-to-float v2, v2

    iget v3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cUW:I

    int-to-float v3, v3

    const/high16 v4, 0x66000000

    sub-int v4, p4, v4

    invoke-virtual {v0, v2, v1, v3, v4}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    goto :goto_0

    .line 338
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVg:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v1, v1, v2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 340
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVg:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 341
    iget p4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->mRadius:F

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->br(F)F

    move-result v0

    sub-float/2addr p4, v0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVg:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private a(Landroid/graphics/Canvas;Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;)V
    .locals 10

    .line 258
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->RU:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 260
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->RU:Landroid/graphics/Paint;

    iget v1, p2, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;->cVu:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 261
    iget v4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cUY:F

    iget v5, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cUZ:F

    iget v6, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVa:F

    iget v7, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVb:F

    iget v8, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->mRadius:F

    iget-object v9, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->RU:Landroid/graphics/Paint;

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v2 .. v9}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->a(Landroid/graphics/Canvas;FFFFFLandroid/graphics/Paint;)V

    .line 265
    iget v0, p2, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;->cVt:F

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVd:F

    iget p2, p2, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;->cVv:I

    invoke-direct {p0, p1, v0, v1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->a(Landroid/graphics/Canvas;FFI)V

    return-void
.end method

.method private auo()V
    .locals 2

    .line 345
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVr:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$a;

    if-eqz v0, :cond_0

    .line 346
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVr:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$a;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->isChecked()Z

    move-result v1

    invoke-interface {v0, p0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$a;->onCheckedChanged(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;Z)V

    :cond_0
    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)F
    .locals 0

    .line 25
    iget p0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVh:F

    return p0
.end method

.method private bH(Z)V
    .locals 1

    .line 298
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVp:Z

    if-nez v0, :cond_0

    .line 299
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVn:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVn:Z

    .line 300
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->postInvalidate()V

    .line 301
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->auo()V

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 306
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVn:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVn:Z

    .line 307
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->isChecked()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setViewState(Z)V

    .line 308
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->postInvalidate()V

    .line 309
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->auo()V

    return-void

    .line 313
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->yy:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 314
    iget-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->yy:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 316
    :cond_2
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVn:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVn:Z

    .line 317
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->auo()V

    .line 318
    iget-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->yy:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private static br(F)F
    .locals 2

    .line 430
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    .line 431
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p0, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    return p0
.end method

.method private static bs(F)I
    .locals 0

    .line 435
    invoke-static {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->br(F)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVl:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)F
    .locals 0

    .line 25
    iget p0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->mRadius:F

    return p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)I
    .locals 0

    .line 25
    iget p0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVe:I

    return p0
.end method

.method static synthetic f(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)I
    .locals 0

    .line 25
    iget p0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVf:I

    return p0
.end method

.method static synthetic g(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)Landroid/animation/ArgbEvaluator;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->mArgbEvaluator:Landroid/animation/ArgbEvaluator;

    return-object p0
.end method

.method static synthetic h(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)I
    .locals 0

    .line 25
    iget p0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVk:I

    return p0
.end method

.method static synthetic i(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;)I
    .locals 0

    .line 25
    iget p0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVj:I

    return p0
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 5

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 136
    sget-object v1, Ldef/bfp$m;->SwitchButton:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v0

    .line 139
    :goto_0
    sget p2, Ldef/bfp$m;->SwitchButton_sb_shadow_effect:I

    const/4 v1, 0x1

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cUX:Z

    .line 141
    sget p2, Ldef/bfp$m;->SwitchButton_sb_shadow_radius:I

    const/high16 v2, 0x40200000    # 2.5f

    invoke-static {v2}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->bs(F)I

    move-result v2

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->mShadowRadius:I

    .line 143
    sget p2, Ldef/bfp$m;->SwitchButton_sb_shadow_offset:I

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {v2}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->bs(F)I

    move-result v2

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cUW:I

    .line 145
    sget p2, Ldef/bfp$m;->SwitchButton_sb_shadow_color:I

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->mShadowColor:I

    .line 147
    sget p2, Ldef/bfp$m;->SwitchButton_sb_back_checked_color:I

    .line 148
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Ldef/bfp$e;->switch_back_checked_color:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    .line 147
    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVf:I

    .line 150
    sget p2, Ldef/bfp$m;->SwitchButton_sb_back_uncheck_color:I

    .line 151
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Ldef/bfp$e;->switch_back_unchecked_color:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    .line 150
    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVe:I

    .line 153
    sget p2, Ldef/bfp$m;->SwitchButton_sb_button_check_color:I

    .line 154
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Ldef/bfp$e;->switch_button_checked_color:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    .line 153
    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVj:I

    .line 156
    sget p2, Ldef/bfp$m;->SwitchButton_sb_button_uncheck_color:I

    .line 157
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Ldef/bfp$e;->switch_button_unchecked_color:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    .line 156
    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVk:I

    .line 159
    sget p2, Ldef/bfp$m;->SwitchButton_sb_effect_duration:I

    const/16 v3, 0x12c

    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    .line 161
    sget v3, Ldef/bfp$m;->SwitchButton_sb_checked:I

    invoke-virtual {p1, v3, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    iput-boolean v3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVn:Z

    .line 163
    sget v3, Ldef/bfp$m;->SwitchButton_sb_enable_Animate:I

    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    iput-boolean v3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVo:Z

    if-eqz p1, :cond_1

    .line 166
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 168
    :cond_1
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->RU:Landroid/graphics/Paint;

    .line 169
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVg:Landroid/graphics/Paint;

    .line 171
    new-instance p1, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    invoke-direct {p1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVl:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    .line 172
    new-instance p1, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    invoke-direct {p1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVm:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    const/4 p1, 0x2

    .line 174
    new-array p1, p1, [F

    fill-array-data p1, :array_0

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->yy:Landroid/animation/ValueAnimator;

    .line 175
    iget-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->yy:Landroid/animation/ValueAnimator;

    int-to-long v3, p2

    invoke-virtual {p1, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 176
    iget-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->yy:Landroid/animation/ValueAnimator;

    invoke-virtual {p1, v2}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 178
    iget-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->yy:Landroid/animation/ValueAnimator;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cIH:Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 180
    invoke-virtual {p0, v2, v2, v2, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setPadding(IIII)V

    .line 182
    invoke-virtual {p0, v1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setLayerType(ILandroid/graphics/Paint;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private setViewState(Z)V
    .locals 2

    .line 351
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVl:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->mRadius:F

    iput v1, v0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;->radius:F

    .line 352
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVl:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    if-eqz p1, :cond_0

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVf:I

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVe:I

    :goto_0
    iput v1, v0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;->cVu:I

    .line 353
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVl:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    if-eqz p1, :cond_1

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVj:I

    goto :goto_1

    :cond_1
    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVk:I

    :goto_1
    iput v1, v0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;->cVv:I

    .line 354
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVl:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    if-eqz p1, :cond_2

    iget p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVi:F

    goto :goto_2

    :cond_2
    iget p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVh:F

    :goto_2
    iput p1, v0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;->cVt:F

    return-void
.end method


# virtual methods
.method public final isChecked()Z
    .locals 1

    .line 280
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVn:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 247
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 248
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVm:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->mRadius:F

    iput v1, v0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;->radius:F

    .line 249
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVm:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVl:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    iget v1, v1, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;->cVt:F

    iput v1, v0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;->cVt:F

    .line 250
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVm:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVk:I

    iput v1, v0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;->cVv:I

    .line 251
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVm:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVe:I

    iput v1, v0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;->cVu:I

    .line 253
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_1
    const v0, 0x3f19999a    # 0.6f

    :goto_0
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setAlpha(F)V

    .line 254
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVl:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVm:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;

    :goto_1
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->a(Landroid/graphics/Canvas;Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$b;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 187
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 188
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    const/high16 v3, -0x80000000

    if-eqz v0, :cond_0

    if-ne v0, v3, :cond_1

    .line 192
    :cond_0
    sget p1, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->DEFAULT_WIDTH:I

    invoke-static {p1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    :cond_1
    if-eqz v1, :cond_2

    if-ne v1, v3, :cond_3

    .line 196
    :cond_2
    sget p2, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->DEFAULT_HEIGHT:I

    invoke-static {p2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 198
    :cond_3
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 1

    .line 203
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 205
    iget p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->mShadowRadius:I

    iget p4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cUW:I

    add-int/2addr p3, p4

    int-to-float p3, p3

    int-to-float p2, p2

    const/high16 p4, 0x40000000    # 2.0f

    mul-float p4, p4, p3

    sub-float v0, p2, p4

    .line 207
    iput v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cIK:F

    int-to-float p1, p1

    sub-float p4, p1, p4

    .line 208
    iput p4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cIJ:F

    .line 210
    iget p4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cIK:F

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float p4, p4, v0

    iput p4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->mRadius:F

    .line 212
    iput p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cUY:F

    .line 213
    iput p3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cUZ:F

    sub-float/2addr p1, p3

    .line 214
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVa:F

    sub-float/2addr p2, p3

    .line 215
    iput p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVb:F

    .line 217
    iget p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cUY:F

    iget p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVa:F

    add-float/2addr p1, p2

    mul-float p1, p1, v0

    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVc:F

    .line 218
    iget p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cUZ:F

    iget p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVb:F

    add-float/2addr p1, p2

    mul-float p1, p1, v0

    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVd:F

    .line 220
    iget p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cUY:F

    iget p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->mRadius:F

    add-float/2addr p1, p2

    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVh:F

    .line 221
    iget p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVa:F

    iget p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->mRadius:F

    sub-float/2addr p1, p2

    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVi:F

    const/4 p1, 0x1

    .line 223
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVp:Z

    .line 224
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->isChecked()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setViewState(Z)V

    .line 225
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->postInvalidate()V

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 230
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 231
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    .line 236
    :pswitch_0
    iget-wide v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVq:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x12c

    cmp-long v4, v0, v2

    if-gtz v4, :cond_1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->isClickable()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 237
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->toggle()V

    const/4 p1, 0x1

    return p1

    .line 233
    :pswitch_1
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVq:J

    .line 242
    :cond_1
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final setChecked(Z)V
    .locals 1

    .line 271
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->isChecked()Z

    move-result v0

    if-ne p1, v0, :cond_0

    .line 272
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->postInvalidate()V

    return-void

    .line 275
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->toggle()V

    return-void
.end method

.method public setChecked(ZZ)V
    .locals 1

    .line 290
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->isChecked()Z

    move-result v0

    if-ne p1, v0, :cond_0

    .line 291
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->postInvalidate()V

    return-void

    .line 294
    :cond_0
    invoke-direct {p0, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->bH(Z)V

    return-void
.end method

.method public setEnableAnimate(Z)V
    .locals 0

    .line 376
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVo:Z

    return-void
.end method

.method public setOnCheckedChangeListener(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$a;)V
    .locals 0

    .line 380
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVr:Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton$a;

    return-void
.end method

.method public final setOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    return-void
.end method

.method public final setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    .locals 0

    return-void
.end method

.method public final setPadding(IIII)V
    .locals 0

    const/4 p1, 0x0

    .line 126
    invoke-super {p0, p1, p1, p1, p1}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method public setShadowEffect(Z)V
    .locals 1

    .line 368
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cUX:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 371
    :cond_0
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cUX:Z

    .line 372
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->postInvalidate()V

    return-void
.end method

.method public setSwitchBackgroundColor(II)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 391
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVf:I

    .line 392
    iput p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVe:I

    .line 393
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->isChecked()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setViewState(Z)V

    .line 394
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->postInvalidate()V

    return-void
.end method

.method public setSwitchButtonColor(II)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 384
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVj:I

    .line 385
    iput p2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVk:I

    .line 386
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->isChecked()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->setViewState(Z)V

    .line 387
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->postInvalidate()V

    return-void
.end method

.method public final toggle()V
    .locals 1

    .line 285
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->cVo:Z

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;->bH(Z)V

    return-void
.end method
