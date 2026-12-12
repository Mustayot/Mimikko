.class public Lcom/android/launcher3/folder/f;
.super Ljava/lang/Object;
.source "PreviewBackground.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/folder/f$c;,
        Lcom/android/launcher3/folder/f$b;,
        Lcom/android/launcher3/folder/f$a;
    }
.end annotation


# static fields
.field private static final aaP:F = 1.2f

.field private static final aaQ:F = 1.5f

.field private static final aaR:I = 0x4d

.field private static final aaS:I = 0xe1

.field private static final aaT:I = 0x28

.field private static final aaX:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Lcom/android/launcher3/folder/f;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final aaY:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Lcom/android/launcher3/folder/f;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static aat:I = 0x1

.field private static final aau:Z = false

.field private static final aav:Z = false

.field private static final aaw:I = 0x64


# instance fields
.field private aaA:F

.field private aaB:I

.field private aaC:I

.field private aaD:I

.field private aaE:Landroid/view/View;

.field private aaF:Lcom/android/launcher3/folder/f$a;

.field aaG:I

.field aaH:I

.field aaI:I

.field aaJ:I

.field aaK:I

.field private aaL:Lcom/android/launcher3/CellLayout;

.field public aaM:I

.field public aaN:I

.field public aaO:Z

.field private aaU:Landroid/animation/ValueAnimator;

.field private aaV:Landroid/animation/ObjectAnimator;

.field private aaW:Landroid/animation/ObjectAnimator;

.field private final aax:Landroid/graphics/PorterDuffXfermode;

.field private final aay:Landroid/graphics/PorterDuffXfermode;

.field private aaz:Landroid/graphics/RadialGradient;

.field private final mPaint:Landroid/graphics/Paint;

.field private final mPath:Landroid/graphics/Path;

.field mScale:F

.field private final mShaderMatrix:Landroid/graphics/Matrix;

.field private mStrokeWidth:F

.field previewPadding:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 111
    new-instance v0, Lcom/android/launcher3/folder/f$1;

    const-class v1, Ljava/lang/Integer;

    const-string v2, "strokeAlpha"

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/folder/f$1;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Lcom/android/launcher3/folder/f;->aaX:Landroid/util/Property;

    .line 125
    new-instance v0, Lcom/android/launcher3/folder/f$2;

    const-class v1, Ljava/lang/Integer;

    const-string v2, "shadowAlpha"

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/folder/f$2;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Lcom/android/launcher3/folder/f;->aaY:Landroid/util/Property;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    iput-object v0, p0, Lcom/android/launcher3/folder/f;->aax:Landroid/graphics/PorterDuffXfermode;

    .line 65
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DST_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    iput-object v0, p0, Lcom/android/launcher3/folder/f;->aay:Landroid/graphics/PorterDuffXfermode;

    const/4 v0, 0x0

    .line 67
    iput-object v0, p0, Lcom/android/launcher3/folder/f;->aaz:Landroid/graphics/RadialGradient;

    .line 69
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/folder/f;->mShaderMatrix:Landroid/graphics/Matrix;

    .line 70
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/folder/f;->mPath:Landroid/graphics/Path;

    .line 72
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/launcher3/folder/f;->mPaint:Landroid/graphics/Paint;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 74
    iput v0, p0, Lcom/android/launcher3/folder/f;->mScale:F

    .line 75
    iput v0, p0, Lcom/android/launcher3/folder/f;->aaA:F

    const/16 v0, 0xe1

    .line 78
    iput v0, p0, Lcom/android/launcher3/folder/f;->aaC:I

    const/16 v0, 0xff

    .line 79
    iput v0, p0, Lcom/android/launcher3/folder/f;->aaD:I

    .line 96
    iput-boolean v1, p0, Lcom/android/launcher3/folder/f;->aaO:Z

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/folder/f;F)F
    .locals 0

    .line 53
    iput p1, p0, Lcom/android/launcher3/folder/f;->aaA:F

    return p1
.end method

.method static synthetic a(Lcom/android/launcher3/folder/f;I)I
    .locals 0

    .line 53
    iput p1, p0, Lcom/android/launcher3/folder/f;->aaC:I

    return p1
.end method

