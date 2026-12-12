.class public Lcom/mimikko/schedule/view/shineview/ShineView;
.super Landroid/view/View;
.source "ShineView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/schedule/view/shineview/ShineView$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ShineView"

.field private static dfk:[I


# instance fields
.field private dfA:I

.field private dfB:I

.field private dfC:F

.field private dfD:Z

.field private dfE:Landroid/graphics/Paint;

.field private dfF:Landroid/graphics/Paint;

.field private dfG:F

.field private dfl:Lcom/mimikko/schedule/view/shineview/a;

.field private dfm:Landroid/animation/ValueAnimator;

.field private dfn:I

.field private dfo:I

.field private dfp:F

.field private dfq:F

.field private dfr:J

.field private dfs:J

.field private dft:F

.field private dfu:I

.field private dfv:I

.field private dfw:Z

.field private dfx:Z

.field private dfy:Landroid/graphics/RectF;

.field private dfz:I

.field private paint:Landroid/graphics/Paint;

.field private random:Ljava/util/Random;

.field private rectF:Landroid/graphics/RectF;

.field private value:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0xa

    .line 28
    new-array v0, v0, [I

    sput-object v0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfk:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 59
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 p1, 0xa

    .line 31
    iput p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfn:I

    .line 39
    sget-object p1, Lcom/mimikko/schedule/view/shineview/ShineView;->dfk:[I

    const/4 v0, 0x0

    aget p1, p1, v0

    iput p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfu:I

    .line 40
    sget-object p1, Lcom/mimikko/schedule/view/shineview/ShineView;->dfk:[I

    const/4 v1, 0x1

    aget p1, p1, v1

    iput p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfv:I

    .line 41
    iput-boolean v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfw:Z

    .line 42
    iput-boolean v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfx:Z

    .line 43
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->rectF:Landroid/graphics/RectF;

    .line 44
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfy:Landroid/graphics/RectF;

    .line 45
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->random:Ljava/util/Random;

    const/4 p1, 0x0

    .line 50
    iput p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfC:F

    .line 51
    iput-boolean v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfD:Z

    const p1, 0x3e4ccccd    # 0.2f

    .line 55
    iput p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfG:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/mimikko/schedule/view/shineview/ShineView$a;)V
    .locals 10

    .line 63
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 p1, 0xa

    .line 31
    iput p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfn:I

    .line 39
    sget-object p1, Lcom/mimikko/schedule/view/shineview/ShineView;->dfk:[I

    const/4 v0, 0x0

    aget p1, p1, v0

    iput p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfu:I

    .line 40
    sget-object p1, Lcom/mimikko/schedule/view/shineview/ShineView;->dfk:[I

    const/4 v1, 0x1

    aget p1, p1, v1

    iput p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfv:I

    .line 41
    iput-boolean v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfw:Z

    .line 42
    iput-boolean v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfx:Z

    .line 43
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->rectF:Landroid/graphics/RectF;

    .line 44
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfy:Landroid/graphics/RectF;

    .line 45
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->random:Ljava/util/Random;

    const/4 p1, 0x0

    .line 50
    iput p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfC:F

    .line 51
    iput-boolean v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfD:Z

    const p1, 0x3e4ccccd    # 0.2f

    .line 55
    iput p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfG:F

    .line 65
    invoke-direct {p0, p2}, Lcom/mimikko/schedule/view/shineview/ShineView;->a(Lcom/mimikko/schedule/view/shineview/ShineView$a;)V

    .line 67
    new-instance p1, Lcom/mimikko/schedule/view/shineview/a;

    iget-wide v3, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfr:J

    iget v5, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dft:F

    iget-wide v6, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfs:J

    const-wide/16 v8, 0x2

    div-long/2addr v6, v8

    move-object v2, p1

    invoke-direct/range {v2 .. v7}, Lcom/mimikko/schedule/view/shineview/a;-><init>(JFJ)V

    iput-object p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfl:Lcom/mimikko/schedule/view/shineview/a;

    const-wide/16 p1, 0x19

    .line 70
    invoke-static {p1, p2}, Landroid/animation/ValueAnimator;->setFrameDelay(J)V

    .line 72
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->paint:Landroid/graphics/Paint;

    .line 73
    iget-object v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->paint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfv:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 74
    iget-object v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 75
    iget-object v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 76
    iget-object v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 78
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfE:Landroid/graphics/Paint;

    .line 79
    iget-object v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfE:Landroid/graphics/Paint;

    iget v3, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfv:I

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 80
    iget-object v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfE:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 81
    iget-object v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfE:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 82
    iget-object v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfE:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 84
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfF:Landroid/graphics/Paint;

    .line 85
    iget-object v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfF:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfu:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 86
    iget-object v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfF:Landroid/graphics/Paint;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 87
    iget-object v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfF:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 88
    iget-object v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfF:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const/4 v0, 0x2

    .line 90
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfm:Landroid/animation/ValueAnimator;

    .line 91
    invoke-static {p1, p2}, Landroid/animation/ValueAnimator;->setFrameDelay(J)V

    .line 92
    iget-object p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfm:Landroid/animation/ValueAnimator;

    iget-wide v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfs:J

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 93
    iget-object p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfm:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/daasuu/ei/b;

    sget-object v0, Lcom/daasuu/ei/Ease;->QUART_OUT:Lcom/daasuu/ei/Ease;

    invoke-direct {p2, v0}, Lcom/daasuu/ei/b;-><init>(Lcom/daasuu/ei/Ease;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 94
    iget-object p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfm:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/mimikko/schedule/view/shineview/-$$Lambda$ShineView$jEJ-EB1iz2ifcx2ugn7AF0rcCCs;

    invoke-direct {p2, p0}, Lcom/mimikko/schedule/view/shineview/-$$Lambda$ShineView$jEJ-EB1iz2ifcx2ugn7AF0rcCCs;-><init>(Lcom/mimikko/schedule/view/shineview/ShineView;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 98
    iget-object p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfm:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/mimikko/schedule/view/shineview/ShineView$1;

    invoke-direct {p2, p0}, Lcom/mimikko/schedule/view/shineview/ShineView$1;-><init>(Lcom/mimikko/schedule/view/shineview/ShineView;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 120
    iget-object p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfl:Lcom/mimikko/schedule/view/shineview/a;

    new-instance p2, Lcom/mimikko/schedule/view/shineview/ShineView$2;

    invoke-direct {p2, p0}, Lcom/mimikko/schedule/view/shineview/ShineView$2;-><init>(Lcom/mimikko/schedule/view/shineview/ShineView;)V

    invoke-virtual {p1, p2}, Lcom/mimikko/schedule/view/shineview/a;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static synthetic a(Lcom/mimikko/schedule/view/shineview/ShineView;F)F
    .locals 0

    .line 26
    iput p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfC:F

    return p1
.end method

.method private a(Landroid/graphics/Paint;)Landroid/graphics/Paint;
    .locals 3

    .line 195
    iget-boolean v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfx:Z

    if-eqz v0, :cond_0

    .line 196
    sget-object v0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfk:[I

    iget-object v1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->random:Ljava/util/Random;

    iget v2, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfn:I

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    aget v0, v0, v1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    :cond_0
    return-object p1
.end method

.method private synthetic a(FIILandroid/animation/ValueAnimator;)V
    .locals 4

    .line 148
    invoke-virtual {p4}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Float;

    invoke-virtual {p4}, Ljava/lang/Float;->floatValue()F

    move-result p4

    iput p4, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->value:F

    .line 149
    iget-object p4, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->paint:Landroid/graphics/Paint;

    iget v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dft:F

    iget v1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->value:F

    sub-float/2addr v0, v1

    mul-float v0, v0, p1

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 150
    iget-object p4, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfF:Landroid/graphics/Paint;

    const/high16 v0, 0x40400000    # 3.0f

    div-float v0, p1, v0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float v0, v0, v1

    iget v1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dft:F

    iget v2, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->value:F

    sub-float/2addr v1, v2

    mul-float v0, v0, v1

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 152
    iget-object p4, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->rectF:Landroid/graphics/RectF;

    int-to-float p2, p2

    iget v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->value:F

    mul-float v0, v0, p1

    sub-float v0, p2, v0

    int-to-float p3, p3

    iget v1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->value:F

    mul-float v1, v1, p1

    sub-float v1, p3, v1

    iget v2, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->value:F

    mul-float v2, v2, p1

    add-float/2addr v2, p2

    iget v3, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->value:F

    mul-float v3, v3, p1

    add-float/2addr v3, p3

    invoke-virtual {p4, v0, v1, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 156
    iget-object p4, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfy:Landroid/graphics/RectF;

    iget v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfG:F

    add-float/2addr v0, p1

    iget v1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->value:F

    mul-float v0, v0, v1

    sub-float v0, p2, v0

    iget v1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfG:F

    add-float/2addr v1, p1

    iget v2, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->value:F

    mul-float v1, v1, v2

    sub-float v1, p3, v1

    iget v2, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfG:F

    add-float/2addr v2, p1

    iget v3, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->value:F

    mul-float v2, v2, v3

    add-float/2addr p2, v2

    iget v2, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfG:F

    add-float/2addr p1, v2

    iget v2, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->value:F

    mul-float p1, p1, v2

    add-float/2addr p3, p1

    invoke-virtual {p4, v0, v1, p2, p3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 160
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/shineview/ShineView;->invalidate()V

    return-void
.end method

.method private a(Lcom/mimikko/schedule/view/shineview/ShineView$a;)V
    .locals 2

    .line 202
    iget v0, p1, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfo:I

    iput v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfo:I

    .line 203
    iget v0, p1, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfI:F

    iput v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfq:F

    .line 204
    iget v0, p1, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfJ:F

    iput v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfp:F

    .line 205
    iget-boolean v0, p1, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfx:Z

    iput-boolean v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfx:Z

    .line 206
    iget-boolean v0, p1, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfw:Z

    iput-boolean v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfw:Z

    .line 207
    iget v0, p1, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dft:F

    iput v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dft:F

    .line 208
    iget-wide v0, p1, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfr:J

    iput-wide v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfr:J

    .line 209
    iget-wide v0, p1, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfs:J

    iput-wide v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfs:J

    .line 210
    iget v0, p1, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfu:I

    iput v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfu:I

    .line 211
    iget v0, p1, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfv:I

    iput v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfv:I

    .line 212
    iget v0, p1, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfB:I

    iput v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfB:I

    .line 213
    iget v0, p1, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfz:I

    iput v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfz:I

    .line 214
    iget p1, p1, Lcom/mimikko/schedule/view/shineview/ShineView$a;->dfA:I

    iput p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfA:I

    .line 215
    iget p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfu:I

    if-nez p1, :cond_0

    .line 216
    sget-object p1, Lcom/mimikko/schedule/view/shineview/ShineView;->dfk:[I

    const/4 v0, 0x6

    aget p1, p1, v0

    iput p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfu:I

    :cond_0
    return-void
.end method

.method static synthetic axn()[I
    .locals 1

    .line 26
    sget-object v0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfk:[I

    return-object v0
.end method

.method private synthetic c(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 95
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfC:F

    .line 96
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/shineview/ShineView;->invalidate()V

    return-void
.end method

.method public static synthetic lambda$U-oAO-8NVv-qaehNRyPiP_rvRFs(Lcom/mimikko/schedule/view/shineview/ShineView;FIILandroid/animation/ValueAnimator;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/schedule/view/shineview/ShineView;->a(FIILandroid/animation/ValueAnimator;)V

    return-void
.end method

.method public static synthetic lambda$jEJ-EB1iz2ifcx2ugn7AF0rcCCs(Lcom/mimikko/schedule/view/shineview/ShineView;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/view/shineview/ShineView;->c(Landroid/animation/ValueAnimator;)V

    return-void
.end method


# virtual methods
.method public a(IIF)V
    .locals 2

    .line 147
    iget-object v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfl:Lcom/mimikko/schedule/view/shineview/a;

    new-instance v1, Lcom/mimikko/schedule/view/shineview/-$$Lambda$ShineView$U-oAO-8NVv-qaehNRyPiP_rvRFs;

    invoke-direct {v1, p0, p3, p1, p2}, Lcom/mimikko/schedule/view/shineview/-$$Lambda$ShineView$U-oAO-8NVv-qaehNRyPiP_rvRFs;-><init>(Lcom/mimikko/schedule/view/shineview/ShineView;FII)V

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/view/shineview/a;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 162
    iget-object p3, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfl:Lcom/mimikko/schedule/view/shineview/a;

    invoke-virtual {p3, p0, p1, p2}, Lcom/mimikko/schedule/view/shineview/a;->a(Lcom/mimikko/schedule/view/shineview/ShineView;II)V

    .line 163
    iget-object p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfm:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    .line 168
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 169
    :goto_0
    iget v2, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfo:I

    const/high16 v3, 0x43b40000    # 360.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x1

    if-ge v1, v2, :cond_2

    .line 170
    iget-boolean v2, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfw:Z

    if-eqz v2, :cond_1

    .line 171
    iget-object v2, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->paint:Landroid/graphics/Paint;

    sget-object v6, Lcom/mimikko/schedule/view/shineview/ShineView;->dfk:[I

    iget v7, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfn:I

    div-int/lit8 v7, v7, 0x2

    sub-int/2addr v7, v1

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    iget v8, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfn:I

    if-lt v7, v8, :cond_0

    iget v7, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfn:I

    sub-int/2addr v7, v5

    goto :goto_1

    :cond_0
    iget v5, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfn:I

    div-int/lit8 v5, v5, 0x2

    sub-int/2addr v5, v1

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v7

    :goto_1
    aget v5, v6, v7

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 173
    :cond_1
    iget-object v7, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->rectF:Landroid/graphics/RectF;

    iget v2, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfo:I

    int-to-float v2, v2

    div-float/2addr v3, v2

    int-to-float v2, v1

    mul-float v3, v3, v2

    add-float/2addr v3, v4

    iget v2, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->value:F

    sub-float/2addr v2, v4

    iget v4, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfq:F

    mul-float v2, v2, v4

    add-float v8, v3, v2

    const v9, 0x3dcccccd    # 0.1f

    const/4 v10, 0x0

    iget-object v2, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->paint:Landroid/graphics/Paint;

    invoke-direct {p0, v2}, Lcom/mimikko/schedule/view/shineview/ShineView;->a(Landroid/graphics/Paint;)Landroid/graphics/Paint;

    move-result-object v11

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 176
    :cond_2
    :goto_2
    iget v1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfo:I

    if-ge v0, v1, :cond_5

    .line 177
    iget-boolean v1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfw:Z

    if-eqz v1, :cond_4

    .line 178
    iget-object v1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->paint:Landroid/graphics/Paint;

    sget-object v2, Lcom/mimikko/schedule/view/shineview/ShineView;->dfk:[I

    iget v6, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfn:I

    div-int/lit8 v6, v6, 0x2

    sub-int/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    iget v7, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfn:I

    if-lt v6, v7, :cond_3

    iget v6, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfn:I

    sub-int/2addr v6, v5

    goto :goto_3

    :cond_3
    iget v6, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfn:I

    div-int/lit8 v6, v6, 0x2

    sub-int/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    :goto_3
    aget v2, v2, v6

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 180
    :cond_4
    iget-object v7, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfy:Landroid/graphics/RectF;

    iget v1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfo:I

    int-to-float v1, v1

    div-float v1, v3, v1

    int-to-float v2, v0

    mul-float v1, v1, v2

    add-float/2addr v1, v4

    iget v2, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfp:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->value:F

    sub-float/2addr v2, v4

    iget v6, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfq:F

    mul-float v2, v2, v6

    add-float v8, v1, v2

    const v9, 0x3dcccccd    # 0.1f

    const/4 v10, 0x0

    iget-object v1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfF:Landroid/graphics/Paint;

    invoke-direct {p0, v1}, Lcom/mimikko/schedule/view/shineview/ShineView;->a(Landroid/graphics/Paint;)Landroid/graphics/Paint;

    move-result-object v11

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 182
    :cond_5
    iget v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfC:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_6

    .line 183
    iget-object v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfE:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfB:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget v2, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfC:F

    const/high16 v3, 0x3f000000    # 0.5f

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    sub-float/2addr v3, v2

    mul-float v1, v1, v3

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    goto :goto_4

    .line 185
    :cond_6
    iget-object v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfE:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 187
    :goto_4
    iget v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfz:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfA:I

    int-to-float v1, v1

    iget v2, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfB:I

    int-to-float v2, v2

    iget v3, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfC:F

    mul-float v2, v2, v3

    iget-object v3, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfE:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 188
    iget-object p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfl:Lcom/mimikko/schedule/view/shineview/a;

    if-eqz p1, :cond_7

    iget-boolean p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfD:Z

    if-nez p1, :cond_7

    .line 189
    iput-boolean v5, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfD:Z

    .line 190
    iget p1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfz:I

    iget v0, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfA:I

    iget v1, p0, Lcom/mimikko/schedule/view/shineview/ShineView;->dfB:I

    int-to-float v1, v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/mimikko/schedule/view/shineview/ShineView;->a(IIF)V

    :cond_7
    return-void
.end method
