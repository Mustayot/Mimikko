.class public Lcom/mimikko/schedule/view/ClockView;
.super Landroid/view/View;
.source "ClockView.java"


# static fields
.field private static final dei:I = 0xea60

.field private static final dej:I = 0x168

.field private static final dek:I = 0x3c

.field private static final del:I = 0x78

.field private static final dem:I = 0x104

.field private static final den:I = 0x6

.field private static final deo:I = 0x3

.field private static final dep:I = -0x1

.field private static final deq:I = 0x2

.field private static final der:I = 0xe

.field private static final des:I = 0x1

.field private static final det:I = -0x1

.field private static final deu:I = 0x3c

.field private static final dev:Ljava/lang/String; = "00:00"

.field private static final dew:I = -0x10000

.field private static final dex:I = 0x6

.field private static final dey:[F

.field private static final dez:F = 1.75f


# instance fields
.field private deA:I

.field private deB:I

.field private deC:I

.field private deD:I

.field private deE:I

.field private deF:I

.field private deG:I

.field private deH:I

.field private deI:Landroid/graphics/RectF;

.field private deJ:Landroid/graphics/Path;

.field private deK:F

.field private deL:I

.field private deM:I

.field private deN:I

.field private deO:I

.field private deP:I

.field private deQ:I

.field private deR:I

.field private deS:I

.field private deT:Landroid/graphics/Rect;

.field private deU:Ljava/lang/String;

.field private deV:Landroid/graphics/Xfermode;

.field private deW:Landroid/animation/ValueAnimator;

.field private deX:F

.field private deY:F

.field private deZ:J

.field private ed:Ljava/util/Calendar;

.field private mPaint:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0xf

    .line 55
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lcom/mimikko/schedule/view/ClockView;->dey:[F

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f8ccccd    # 1.1f
        0x3f9ae148    # 1.21f
        0x3fa8f5c3    # 1.32f
        0x3fb9db23    # 1.452f
        0x3fc6872b    # 1.551f
        0x3fd762b7    # 1.6827f
        0x3fe00000    # 1.75f
        0x3fd762b7    # 1.6827f
        0x3fc6872b    # 1.551f
        0x3fb9db23    # 1.452f
        0x3fa8f5c3    # 1.32f
        0x3f9ae148    # 1.21f
        0x3f8ccccd    # 1.1f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 97
    invoke-direct {p0, p1, v0}, Lcom/mimikko/schedule/view/ClockView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 101
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/schedule/view/ClockView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 105
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 106
    sget-object p3, Lcom/mimikko/schedule/c$o;->ClockView:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 108
    sget p2, Lcom/mimikko/schedule/c$o;->ClockView_timeTextSize:I

    .line 109
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/ClockView;->getContext()Landroid/content/Context;

    move-result-object p3

    const/high16 v0, 0x42700000    # 60.0f

    invoke-static {p3, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p3

    .line 108
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/schedule/view/ClockView;->deR:I

    .line 111
    sget p2, Lcom/mimikko/schedule/c$o;->ClockView_timeTextSize:I

    const/4 p3, -0x1

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/schedule/view/ClockView;->deS:I

    .line 113
    sget p2, Lcom/mimikko/schedule/c$o;->ClockView_pointRadius:I

    .line 114
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/ClockView;->getContext()Landroid/content/Context;

    move-result-object p3

    const/high16 v0, 0x40c00000    # 6.0f

    invoke-static {p3, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p3

    .line 113
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/schedule/view/ClockView;->deL:I

    .line 119
    sget p2, Lcom/mimikko/schedule/c$o;->ClockView_pointColor:I

    .line 120
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p3

    invoke-virtual {p3}, Ldef/bja;->getSkinThemeColor()I

    move-result p3

    .line 119
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/schedule/view/ClockView;->deM:I

    .line 121
    sget p2, Lcom/mimikko/schedule/c$o;->ClockView_timeScaleWidth:I

    .line 122
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/ClockView;->getContext()Landroid/content/Context;

    move-result-object p3

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p3, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p3

    .line 121
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/schedule/view/ClockView;->deA:I

    .line 123
    sget p2, Lcom/mimikko/schedule/c$o;->ClockView_timeScaleHeight:I

    .line 124
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/ClockView;->getContext()Landroid/content/Context;

    move-result-object p3

    const/high16 v0, 0x41600000    # 14.0f

    invoke-static {p3, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p3

    .line 123
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/schedule/view/ClockView;->deB:I

    .line 125
    iget p2, p0, Lcom/mimikko/schedule/view/ClockView;->deB:I

    int-to-float p2, p2

    const/high16 p3, 0x3fe00000    # 1.75f

    mul-float p2, p2, p3

    float-to-int p2, p2

    iput p2, p0, Lcom/mimikko/schedule/view/ClockView;->deC:I

    .line 126
    sget p2, Lcom/mimikko/schedule/c$o;->ClockView_timeScaleColor:I

    .line 127
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/ClockView;->getContext()Landroid/content/Context;

    move-result-object p3

    const/high16 v0, -0x40800000    # -1.0f

    invoke-static {p3, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p3

    .line 126
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/schedule/view/ClockView;->deD:I

    .line 128
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 129
    invoke-direct {p0}, Lcom/mimikko/schedule/view/ClockView;->init()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/schedule/view/ClockView;F)F
    .locals 0

    .line 32
    iput p1, p0, Lcom/mimikko/schedule/view/ClockView;->deY:F

    return p1
.end method

.method static synthetic a(Lcom/mimikko/schedule/view/ClockView;J)J
    .locals 0

    .line 32
    iput-wide p1, p0, Lcom/mimikko/schedule/view/ClockView;->deZ:J

    return-wide p1
.end method

.method static synthetic a(Lcom/mimikko/schedule/view/ClockView;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/mimikko/schedule/view/ClockView;->deU:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic a(Lcom/mimikko/schedule/view/ClockView;)Ljava/util/Calendar;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/mimikko/schedule/view/ClockView;->ed:Ljava/util/Calendar;

    return-object p0
.end method

.method private a(Landroid/graphics/Point;FF)V
    .locals 8

    .line 171
    iget v0, p0, Lcom/mimikko/schedule/view/ClockView;->deH:I

    iget v1, p0, Lcom/mimikko/schedule/view/ClockView;->deB:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    .line 172
    iget v1, p0, Lcom/mimikko/schedule/view/ClockView;->deH:I

    int-to-float v1, v1

    iget v2, p0, Lcom/mimikko/schedule/view/ClockView;->deB:I

    int-to-float v2, v2

    mul-float v2, v2, p2

    add-float/2addr v1, v2

    .line 173
    iget p2, p0, Lcom/mimikko/schedule/view/ClockView;->deF:I

    float-to-double v2, v1

    float-to-double v4, p3

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v6

    double-to-int p3, v2

    add-int/2addr p2, p3

    iget p3, p0, Lcom/mimikko/schedule/view/ClockView;->deG:I

    iget v2, p0, Lcom/mimikko/schedule/view/ClockView;->deH:I

    sub-int/2addr p3, v2

    iget v2, p0, Lcom/mimikko/schedule/view/ClockView;->deB:I

    sub-int/2addr p3, v2

    neg-float v1, v1

    float-to-double v1, v1

    .line 175
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v1, v1, v3

    float-to-double v3, v0

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v1, v3

    double-to-int v0, v1

    add-int/2addr p3, v0

    .line 173
    invoke-virtual {p1, p2, p3}, Landroid/graphics/Point;->set(II)V

    return-void
.end method

.method private axl()V
    .locals 6

    .line 151
    new-instance v0, Landroid/graphics/Point;

    iget v1, p0, Lcom/mimikko/schedule/view/ClockView;->deF:I

    iget v2, p0, Lcom/mimikko/schedule/view/ClockView;->deG:I

    iget v3, p0, Lcom/mimikko/schedule/view/ClockView;->deH:I

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/mimikko/schedule/view/ClockView;->deB:I

    sub-int/2addr v2, v3

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    .line 152
    iget-object v1, p0, Lcom/mimikko/schedule/view/ClockView;->deJ:Landroid/graphics/Path;

    iget v2, v0, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    iget v3, v0, Landroid/graphics/Point;->y:I

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 155
    sget-object v1, Lcom/mimikko/schedule/view/ClockView;->dey:[F

    array-length v1, v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 157
    sget-object v3, Lcom/mimikko/schedule/view/ClockView;->dey:[F

    aget v3, v3, v2

    add-int/lit8 v2, v2, 0x1

    mul-int/lit8 v4, v2, 0x3

    int-to-double v4, v4

    .line 158
    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 157
    invoke-direct {p0, v0, v3, v4}, Lcom/mimikko/schedule/view/ClockView;->a(Landroid/graphics/Point;FF)V

    .line 159
    iget-object v3, p0, Lcom/mimikko/schedule/view/ClockView;->deJ:Landroid/graphics/Path;

    iget v4, v0, Landroid/graphics/Point;->x:I

    int-to-float v4, v4

    iget v5, v0, Landroid/graphics/Point;->y:I

    int-to-float v5, v5

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_0

    .line 163
    :cond_0
    iget v0, p0, Lcom/mimikko/schedule/view/ClockView;->deC:I

    iget v2, p0, Lcom/mimikko/schedule/view/ClockView;->deB:I

    sub-int/2addr v0, v2

    .line 164
    new-instance v2, Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/mimikko/schedule/view/ClockView;->deI:Landroid/graphics/RectF;

    invoke-direct {v2, v3}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    int-to-float v0, v0

    .line 165
    invoke-virtual {v2, v0, v0}, Landroid/graphics/RectF;->inset(FF)V

    .line 166
    iget-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deJ:Landroid/graphics/Path;

    mul-int/lit8 v3, v1, 0x3

    add-int/lit8 v3, v3, -0x5a

    int-to-float v3, v3

    rsub-int/lit8 v1, v1, 0x78

    mul-int/lit8 v1, v1, 0x3

    int-to-float v1, v1

    invoke-virtual {v0, v2, v3, v1}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FF)V

    return-void
.end method

.method private synthetic b(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 264
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/mimikko/schedule/view/ClockView;->deX:F

    .line 265
    iget p1, p0, Lcom/mimikko/schedule/view/ClockView;->deX:F

    iget v0, p0, Lcom/mimikko/schedule/view/ClockView;->deY:F

    add-float/2addr p1, v0

    iput p1, p0, Lcom/mimikko/schedule/view/ClockView;->deX:F

    .line 266
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/ClockView;->invalidate()V

    return-void
.end method

.method private init()V
    .locals 6

    .line 179
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deI:Landroid/graphics/RectF;

    .line 180
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deT:Landroid/graphics/Rect;

    .line 181
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->mPaint:Landroid/graphics/Paint;

    .line 182
    iget-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 183
    iget-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->mPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/mimikko/schedule/view/ClockView;->deR:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 184
    iget-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->mPaint:Landroid/graphics/Paint;

    const-string v2, "00:00"

    const-string v3, "00:00"

    .line 185
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, p0, Lcom/mimikko/schedule/view/ClockView;->deT:Landroid/graphics/Rect;

    const/4 v5, 0x0

    .line 184
    invoke-virtual {v0, v2, v5, v3, v4}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 186
    iget-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->mPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/mimikko/schedule/view/ClockView;->deA:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 187
    iget-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->mPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 188
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->DST_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    iput-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deV:Landroid/graphics/Xfermode;

    .line 189
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/ClockView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/mimikko/schedule/view/ClockView;->deE:I

    .line 190
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deJ:Landroid/graphics/Path;

    .line 191
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->ed:Ljava/util/Calendar;

    const-string v0, "%02d:%02d"

    const/4 v2, 0x2

    .line 192
    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/mimikko/schedule/view/ClockView;->ed:Ljava/util/Calendar;

    const/16 v4, 0xb

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    iget-object v3, p0, Lcom/mimikko/schedule/view/ClockView;->ed:Ljava/util/Calendar;

    const/16 v4, 0xc

    .line 193
    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v1

    .line 192
    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deU:Ljava/lang/String;

    return-void
.end method

.method public static synthetic lambda$CD503KPIsAqCgQbiuIJIIawFXtU(Lcom/mimikko/schedule/view/ClockView;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/view/ClockView;->b(Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method private s(Landroid/graphics/Canvas;)V
    .locals 7

    .line 249
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 250
    iget-wide v2, p0, Lcom/mimikko/schedule/view/ClockView;->deZ:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0xea60

    cmp-long v6, v2, v4

    if-ltz v6, :cond_0

    .line 251
    iput-wide v0, p0, Lcom/mimikko/schedule/view/ClockView;->deZ:J

    .line 252
    iget-object v2, p0, Lcom/mimikko/schedule/view/ClockView;->ed:Ljava/util/Calendar;

    invoke-virtual {v2, v0, v1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const-string v0, "%02d:%02d"

    const/4 v1, 0x2

    .line 253
    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/mimikko/schedule/view/ClockView;->ed:Ljava/util/Calendar;

    const/16 v4, 0xb

    .line 254
    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/mimikko/schedule/view/ClockView;->ed:Ljava/util/Calendar;

    const/16 v4, 0xc

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    .line 253
    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deU:Ljava/lang/String;

    .line 256
    :cond_0
    iget-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mimikko/schedule/view/ClockView;->deS:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 257
    iget-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deU:Ljava/lang/String;

    iget v1, p0, Lcom/mimikko/schedule/view/ClockView;->deP:I

    int-to-float v1, v1

    iget v2, p0, Lcom/mimikko/schedule/view/ClockView;->deQ:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/mimikko/schedule/view/ClockView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method public axm()V
    .locals 3

    .line 261
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/ClockView;->bh()V

    const/4 v0, 0x2

    .line 262
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deW:Landroid/animation/ValueAnimator;

    .line 263
    iget-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deW:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/mimikko/schedule/view/-$$Lambda$ClockView$CD503KPIsAqCgQbiuIJIIawFXtU;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/view/-$$Lambda$ClockView$CD503KPIsAqCgQbiuIJIIawFXtU;-><init>(Lcom/mimikko/schedule/view/ClockView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 268
    iget-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deW:Landroid/animation/ValueAnimator;

    const-wide/32 v1, 0xea60

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 269
    iget-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deW:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 270
    iget-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deW:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 271
    iget-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deW:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/mimikko/schedule/view/ClockView$1;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/view/ClockView$1;-><init>(Lcom/mimikko/schedule/view/ClockView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 303
    iget-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deW:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x43b40000    # 360.0f
    .end array-data
.end method

.method public bh()V
    .locals 1

    .line 307
    iget-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deW:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 308
    iget-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deW:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    .line 309
    iget-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deW:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllListeners()V

    .line 310
    iget-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deW:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    const/4 v0, 0x0

    .line 311
    iput-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deW:Landroid/animation/ValueAnimator;

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 214
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 216
    iget-object v0, p0, Lcom/mimikko/schedule/view/ClockView;->deI:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/mimikko/schedule/view/ClockView;->mPaint:Landroid/graphics/Paint;

    const/16 v2, 0x1f

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->saveLayer(Landroid/graphics/RectF;Landroid/graphics/Paint;I)I

    move-result v0

    .line 219
    iget-object v1, p0, Lcom/mimikko/schedule/view/ClockView;->mPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/mimikko/schedule/view/ClockView;->deD:I

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 220
    iget v1, p0, Lcom/mimikko/schedule/view/ClockView;->deE:I

    int-to-float v1, v1

    iget-object v3, p0, Lcom/mimikko/schedule/view/ClockView;->deI:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    add-float/2addr v1, v3

    .line 221
    iget v3, p0, Lcom/mimikko/schedule/view/ClockView;->deC:I

    int-to-float v3, v3

    add-float/2addr v3, v1

    const/4 v4, 0x0

    const/4 v10, 0x0

    :goto_0
    const/16 v4, 0x78

    if-ge v10, v4, :cond_0

    .line 223
    iget v4, p0, Lcom/mimikko/schedule/view/ClockView;->deF:I

    int-to-float v5, v4

    iget v4, p0, Lcom/mimikko/schedule/view/ClockView;->deF:I

    int-to-float v7, v4

    iget-object v9, p0, Lcom/mimikko/schedule/view/ClockView;->mPaint:Landroid/graphics/Paint;

    move-object v4, p1

    move v6, v1

    move v8, v3

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/high16 v4, 0x40400000    # 3.0f

    .line 225
    iget v5, p0, Lcom/mimikko/schedule/view/ClockView;->deF:I

    int-to-float v5, v5

    iget v6, p0, Lcom/mimikko/schedule/view/ClockView;->deG:I

    int-to-float v6, v6

    invoke-virtual {p1, v4, v5, v6}, Landroid/graphics/Canvas;->rotate(FFF)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 228
    :cond_0
    iget-object v1, p0, Lcom/mimikko/schedule/view/ClockView;->mPaint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/mimikko/schedule/view/ClockView;->deV:Landroid/graphics/Xfermode;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 229
    iget v1, p0, Lcom/mimikko/schedule/view/ClockView;->deX:F

    iget v3, p0, Lcom/mimikko/schedule/view/ClockView;->deK:F

    sub-float/2addr v1, v3

    iget v3, p0, Lcom/mimikko/schedule/view/ClockView;->deF:I

    int-to-float v3, v3

    iget v4, p0, Lcom/mimikko/schedule/view/ClockView;->deG:I

    int-to-float v4, v4

    invoke-virtual {p1, v1, v3, v4}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 231
    iget-object v1, p0, Lcom/mimikko/schedule/view/ClockView;->deI:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/mimikko/schedule/view/ClockView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v2}, Landroid/graphics/Canvas;->saveLayer(Landroid/graphics/RectF;Landroid/graphics/Paint;I)I

    move-result v1

    .line 232
    iget-object v2, p0, Lcom/mimikko/schedule/view/ClockView;->mPaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 233
    iget-object v2, p0, Lcom/mimikko/schedule/view/ClockView;->deI:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/mimikko/schedule/view/ClockView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 234
    iget-object v2, p0, Lcom/mimikko/schedule/view/ClockView;->mPaint:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/mimikko/schedule/view/ClockView;->deV:Landroid/graphics/Xfermode;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 235
    iget-object v2, p0, Lcom/mimikko/schedule/view/ClockView;->deJ:Landroid/graphics/Path;

    iget-object v4, p0, Lcom/mimikko/schedule/view/ClockView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 236
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 238
    iget-object v1, p0, Lcom/mimikko/schedule/view/ClockView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 240
    iget-object v1, p0, Lcom/mimikko/schedule/view/ClockView;->mPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/mimikko/schedule/view/ClockView;->deM:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 241
    iget v1, p0, Lcom/mimikko/schedule/view/ClockView;->deK:F

    iget v2, p0, Lcom/mimikko/schedule/view/ClockView;->deF:I

    int-to-float v2, v2

    iget v3, p0, Lcom/mimikko/schedule/view/ClockView;->deG:I

    int-to-float v3, v3

    invoke-virtual {p1, v1, v2, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 242
    iget v1, p0, Lcom/mimikko/schedule/view/ClockView;->deN:I

    int-to-float v1, v1

    iget v2, p0, Lcom/mimikko/schedule/view/ClockView;->deO:I

    int-to-float v2, v2

    iget v3, p0, Lcom/mimikko/schedule/view/ClockView;->deL:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/mimikko/schedule/view/ClockView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 244
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 245
    invoke-direct {p0, p1}, Lcom/mimikko/schedule/view/ClockView;->s(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 198
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 199
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    const/high16 v2, 0x43820000    # 260.0f

    const/high16 v3, 0x40000000    # 2.0f

    if-eq v0, v3, :cond_0

    .line 202
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/ClockView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    .line 201
    invoke-static {p1, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    :cond_0
    if-eq v1, v3, :cond_1

    .line 207
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/ClockView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p2

    .line 206
    invoke-static {p2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 209
    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/schedule/view/ClockView;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 2

    .line 134
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    if-le p1, p2, :cond_0

    move p3, p2

    goto :goto_0

    :cond_0
    move p3, p1

    .line 136
    :goto_0
    iget-object p4, p0, Lcom/mimikko/schedule/view/ClockView;->deI:Landroid/graphics/RectF;

    int-to-float v0, p3

    const/4 v1, 0x0

    invoke-virtual {p4, v1, v1, v0, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 137
    iget-object p4, p0, Lcom/mimikko/schedule/view/ClockView;->deI:Landroid/graphics/RectF;

    sub-int/2addr p1, p3

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    sub-int/2addr p2, p3

    div-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    invoke-virtual {p4, p1, p2}, Landroid/graphics/RectF;->offset(FF)V

    .line 138
    iget-object p1, p0, Lcom/mimikko/schedule/view/ClockView;->deI:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/mimikko/schedule/view/ClockView;->deF:I

    .line 139
    iget-object p1, p0, Lcom/mimikko/schedule/view/ClockView;->deI:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/mimikko/schedule/view/ClockView;->deG:I

    .line 140
    iget p1, p0, Lcom/mimikko/schedule/view/ClockView;->deF:I

    iget-object p2, p0, Lcom/mimikko/schedule/view/ClockView;->deT:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->left:I

    sub-int/2addr p1, p2

    iget-object p2, p0, Lcom/mimikko/schedule/view/ClockView;->deT:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    sub-int/2addr p1, p2

    iput p1, p0, Lcom/mimikko/schedule/view/ClockView;->deP:I

    .line 141
    iget p1, p0, Lcom/mimikko/schedule/view/ClockView;->deG:I

    iget-object p2, p0, Lcom/mimikko/schedule/view/ClockView;->deT:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->top:I

    sub-int/2addr p1, p2

    iget-object p2, p0, Lcom/mimikko/schedule/view/ClockView;->deT:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    sub-int/2addr p1, p2

    iput p1, p0, Lcom/mimikko/schedule/view/ClockView;->deQ:I

    .line 142
    iget p1, p0, Lcom/mimikko/schedule/view/ClockView;->deF:I

    iput p1, p0, Lcom/mimikko/schedule/view/ClockView;->deN:I

    .line 143
    iget-object p1, p0, Lcom/mimikko/schedule/view/ClockView;->deI:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->top:F

    iget p2, p0, Lcom/mimikko/schedule/view/ClockView;->deE:I

    int-to-float p2, p2

    add-float/2addr p1, p2

    iget p2, p0, Lcom/mimikko/schedule/view/ClockView;->deC:I

    int-to-float p2, p2

    add-float/2addr p1, p2

    iget p2, p0, Lcom/mimikko/schedule/view/ClockView;->deL:I

    mul-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    add-float/2addr p1, p2

    float-to-int p1, p1

    iput p1, p0, Lcom/mimikko/schedule/view/ClockView;->deO:I

    .line 145
    iget-object p1, p0, Lcom/mimikko/schedule/view/ClockView;->deI:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr p1, p2

    iget p3, p0, Lcom/mimikko/schedule/view/ClockView;->deC:I

    int-to-float p3, p3

    sub-float/2addr p1, p3

    float-to-int p1, p1

    iput p1, p0, Lcom/mimikko/schedule/view/ClockView;->deH:I

    .line 146
    invoke-direct {p0}, Lcom/mimikko/schedule/view/ClockView;->axl()V

    .line 147
    sget-object p1, Lcom/mimikko/schedule/view/ClockView;->dey:[F

    array-length p1, p1

    add-int/lit8 p1, p1, 0x1

    int-to-float p1, p1

    div-float/2addr p1, p2

    const/high16 p2, 0x40400000    # 3.0f

    mul-float p1, p1, p2

    iput p1, p0, Lcom/mimikko/schedule/view/ClockView;->deK:F

    return-void
.end method
