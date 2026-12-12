.class public Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;
.super Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;
.source "LevelLoadingRenderer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;
    }
.end annotation


# static fields
.field private static final LINEAR_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private static final MATERIAL_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private static final cIh:Landroid/view/animation/Interpolator;

.field private static final cIi:Landroid/view/animation/Interpolator;

.field private static final cIj:I = 0x5

.field private static final cIk:I = 0x168

.field private static final cIl:F = 288.0f

.field private static final cIm:F = 1080.0f

.field private static final cIn:[F

.field private static final cIo:F = 0.5f

.field private static final cIp:F = 1.0f

.field private static final cIq:F = 12.5f

.field private static final cIr:F = 2.5f

.field private static final cIs:[I


# instance fields
.field private cIA:F

.field private cIB:F

.field private cIt:[I

.field private cIu:[F

.field private cIv:F

.field private cIw:F

.field private cIx:F

.field private cIy:F

.field private cIz:F

.field private final mAnimatorListener:Landroid/animation/Animator$AnimatorListener;

.field private final mPaint:Landroid/graphics/Paint;

.field private mRotationCount:F

.field private mStrokeWidth:F

.field private final mTempBounds:Landroid/graphics/RectF;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 36
    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->LINEAR_INTERPOLATOR:Landroid/view/animation/Interpolator;

    .line 37
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/a;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/a;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->MATERIAL_INTERPOLATOR:Landroid/view/animation/Interpolator;

    .line 38
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIh:Landroid/view/animation/Interpolator;

    .line 39
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIi:Landroid/view/animation/Interpolator;

    const/4 v0, 0x3

    .line 47
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    sput-object v1, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIn:[F

    .line 55
    new-array v0, v0, [I

    const-string v1, "#55ffffff"

    .line 56
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    const-string v1, "#b1ffffff"

    .line 57
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    aput v1, v0, v2

    const-string v1, "#ffffffff"

    .line 58
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    aput v1, v0, v2

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIs:[I

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f600000    # 0.875f
        0x3f200000    # 0.625f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 100
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/d;-><init>(Landroid/content/Context;)V

    .line 61
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mPaint:Landroid/graphics/Paint;

    .line 62
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mTempBounds:Landroid/graphics/RectF;

    .line 64
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$1;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mAnimatorListener:Landroid/animation/Animator$AnimatorListener;

    .line 101
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->init(Landroid/content/Context;)V

    .line 102
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->arE()V

    .line 103
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mAnimatorListener:Landroid/animation/Animator$AnimatorListener;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->c(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method private F(FF)V
    .locals 2

    .line 212
    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr p1, p2

    .line 213
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIB:F

    sub-float/2addr p1, v0

    .line 214
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mStrokeWidth:F

    div-float/2addr v0, p2

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-float p2, v0

    cmpg-float v0, p1, p2

    if-gez v0, :cond_0

    move p1, p2

    .line 215
    :cond_0
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIv:F

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;F)F
    .locals 0

    .line 35
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIy:F

    return p1
.end method

.method private a(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)V
    .locals 2

    .line 236
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->b(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)I

    move-result v0

    if-lez v0, :cond_0

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->b(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)I

    move-result v0

    int-to-float v0, v0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIJ:F

    :goto_0
    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIJ:F

    .line 237
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->c(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)I

    move-result v0

    if-lez v0, :cond_1

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->c(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)I

    move-result v0

    int-to-float v0, v0

    goto :goto_1

    :cond_1
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIK:F

    :goto_1
    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIK:F

    .line 238
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->d(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)I

    move-result v0

    if-lez v0, :cond_2

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->d(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)I

    move-result v0

    int-to-float v0, v0

    goto :goto_2

    :cond_2
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mStrokeWidth:F

    :goto_2
    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mStrokeWidth:F

    .line 239
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->e(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)I

    move-result v0

    if-lez v0, :cond_3

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->e(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)I

    move-result v0

    int-to-float v0, v0

    goto :goto_3

    :cond_3
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIB:F

    :goto_3
    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIB:F

    .line 241
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->f(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)I

    move-result v0

    if-lez v0, :cond_4

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->f(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)I

    move-result v0

    int-to-long v0, v0

    goto :goto_4

    :cond_4
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mDuration:J

    :goto_4
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mDuration:J

    .line 243
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->g(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)[I

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->g(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)[I

    move-result-object p1

    goto :goto_5

    :cond_5
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIt:[I

    :goto_5
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIt:[I

    .line 245
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->arE()V

    .line 246
    iget p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIJ:F

    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIK:F

    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->F(FF)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->storeOriginals()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->a(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)V

    return-void
.end method

.method private arE()V
    .locals 2

    .line 115
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 116
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mStrokeWidth:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 117
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 118
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 120
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIJ:F

    float-to-int v0, v0

    int-to-float v0, v0

    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIK:F

    float-to-int v1, v1

    int-to-float v1, v1

    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->F(FF)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;)F
    .locals 0

    .line 35
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIx:F

    return p0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;F)F
    .locals 0

    .line 35
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mRotationCount:F

    return p1
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;)F
    .locals 0

    .line 35
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mRotationCount:F

    return p0
.end method

.method private init(Landroid/content/Context;)V
    .locals 1

    const/high16 v0, 0x40200000    # 2.5f

    .line 107
    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/e;->f(Landroid/content/Context;F)F

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mStrokeWidth:F

    const/high16 v0, 0x41480000    # 12.5f

    .line 108
    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/e;->f(Landroid/content/Context;F)F

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIB:F

    const/4 p1, 0x3

    .line 110
    new-array p1, p1, [F

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIu:[F

    .line 111
    sget-object p1, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIs:[I

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIt:[I

    return-void
.end method

.method private resetOriginals()V
    .locals 3

    const/4 v0, 0x0

    .line 224
    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIz:F

    .line 225
    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIA:F

    .line 227
    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIx:F

    .line 228
    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIy:F

    .line 230
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIu:[F

    const/4 v2, 0x0

    aput v0, v1, v2

    .line 231
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIu:[F

    const/4 v2, 0x1

    aput v0, v1, v2

    .line 232
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIu:[F

    const/4 v2, 0x2

    aput v0, v1, v2

    return-void
.end method

.method private storeOriginals()V
    .locals 1

    .line 219
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIx:F

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIz:F

    .line 220
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIx:F

    iput v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIA:F

    return-void
.end method


# virtual methods
.method protected bm(F)V
    .locals 11

    const/4 v0, 0x0

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x1

    const/high16 v3, 0x43900000    # 288.0f

    const/4 v4, 0x2

    cmpg-float v5, p1, v1

    if-gtz v5, :cond_0

    div-float v5, p1, v1

    .line 153
    iget v6, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIA:F

    sget-object v7, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->MATERIAL_INTERPOLATOR:Landroid/view/animation/Interpolator;

    invoke-interface {v7, v5}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v5

    mul-float v5, v5, v3

    add-float/2addr v6, v5

    iput v6, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIy:F

    .line 155
    iget v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIx:F

    iget v6, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIy:F

    sub-float/2addr v5, v6

    .line 156
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v6

    div-float/2addr v6, v3

    .line 158
    sget-object v7, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIi:Landroid/view/animation/Interpolator;

    invoke-interface {v7, v6}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v7

    sget-object v8, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->LINEAR_INTERPOLATOR:Landroid/view/animation/Interpolator;

    .line 159
    invoke-interface {v8, v6}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v8

    sub-float/2addr v7, v8

    .line 160
    sget-object v8, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIh:Landroid/view/animation/Interpolator;

    invoke-interface {v8, v6}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v8

    sget-object v9, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->LINEAR_INTERPOLATOR:Landroid/view/animation/Interpolator;

    .line 161
    invoke-interface {v9, v6}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v6

    sub-float/2addr v8, v6

    .line 163
    iget-object v6, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIu:[F

    neg-float v5, v5

    sget-object v9, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIn:[F

    aget v9, v9, v0

    mul-float v9, v9, v5

    const/high16 v10, 0x3f800000    # 1.0f

    add-float/2addr v7, v10

    mul-float v9, v9, v7

    aput v9, v6, v0

    .line 164
    iget-object v6, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIu:[F

    sget-object v7, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIn:[F

    aget v7, v7, v2

    mul-float v7, v7, v5

    mul-float v7, v7, v10

    aput v7, v6, v2

    .line 165
    iget-object v6, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIu:[F

    sget-object v7, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIn:[F

    aget v7, v7, v4

    mul-float v5, v5, v7

    add-float/2addr v8, v10

    mul-float v5, v5, v8

    aput v5, v6, v4

    :cond_0
    cmpl-float v5, p1, v1

    if-lez v5, :cond_3

    sub-float v5, p1, v1

    div-float/2addr v5, v1

    .line 172
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIz:F

    sget-object v6, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->MATERIAL_INTERPOLATOR:Landroid/view/animation/Interpolator;

    invoke-interface {v6, v5}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v5

    mul-float v5, v5, v3

    add-float/2addr v1, v5

    iput v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIx:F

    .line 174
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIx:F

    iget v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIy:F

    sub-float/2addr v1, v5

    .line 175
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v5

    div-float/2addr v5, v3

    .line 177
    sget-object v6, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIn:[F

    aget v6, v6, v2

    cmpl-float v6, v5, v6

    if-lez v6, :cond_1

    .line 178
    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIu:[F

    neg-float v1, v1

    aput v1, v5, v0

    .line 179
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIu:[F

    sget-object v1, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIn:[F

    aget v1, v1, v2

    mul-float v1, v1, v3

    aput v1, v0, v2

    .line 180
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIu:[F

    sget-object v1, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIn:[F

    aget v1, v1, v4

    mul-float v1, v1, v3

    aput v1, v0, v4

    goto :goto_0

    .line 181
    :cond_1
    sget-object v6, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIn:[F

    aget v6, v6, v4

    const/4 v7, 0x0

    cmpl-float v5, v5, v6

    if-lez v5, :cond_2

    .line 182
    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIu:[F

    aput v7, v5, v0

    .line 183
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIu:[F

    neg-float v1, v1

    aput v1, v0, v2

    .line 184
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIu:[F

    sget-object v1, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIn:[F

    aget v1, v1, v4

    mul-float v1, v1, v3

    aput v1, v0, v4

    goto :goto_0

    .line 186
    :cond_2
    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIu:[F

    aput v7, v3, v0

    .line 187
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIu:[F

    aput v7, v0, v2

    .line 188
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIu:[F

    neg-float v1, v1

    aput v1, v0, v4

    :cond_3
    :goto_0
    const/high16 v0, 0x43580000    # 216.0f

    mul-float p1, p1, v0

    const/high16 v0, 0x44870000    # 1080.0f

    .line 192
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mRotationCount:F

    const/high16 v2, 0x40a00000    # 5.0f

    div-float/2addr v1, v2

    mul-float v1, v1, v0

    add-float/2addr p1, v1

    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIw:F

    return-void
.end method

.method protected draw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 132
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 134
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mTempBounds:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mBounds:Landroid/graphics/Rect;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 135
    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mTempBounds:Landroid/graphics/RectF;

    iget v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIv:F

    iget v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIv:F

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->inset(FF)V

    .line 136
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIw:F

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mTempBounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mTempBounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    invoke-virtual {p1, v1, v2, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_1

    .line 139
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIu:[F

    aget v2, v2, v1

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-eqz v2, :cond_0

    .line 140
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mPaint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIt:[I

    aget v3, v3, v1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 141
    iget-object v5, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mTempBounds:Landroid/graphics/RectF;

    iget v6, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIx:F

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIu:[F

    aget v7, v2, v1

    const/4 v8, 0x0

    iget-object v9, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mPaint:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 145
    :cond_1
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method protected reset()V
    .locals 0

    .line 208
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->resetOriginals()V

    return-void
.end method

.method protected setAlpha(I)V
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setCircleColors(III)V
    .locals 2

    const/4 v0, 0x3

    .line 127
    new-array v0, v0, [I

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p2, v0, p1

    const/4 p1, 0x2

    aput p3, v0, p1

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->cIt:[I

    return-void
.end method

.method protected setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 203
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