.method static synthetic a(Lcom/android/launcher3/folder/f;Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/android/launcher3/folder/f;->aaW:Landroid/animation/ObjectAnimator;

    return-object p1
.end method

.method static synthetic a(Lcom/android/launcher3/folder/f;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/android/launcher3/folder/f;->aaU:Landroid/animation/ValueAnimator;

    return-object p1
.end method

.method private a(FFLjava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 8

    .line 416
    iget v3, p0, Lcom/android/launcher3/folder/f;->mScale:F

    .line 419
    iget v5, p0, Lcom/android/launcher3/folder/f;->aaA:F

    .line 422
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->aaU:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 423
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->aaU:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    const/4 v0, 0x2

    .line 426
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Lcom/android/launcher3/ac;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/folder/f;->aaU:Landroid/animation/ValueAnimator;

    .line 428
    iget-object v6, p0, Lcom/android/launcher3/folder/f;->aaU:Landroid/animation/ValueAnimator;

    new-instance v7, Lcom/android/launcher3/folder/f$5;

    move-object v0, v7

    move-object v1, p0

    move v2, p1

    move v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/launcher3/folder/f$5;-><init>(Lcom/android/launcher3/folder/f;FFFF)V

    invoke-virtual {v6, v7}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 437
    iget-object p1, p0, Lcom/android/launcher3/folder/f;->aaU:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/android/launcher3/folder/f$6;

    invoke-direct {p2, p0, p3, p4}, Lcom/android/launcher3/folder/f$6;-><init>(Lcom/android/launcher3/folder/f;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 454
    iget-object p1, p0, Lcom/android/launcher3/folder/f;->aaU:Landroid/animation/ValueAnimator;

    const-wide/16 p2, 0x64

    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 455
    iget-object p1, p0, Lcom/android/launcher3/folder/f;->aaU:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private a(Landroid/graphics/Canvas;F)V
    .locals 2

    .line 362
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->aaF:Lcom/android/launcher3/folder/f$a;

    if-eqz v0, :cond_0

    .line 363
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->aaF:Lcom/android/launcher3/folder/f$a;

    iget-object v1, p0, Lcom/android/launcher3/folder/f;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1, v1, p2}, Lcom/android/launcher3/folder/f$a;->a(Landroid/graphics/Canvas;Landroid/graphics/Paint;F)V

    :cond_0
    return-void
.end method

.method private a(Lcom/android/launcher3/CellLayout;II)V
    .locals 1

    .line 389
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->aaL:Lcom/android/launcher3/CellLayout;

    if-eq v0, p1, :cond_0

    .line 390
    invoke-virtual {p1, p0}, Lcom/android/launcher3/CellLayout;->a(Lcom/android/launcher3/folder/f;)V

    .line 393
    :cond_0
    iput-object p1, p0, Lcom/android/launcher3/folder/f;->aaL:Lcom/android/launcher3/CellLayout;

    .line 394
    iput p2, p0, Lcom/android/launcher3/folder/f;->aaM:I

    .line 395
    iput p3, p0, Lcom/android/launcher3/folder/f;->aaN:I

    .line 397
    invoke-virtual {p0}, Lcom/android/launcher3/folder/f;->invalidate()V

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/folder/f;Lcom/android/launcher3/CellLayout;II)V
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/folder/f;->a(Lcom/android/launcher3/CellLayout;II)V

    return-void
.end method

.method static synthetic b(Lcom/android/launcher3/folder/f;I)I
    .locals 0

    .line 53
    iput p1, p0, Lcom/android/launcher3/folder/f;->aaD:I

    return p1
.end method

.method static synthetic b(Lcom/android/launcher3/folder/f;Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/android/launcher3/folder/f;->aaV:Landroid/animation/ObjectAnimator;

    return-object p1
.end method

.method static synthetic c(Lcom/android/launcher3/folder/f;)I
    .locals 0

    .line 53
    iget p0, p0, Lcom/android/launcher3/folder/f;->aaC:I

    return p0
.end method

.method static synthetic d(Lcom/android/launcher3/folder/f;)I
    .locals 0

    .line 53
    iget p0, p0, Lcom/android/launcher3/folder/f;->aaD:I

    return p0
.end method

.method static synthetic e(Lcom/android/launcher3/folder/f;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/android/launcher3/folder/f;->qJ()V

    return-void
.end method

.method private qJ()V
    .locals 1

    .line 401
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->aaL:Lcom/android/launcher3/CellLayout;

    if-eqz v0, :cond_0

    .line 402
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->aaL:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0, p0}, Lcom/android/launcher3/CellLayout;->b(Lcom/android/launcher3/folder/f;)V

    :cond_0
    const/4 v0, 0x0

    .line 405
    iput-object v0, p0, Lcom/android/launcher3/folder/f;->aaL:Lcom/android/launcher3/CellLayout;

    const/4 v0, 0x1

    .line 406
    iput-boolean v0, p0, Lcom/android/launcher3/folder/f;->aaO:Z

    .line 407
    invoke-virtual {p0}, Lcom/android/launcher3/folder/f;->invalidate()V

    return-void
.end method


# virtual methods
.method L(Landroid/view/View;)V
    .locals 0

    .line 242
    iput-object p1, p0, Lcom/android/launcher3/folder/f;->aaE:Landroid/view/View;

    .line 243
    invoke-virtual {p0}, Lcom/android/launcher3/folder/f;->invalidate()V

    return-void
.end method

.method public a(Lcom/android/launcher3/Launcher;Landroid/view/View;II)V
    .locals 2

    .line 141
    iput-object p2, p0, Lcom/android/launcher3/folder/f;->aaE:Landroid/view/View;

    const/4 p2, -0x1

    .line 143
    iput p2, p0, Lcom/android/launcher3/folder/f;->aaB:I

    .line 144
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->gT()Lcom/android/launcher3/k;

    move-result-object p2

    .line 145
    iget v0, p2, Lcom/android/launcher3/k;->vG:I

    .line 146
    iget v1, p2, Lcom/android/launcher3/k;->vH:I

    iput v1, p0, Lcom/android/launcher3/folder/f;->previewPadding:I

    .line 147
    iget v1, p2, Lcom/android/launcher3/k;->vI:I

    iput v1, p0, Lcom/android/launcher3/folder/f;->aaI:I

    .line 149
    iput v0, p0, Lcom/android/launcher3/folder/f;->aaH:I

    .line 150
    iput p3, p0, Lcom/android/launcher3/folder/f;->aaG:I

    .line 152
    iget v0, p0, Lcom/android/launcher3/folder/f;->aaH:I

    sub-int/2addr p3, v0

    div-int/lit8 p3, p3, 0x2

    iput p3, p0, Lcom/android/launcher3/folder/f;->aaJ:I

    .line 153
    iget p2, p2, Lcom/android/launcher3/k;->vF:I

    add-int/2addr p2, p4

    iput p2, p0, Lcom/android/launcher3/folder/f;->aaK:I

    .line 156
    invoke-virtual {p1}, Lcom/android/launcher3/Launcher;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    iput p2, p0, Lcom/android/launcher3/folder/f;->mStrokeWidth:F

    .line 158
    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/f;->aA(Landroid/content/Context;)V

    .line 170
    invoke-virtual {p0}, Lcom/android/launcher3/folder/f;->invalidate()V

    return-void
.end method

.method public aA(Landroid/content/Context;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "settings_key_folder_icon_type"

    .line 174
    sget v1, Lcom/android/launcher3/folder/f;->aat:I

    invoke-static {p1, v0, v1}, Lcom/mimikko/common/utils/h;->d(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 177
    new-instance v1, Lcom/android/launcher3/folder/f$c;

    invoke-direct {v1, p1, p0}, Lcom/android/launcher3/folder/f$c;-><init>(Landroid/content/Context;Lcom/android/launcher3/folder/f;)V

    iput-object v1, p0, Lcom/android/launcher3/folder/f;->aaF:Lcom/android/launcher3/folder/f$a;

    goto :goto_0

    .line 179
    :cond_0
    new-instance v1, Lcom/android/launcher3/folder/f$b;

    invoke-direct {v1, p1, p0}, Lcom/android/launcher3/folder/f$b;-><init>(Landroid/content/Context;Lcom/android/launcher3/folder/f;)V

    iput-object v1, p0, Lcom/android/launcher3/folder/f;->aaF:Lcom/android/launcher3/folder/f$a;

    .line 181
    :goto_0
    sget p1, Lcom/android/launcher3/folder/f;->aat:I

    if-eq v0, p1, :cond_1

    .line 182
    sput v0, Lcom/android/launcher3/folder/f;->aat:I

    :cond_1
    return-void
.end method

.method public b(Lcom/android/launcher3/CellLayout;II)V
    .locals 1

    .line 459
    new-instance v0, Lcom/android/launcher3/folder/f$7;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/launcher3/folder/f$7;-><init>(Lcom/android/launcher3/folder/f;Lcom/android/launcher3/CellLayout;II)V

    const p1, 0x3f99999a    # 1.2f

    const/high16 p2, 0x3fc00000    # 1.5f

    const/4 p3, 0x0

    .line 465
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/android/launcher3/folder/f;->a(FFLjava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method

.method public drawBackground(Landroid/graphics/Canvas;)V
    .locals 2

    .line 252
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 253
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/android/launcher3/folder/f;->qF()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v0, 0x0

    .line 255
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/folder/f;->a(Landroid/graphics/Canvas;F)V

    .line 257
    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/f;->drawShadow(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public drawShadow(Landroid/graphics/Canvas;)V
    .locals 0
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongConstant"
        }
    .end annotation

    .line 262
    iget-object p1, p0, Lcom/android/launcher3/folder/f;->aaz:Landroid/graphics/RadialGradient;

    return-void
.end method

.method getRadius()I
    .locals 1

    .line 192
    iget v0, p0, Lcom/android/launcher3/folder/f;->aaH:I

    div-int/lit8 v0, v0, 0x2

    return v0
.end method

.method public getStrokeWidth()F
    .locals 1

    .line 496
    iget v0, p0, Lcom/android/launcher3/folder/f;->mStrokeWidth:F

    return v0
.end method

.method public h(Landroid/graphics/Canvas;)V
    .locals 0

    return-void
.end method

.method public i(Landroid/graphics/Canvas;)V
    .locals 4

    .line 351
    iget v0, p0, Lcom/android/launcher3/folder/f;->mScale:F

    const/high16 v1, 0x3f000000    # 0.5f

    .line 352
    iput v1, p0, Lcom/android/launcher3/folder/f;->mScale:F

    .line 354
    iget-object v1, p0, Lcom/android/launcher3/folder/f;->mPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 355
    iget-object v1, p0, Lcom/android/launcher3/folder/f;->mPaint:Landroid/graphics/Paint;

    const/16 v2, 0xf5

    const/16 v3, 0xa0

    invoke-static {v3, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v1, 0x0

    .line 356
    invoke-direct {p0, p1, v1}, Lcom/android/launcher3/folder/f;->a(Landroid/graphics/Canvas;F)V

    .line 358
    iput v0, p0, Lcom/android/launcher3/folder/f;->mScale:F

    return-void
.end method

.method invalidate()V
    .locals 1

    .line 232
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->aaE:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 233
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->aaE:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 236
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->aaL:Lcom/android/launcher3/CellLayout;

    if-eqz v0, :cond_1

    .line 237
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->aaL:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0}, Lcom/android/launcher3/CellLayout;->invalidate()V

    :cond_1
    return-void
.end method

.method j(Landroid/graphics/Canvas;)V
    .locals 2

    .line 377
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->mPaint:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 378
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 379
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->mPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/android/launcher3/folder/f;->aax:Landroid/graphics/PorterDuffXfermode;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 381
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->aaF:Lcom/android/launcher3/folder/f$a;

    if-eqz v0, :cond_0

    .line 382
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->aaF:Lcom/android/launcher3/folder/f$a;

    iget-object v1, p0, Lcom/android/launcher3/folder/f;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1, v1}, Lcom/android/launcher3/folder/f$a;->a(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 384
    :cond_0
    iget-object p1, p0, Lcom/android/launcher3/folder/f;->mPaint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 385
    iget-object p1, p0, Lcom/android/launcher3/folder/f;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method

.method qA()I
    .locals 1

    .line 208
    iget v0, p0, Lcom/android/launcher3/folder/f;->aaJ:I

    return v0
.end method

.method qB()I
    .locals 1

    .line 212
    iget v0, p0, Lcom/android/launcher3/folder/f;->aaK:I

    return v0
.end method

.method qC()I
    .locals 1

    .line 216
    iget v0, p0, Lcom/android/launcher3/folder/f;->previewPadding:I

    return v0
.end method

.method public qD()Z
    .locals 1

    .line 220
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->aaF:Lcom/android/launcher3/folder/f$a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/launcher3/folder/f;->aaF:Lcom/android/launcher3/folder/f$a;

    invoke-virtual {v0}, Lcom/android/launcher3/folder/f$a;->qN()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/android/launcher3/folder/f;->aaO:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method qE()F
    .locals 2

    .line 228
    iget v0, p0, Lcom/android/launcher3/folder/f;->mScale:F

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    const v1, 0x3e4cccd0    # 0.20000005f

    div-float/2addr v0, v1

    return v0
.end method

.method public qF()I
    .locals 2

    .line 247
    iget v0, p0, Lcom/android/launcher3/folder/f;->aaA:F

    const/high16 v1, 0x429a0000    # 77.0f

    mul-float v0, v0, v1

    const/high16 v1, 0x43610000    # 225.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    float-to-int v0, v0

    .line 248
    iget v1, p0, Lcom/android/launcher3/folder/f;->aaB:I

    invoke-static {v1, v0}, Landroid/support/v4/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v0

    return v0
.end method

.method public qG()V
    .locals 0

    return-void
.end method

.method public qH()V
    .locals 0

    return-void
.end method

.method public qI()Landroid/graphics/Path;
    .locals 2

    .line 368
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->mPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 369
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->aaF:Lcom/android/launcher3/folder/f$a;

    if-eqz v0, :cond_0

    .line 370
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->aaF:Lcom/android/launcher3/folder/f$a;

    iget-object v1, p0, Lcom/android/launcher3/folder/f;->mPath:Landroid/graphics/Path;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/folder/f$a;->a(Landroid/graphics/Path;)V

    .line 372
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->mPath:Landroid/graphics/Path;

    return-object v0
.end method

.method qK()Z
    .locals 1

    .line 411
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->aaL:Lcom/android/launcher3/CellLayout;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public qL()V
    .locals 4

    .line 472
    iget-object v0, p0, Lcom/android/launcher3/folder/f;->aaL:Lcom/android/launcher3/CellLayout;

    .line 473
    iget v1, p0, Lcom/android/launcher3/folder/f;->aaM:I

    .line 474
    iget v2, p0, Lcom/android/launcher3/folder/f;->aaN:I

    .line 476
    new-instance v3, Lcom/android/launcher3/folder/f$8;

    invoke-direct {v3, p0, v0, v1, v2}, Lcom/android/launcher3/folder/f$8;-><init>(Lcom/android/launcher3/folder/f;Lcom/android/launcher3/CellLayout;II)V

    .line 482
    new-instance v0, Lcom/android/launcher3/folder/f$9;

    invoke-direct {v0, p0}, Lcom/android/launcher3/folder/f$9;-><init>(Lcom/android/launcher3/folder/f;)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 488
    invoke-direct {p0, v1, v1, v3, v0}, Lcom/android/launcher3/folder/f;->a(FFLjava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method

.method public qM()I
    .locals 2

    .line 492
    iget v0, p0, Lcom/android/launcher3/folder/f;->aaA:F

    const/high16 v1, 0x429a0000    # 77.0f

    mul-float v0, v0, v1

    const/high16 v1, 0x43610000    # 225.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method qw()I
    .locals 2

    .line 187
    iget v0, p0, Lcom/android/launcher3/folder/f;->mScale:F

    iget-object v1, p0, Lcom/android/launcher3/folder/f;->aaF:Lcom/android/launcher3/folder/f$a;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/android/launcher3/folder/f;->aaF:Lcom/android/launcher3/folder/f$a;

    .line 188
    invoke-virtual {v1}, Lcom/android/launcher3/folder/f$a;->getCornerRadius()I

    move-result v1

    int-to-float v1, v1

    goto :goto_0

    :cond_0
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_0
    mul-float v0, v0, v1

    float-to-int v0, v0

    return v0
.end method

.method qx()I
    .locals 2

    .line 196
    iget v0, p0, Lcom/android/launcher3/folder/f;->mScale:F

    invoke-virtual {p0}, Lcom/android/launcher3/folder/f;->getRadius()I

    move-result v1

    int-to-float v1, v1

    mul-float v0, v0, v1

    float-to-int v0, v0

    return v0
.end method

.method qy()I
    .locals 3

    .line 200
    iget v0, p0, Lcom/android/launcher3/folder/f;->aaJ:I

    invoke-virtual {p0}, Lcom/android/launcher3/folder/f;->qx()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/launcher3/folder/f;->getRadius()I

    move-result v2

    sub-int/2addr v1, v2

    sub-int/2addr v0, v1

    return v0
.end method

.method qz()I
    .locals 3

    .line 204
    iget v0, p0, Lcom/android/launcher3/folder/f;->aaK:I

    invoke-virtual {p0}, Lcom/android/launcher3/folder/f;->qx()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/launcher3/folder/f;->getRadius()I

    move-result v2

    sub-int/2addr v1, v2

    sub-int/2addr v0, v1

    return v0
.end method
