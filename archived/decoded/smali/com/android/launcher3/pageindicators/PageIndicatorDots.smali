.class public Lcom/android/launcher3/pageindicators/PageIndicatorDots;
.super Lcom/android/launcher3/pageindicators/PageIndicator;
.source "PageIndicatorDots.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/pageindicators/PageIndicatorDots$a;,
        Lcom/android/launcher3/pageindicators/PageIndicatorDots$b;
    }
.end annotation


# static fields
.field private static final ANIMATION_DURATION:J = 0x96L

.field private static final ENTER_ANIMATION_DURATION:I = 0x190

.field private static final TAG:Ljava/lang/String; = "PageIndicatorDots"

.field private static final agF:F = 0.5f

.field private static final agG:F = 0.1f

.field private static final agH:I = 0x12c

.field private static final agI:I = 0x96

.field private static final agJ:F = 4.9f

.field private static final agK:Landroid/graphics/RectF;

.field private static final agL:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Lcom/android/launcher3/pageindicators/PageIndicatorDots;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final agM:F

.field private final agN:I

.field private final agO:I

.field private agP:I

.field private agQ:Z

.field private agR:F

.field private agS:F

.field private agT:Landroid/animation/ObjectAnimator;

.field private agU:[F

.field private final mCirclePaint:Landroid/graphics/Paint;

.field private final mIsRtl:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 60
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agK:Landroid/graphics/RectF;

    .line 62
    new-instance v0, Lcom/android/launcher3/pageindicators/PageIndicatorDots$1;

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const-string v2, "current_position"

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/pageindicators/PageIndicatorDots$1;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agL:Landroid/util/Property;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 105
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 109
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    .line 113
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/pageindicators/PageIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 115
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->mCirclePaint:Landroid/graphics/Paint;

    .line 116
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->mCirclePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 119
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_0

    .line 120
    new-instance v0, Lcom/android/launcher3/pageindicators/PageIndicatorDots$b;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/android/launcher3/pageindicators/PageIndicatorDots$b;-><init>(Lcom/android/launcher3/pageindicators/PageIndicatorDots;Lcom/android/launcher3/pageindicators/PageIndicatorDots$1;)V

    invoke-virtual {p0, v0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 125
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/android/launcher3/ba$f;->white:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agN:I

    .line 126
    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/android/launcher3/ba$f;->contentBackgroundCustom:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agO:I

    .line 128
    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/bf;->b(Landroid/content/res/Resources;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->mIsRtl:Z

    .line 130
    sget-object v0, Lcom/android/launcher3/ba$s;->PageIndicatorDots:[I

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v0, p3, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 131
    sget p2, Lcom/android/launcher3/ba$s;->PageIndicatorDots_isShowFirst:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agQ:Z

    .line 132
    sget p2, Lcom/android/launcher3/ba$s;->PageIndicatorDots_indicatorSize:I

    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/android/launcher3/ba$g;->page_indicator_dot_size:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p3

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    const/high16 p3, 0x40000000    # 2.0f

    div-float/2addr p2, p3

    iput p2, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agM:F

    .line 133
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private U(F)V
    .locals 3

    .line 166
    iput p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agS:F

    .line 168
    iget p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agR:F

    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agS:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v0, 0x3dcccccd    # 0.1f

    cmpg-float p1, p1, v0

    if-gez p1, :cond_0

    .line 169
    iget p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agS:F

    iput p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agR:F

    .line 171
    :cond_0
    iget-boolean p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agD:Z

    if-nez p1, :cond_1

    .line 172
    sget-object p1, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agL:Landroid/util/Property;

    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agS:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/util/Property;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 175
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agT:Landroid/animation/ObjectAnimator;

    if-nez p1, :cond_3

    iget p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agR:F

    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agS:F

    invoke-static {p1, v0}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    if-eqz p1, :cond_3

    .line 176
    iget p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agR:F

    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agS:F

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_2

    iget p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agR:F

    sub-float/2addr p1, v1

    goto :goto_0

    :cond_2
    iget p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agR:F

    add-float/2addr p1, v1

    .line 178
    :goto_0
    sget-object v0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agL:Landroid/util/Property;

    const/4 v1, 0x1

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput p1, v1, v2

    invoke-static {p0, v0, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agT:Landroid/animation/ObjectAnimator;

    .line 179
    iget-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agT:Landroid/animation/ObjectAnimator;

    new-instance v0, Lcom/android/launcher3/pageindicators/PageIndicatorDots$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/launcher3/pageindicators/PageIndicatorDots$a;-><init>(Lcom/android/launcher3/pageindicators/PageIndicatorDots;Lcom/android/launcher3/pageindicators/PageIndicatorDots$1;)V

    invoke-virtual {p1, v0}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 180
    iget-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agT:Landroid/animation/ObjectAnimator;

    const-wide/16 v0, 0x96

    invoke-virtual {p1, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 181
    iget-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agT:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    :cond_3
    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/pageindicators/PageIndicatorDots;)F
    .locals 0

    .line 46
    iget p0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agR:F

    return p0
.end method

.method static synthetic a(Lcom/android/launcher3/pageindicators/PageIndicatorDots;F)F
    .locals 0

    .line 46
    iput p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agR:F

    return p1
.end method

.method static synthetic a(Lcom/android/launcher3/pageindicators/PageIndicatorDots;Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agT:Landroid/animation/ObjectAnimator;

    return-object p1
.end method

.method static synthetic a(Lcom/android/launcher3/pageindicators/PageIndicatorDots;[F)[F
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agU:[F

    return-object p1
.end method

.method static synthetic b(Lcom/android/launcher3/pageindicators/PageIndicatorDots;F)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->U(F)V

    return-void
.end method

.method static synthetic b(Lcom/android/launcher3/pageindicators/PageIndicatorDots;)[F
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agU:[F

    return-object p0
.end method

.method static synthetic c(Lcom/android/launcher3/pageindicators/PageIndicatorDots;)Landroid/graphics/RectF;
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->getActiveRect()Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method static synthetic d(Lcom/android/launcher3/pageindicators/PageIndicatorDots;)F
    .locals 0

    .line 46
    iget p0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agM:F

    return p0
.end method

.method static synthetic e(Lcom/android/launcher3/pageindicators/PageIndicatorDots;)F
    .locals 0

    .line 46
    iget p0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agS:F

    return p0
.end method

.method private getActiveRect()Landroid/graphics/RectF;
    .locals 10

    .line 299
    iget-boolean v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agQ:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agR:F

    sub-float/2addr v0, v1

    const/4 v2, 0x0

    cmpg-float v0, v0, v2

    if-gez v0, :cond_0

    .line 300
    sget-object v0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agK:Landroid/graphics/RectF;

    return-object v0

    .line 302
    :cond_0
    iget-boolean v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agQ:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agR:F

    float-to-int v0, v0

    :goto_0
    int-to-float v0, v0

    goto :goto_1

    :cond_1
    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agR:F

    float-to-int v0, v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 303
    :goto_1
    iget-boolean v2, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agQ:Z

    if-eqz v2, :cond_2

    iget v1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agR:F

    sub-float/2addr v1, v0

    goto :goto_2

    :cond_2
    iget v2, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agR:F

    sub-float/2addr v2, v0

    sub-float v1, v2, v1

    .line 305
    :goto_2
    iget v2, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agM:F

    const/high16 v3, 0x40000000    # 2.0f

    mul-float v2, v2, v3

    const/high16 v4, 0x40400000    # 3.0f

    .line 306
    iget v5, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agM:F

    mul-float v5, v5, v4

    .line 307
    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->getWidth()I

    move-result v4

    int-to-float v4, v4

    invoke-direct {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->getNumPages()I

    move-result v6

    int-to-float v6, v6

    mul-float v6, v6, v5

    sub-float/2addr v4, v6

    iget v6, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agM:F

    add-float/2addr v4, v6

    div-float/2addr v4, v3

    .line 309
    sget-object v6, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agK:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->getHeight()I

    move-result v7

    int-to-float v7, v7

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float v7, v7, v8

    iget v9, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agM:F

    sub-float/2addr v7, v9

    iput v7, v6, Landroid/graphics/RectF;->top:F

    .line 310
    sget-object v6, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agK:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->getHeight()I

    move-result v7

    int-to-float v7, v7

    mul-float v7, v7, v8

    iget v9, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agM:F

    add-float/2addr v7, v9

    iput v7, v6, Landroid/graphics/RectF;->bottom:F

    .line 311
    sget-object v6, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agK:Landroid/graphics/RectF;

    mul-float v0, v0, v5

    add-float/2addr v4, v0

    iput v4, v6, Landroid/graphics/RectF;->left:F

    .line 312
    sget-object v0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agK:Landroid/graphics/RectF;

    sget-object v4, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agK:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v2

    iput v4, v0, Landroid/graphics/RectF;->right:F

    cmpg-float v0, v1, v8

    if-gez v0, :cond_3

    .line 316
    sget-object v0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agK:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->right:F

    mul-float v1, v1, v5

    mul-float v1, v1, v3

    add-float/2addr v2, v1

    iput v2, v0, Landroid/graphics/RectF;->right:F

    goto :goto_3

    .line 319
    :cond_3
    sget-object v0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agK:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->right:F

    add-float/2addr v2, v5

    iput v2, v0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v1, v8

    .line 322
    sget-object v0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agK:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->left:F

    mul-float v1, v1, v5

    mul-float v1, v1, v3

    add-float/2addr v2, v1

    iput v2, v0, Landroid/graphics/RectF;->left:F

    .line 325
    :goto_3
    iget-boolean v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->mIsRtl:Z

    if-eqz v0, :cond_4

    .line 326
    sget-object v0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agK:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    .line 327
    sget-object v1, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agK:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sget-object v3, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agK:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v3

    iput v2, v1, Landroid/graphics/RectF;->right:F

    .line 328
    sget-object v1, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agK:Landroid/graphics/RectF;

    sget-object v2, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agK:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v2, v0

    iput v2, v1, Landroid/graphics/RectF;->left:F

    .line 330
    :cond_4
    sget-object v0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agK:Landroid/graphics/RectF;

    return-object v0
.end method

.method private getNumPages()I
    .locals 1

    .line 352
    iget-boolean v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agQ:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agE:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agE:I

    add-int/lit8 v0, v0, -0x1

    :goto_0
    return v0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 268
    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agM:F

    const/high16 v1, 0x40400000    # 3.0f

    mul-float v0, v0, v1

    .line 269
    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->getNumPages()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v0

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agM:F

    add-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 271
    iget v2, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agM:F

    add-float/2addr v1, v2

    .line 272
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    .line 274
    iget-object v3, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agU:[F

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    .line 276
    iget-boolean v3, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->mIsRtl:Z

    if-eqz v3, :cond_0

    .line 277
    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float v1, v3, v1

    neg-float v0, v0

    .line 280
    :cond_0
    :goto_0
    iget-object v3, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agU:[F

    array-length v3, v3

    if-ge v4, v3, :cond_4

    .line 281
    iget-object v3, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->mCirclePaint:Landroid/graphics/Paint;

    iget v5, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agP:I

    if-ne v4, v5, :cond_1

    iget v5, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agN:I

    goto :goto_1

    :cond_1
    iget v5, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agO:I

    :goto_1
    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 282
    iget v3, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agM:F

    iget-object v5, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agU:[F

    aget v5, v5, v4

    mul-float v3, v3, v5

    iget-object v5, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->mCirclePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-float/2addr v1, v0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 286
    :cond_2
    iget-object v3, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->mCirclePaint:Landroid/graphics/Paint;

    iget v5, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agO:I

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 287
    :goto_2
    invoke-direct {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->getNumPages()I

    move-result v3

    if-ge v4, v3, :cond_3

    .line 288
    iget v3, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agM:F

    iget-object v5, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->mCirclePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-float/2addr v1, v0

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 292
    :cond_3
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->mCirclePaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agN:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 293
    invoke-direct {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->getActiveRect()Landroid/graphics/RectF;

    move-result-object v0

    iget v1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agM:F

    iget v2, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agM:F

    iget-object v3, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->mCirclePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_4
    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 258
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    if-ne v0, v1, :cond_0

    .line 259
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->getNumPages()I

    move-result p1

    mul-int/lit8 p1, p1, 0x3

    add-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agM:F

    mul-float p1, p1, v0

    float-to-int p1, p1

    .line 260
    :goto_0
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    if-ne v0, v1, :cond_1

    .line 261
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    goto :goto_1

    :cond_1
    const/high16 p2, 0x40800000    # 4.0f

    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agM:F

    mul-float v0, v0, p2

    float-to-int p2, v0

    .line 262
    :goto_1
    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->setMeasuredDimension(II)V

    return-void
.end method

.method protected sb()V
    .locals 0

    .line 252
    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->requestLayout()V

    return-void
.end method

.method public sc()V
    .locals 2

    .line 186
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agT:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_0

    .line 187
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agT:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    const/4 v0, 0x0

    .line 188
    iput-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agT:Landroid/animation/ObjectAnimator;

    .line 190
    :cond_0
    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agP:I

    int-to-float v0, v0

    iput v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agS:F

    .line 191
    sget-object v0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agL:Landroid/util/Property;

    iget v1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agS:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Landroid/util/Property;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public sd()V
    .locals 1

    .line 199
    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agE:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agU:[F

    .line 200
    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->invalidate()V

    return-void
.end method

.method public se()V
    .locals 7

    .line 204
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agU:[F

    array-length v0, v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 206
    iput-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agU:[F

    .line 207
    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->invalidate()V

    return-void

    .line 211
    :cond_0
    new-instance v1, Landroid/view/animation/OvershootInterpolator;

    const v2, 0x409ccccd    # 4.9f

    invoke-direct {v1, v2}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 212
    new-instance v2, Landroid/animation/AnimatorSet;

    invoke-direct {v2}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_1

    const/4 v4, 0x2

    .line 214
    new-array v4, v4, [F

    fill-array-data v4, :array_0

    invoke-static {v4}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v4

    const-wide/16 v5, 0x190

    invoke-virtual {v4, v5, v6}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object v4

    .line 216
    new-instance v5, Lcom/android/launcher3/pageindicators/PageIndicatorDots$2;

    invoke-direct {v5, p0, v3}, Lcom/android/launcher3/pageindicators/PageIndicatorDots$2;-><init>(Lcom/android/launcher3/pageindicators/PageIndicatorDots;I)V

    invoke-virtual {v4, v5}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 223
    invoke-virtual {v4, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    mul-int/lit16 v5, v3, 0x96

    add-int/lit16 v5, v5, 0x12c

    int-to-long v5, v5

    .line 224
    invoke-virtual {v4, v5, v6}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    .line 225
    invoke-virtual {v2, v4}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 228
    :cond_1
    new-instance v0, Lcom/android/launcher3/pageindicators/PageIndicatorDots$3;

    invoke-direct {v0, p0}, Lcom/android/launcher3/pageindicators/PageIndicatorDots$3;-><init>(Lcom/android/launcher3/pageindicators/PageIndicatorDots;)V

    invoke-virtual {v2, v0}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 239
    invoke-virtual {v2}, Landroid/animation/AnimatorSet;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public setActiveMarker(I)V
    .locals 1

    .line 244
    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agP:I

    if-eq v0, p1, :cond_0

    .line 246
    iput p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agP:I

    :cond_0
    return-void
.end method

.method public setScroll(II)V
    .locals 5

    .line 139
    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agE:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_4

    .line 140
    iget-boolean v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->mIsRtl:Z

    if-eqz v0, :cond_0

    sub-int p1, p2, p1

    .line 143
    :cond_0
    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->agE:I

    sub-int/2addr v0, v1

    div-int/2addr p2, v0

    if-nez p2, :cond_1

    return-void

    .line 147
    :cond_1
    div-int v0, p1, p2

    mul-int v2, v0, p2

    add-int v3, v2, p2

    const v4, 0x3dcccccd    # 0.1f

    int-to-float p2, p2

    mul-float p2, p2, v4

    int-to-float p1, p1

    int-to-float v2, v2

    add-float/2addr v2, p2

    cmpg-float v2, p1, v2

    if-gez v2, :cond_2

    int-to-float p1, v0

    .line 154
    invoke-direct {p0, p1}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->U(F)V

    goto :goto_0

    :cond_2
    int-to-float v2, v3

    sub-float/2addr v2, p2

    cmpl-float p1, p1, v2

    if-lez p1, :cond_3

    add-int/2addr v0, v1

    int-to-float p1, v0

    .line 157
    invoke-direct {p0, p1}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->U(F)V

    goto :goto_0

    :cond_3
    int-to-float p1, v0

    const/high16 p2, 0x3f000000    # 0.5f

    add-float/2addr p1, p2

    .line 160
    invoke-direct {p0, p1}, Lcom/android/launcher3/pageindicators/PageIndicatorDots;->U(F)V

    :cond_4
    :goto_0
    return-void
.end method
