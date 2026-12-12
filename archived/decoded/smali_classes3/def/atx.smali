.class public Ldef/atx;
.super Landroid/text/style/ReplacementSpan;
.source "IconTextSpan.java"


# instance fields
.field private RT:Landroid/graphics/Paint;

.field private aaB:I

.field private bLG:F

.field private bLH:F

.field private bLI:F

.field private bLJ:F

.field private bLK:F

.field private bLL:Landroid/graphics/Paint;

.field private mContext:Landroid/content/Context;

.field private mRadius:F

.field private mTempRectF:Landroid/graphics/RectF;

.field private mText:Ljava/lang/String;

.field private mTextColor:I


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/lang/String;)V
    .locals 1
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 39
    invoke-direct {p0}, Landroid/text/style/ReplacementSpan;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput v0, p0, Ldef/atx;->bLK:F

    .line 37
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldef/atx;->mTempRectF:Landroid/graphics/RectF;

    .line 40
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 44
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Ldef/atx;->b(Landroid/content/Context;ILjava/lang/String;)V

    .line 46
    invoke-direct {p0, p3}, Ldef/atx;->eD(Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Ldef/atx;->bLH:F

    .line 48
    invoke-direct {p0}, Ldef/atx;->XP()V

    return-void
.end method

.method private XP()V
    .locals 4

    .line 56
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Ldef/atx;->bLL:Landroid/graphics/Paint;

    .line 57
    iget-object v0, p0, Ldef/atx;->bLL:Landroid/graphics/Paint;

    iget v1, p0, Ldef/atx;->aaB:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 58
    iget-object v0, p0, Ldef/atx;->bLL:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 59
    iget-object v0, p0, Ldef/atx;->bLL:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 60
    iget-object v0, p0, Ldef/atx;->bLL:Landroid/graphics/Paint;

    iget-object v2, p0, Ldef/atx;->mContext:Landroid/content/Context;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 63
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    iput-object v0, p0, Ldef/atx;->RT:Landroid/graphics/Paint;

    .line 64
    iget-object v0, p0, Ldef/atx;->RT:Landroid/graphics/Paint;

    iget v2, p0, Ldef/atx;->mTextColor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 65
    iget-object v0, p0, Ldef/atx;->RT:Landroid/graphics/Paint;

    iget v2, p0, Ldef/atx;->bLJ:F

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 66
    iget-object v0, p0, Ldef/atx;->RT:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 67
    iget-object v0, p0, Ldef/atx;->RT:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method private b(Landroid/content/Context;ILjava/lang/String;)V
    .locals 0

    .line 76
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Ldef/atx;->mContext:Landroid/content/Context;

    .line 77
    iput p2, p0, Ldef/atx;->aaB:I

    .line 78
    iput-object p3, p0, Ldef/atx;->mText:Ljava/lang/String;

    .line 79
    iget-object p1, p0, Ldef/atx;->mContext:Landroid/content/Context;

    const/high16 p2, 0x41500000    # 13.0f

    invoke-static {p1, p2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Ldef/atx;->bLG:F

    .line 80
    iget-object p1, p0, Ldef/atx;->mContext:Landroid/content/Context;

    const/high16 p2, 0x40800000    # 4.0f

    invoke-static {p1, p2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Ldef/atx;->bLI:F

    .line 81
    iget-object p1, p0, Ldef/atx;->mContext:Landroid/content/Context;

    invoke-static {p1, p2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Ldef/atx;->mRadius:F

    .line 82
    iget-object p1, p0, Ldef/atx;->mContext:Landroid/content/Context;

    const/high16 p2, 0x41200000    # 10.0f

    invoke-static {p1, p2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Ldef/atx;->bLJ:F

    .line 83
    iget p1, p0, Ldef/atx;->aaB:I

    iput p1, p0, Ldef/atx;->mTextColor:I

    return-void
.end method

.method private eD(Ljava/lang/String;)F
    .locals 4

    .line 92
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    .line 94
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 95
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    .line 96
    iget v2, p0, Ldef/atx;->bLJ:F

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const/4 v2, 0x0

    .line 97
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v1, p1, v2, v3, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 98
    iget-object p1, p0, Ldef/atx;->mContext:Landroid/content/Context;

    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {p1, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    .line 99
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float p1, p1, v1

    add-float/2addr v0, p1

    .line 100
    iget p1, p0, Ldef/atx;->bLK:F

    cmpl-float p1, v0, p1

    if-lez p1, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Ldef/atx;->bLK:F

    :goto_0
    return v0

    .line 103
    :cond_1
    iget p1, p0, Ldef/atx;->bLG:F

    return p1
.end method


# virtual methods
.method public aB(F)V
    .locals 0

    .line 121
    iput p1, p0, Ldef/atx;->bLK:F

    .line 123
    iget-object p1, p0, Ldef/atx;->mText:Ljava/lang/String;

    invoke-direct {p0, p1}, Ldef/atx;->eD(Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Ldef/atx;->bLH:F

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIFIIILandroid/graphics/Paint;)V
    .locals 0
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 149
    invoke-virtual {p9}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p2

    .line 151
    iget p3, p2, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget p4, p2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr p3, p4

    int-to-float p4, p7

    .line 153
    iget p6, p0, Ldef/atx;->bLG:F

    sub-float/2addr p3, p6

    const/high16 p6, 0x40000000    # 2.0f

    div-float/2addr p3, p6

    add-float/2addr p4, p3

    iget p2, p2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    add-float/2addr p4, p2

    .line 156
    iget-object p2, p0, Ldef/atx;->bLL:Landroid/graphics/Paint;

    invoke-virtual {p2}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result p2

    div-float/2addr p2, p6

    .line 158
    iget-object p3, p0, Ldef/atx;->mTempRectF:Landroid/graphics/RectF;

    iget p7, p0, Ldef/atx;->bLH:F

    add-float/2addr p7, p5

    iget p8, p0, Ldef/atx;->bLG:F

    add-float/2addr p8, p4

    invoke-virtual {p3, p5, p4, p7, p8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 159
    iget-object p3, p0, Ldef/atx;->mTempRectF:Landroid/graphics/RectF;

    invoke-virtual {p3, p2, p2}, Landroid/graphics/RectF;->offset(FF)V

    .line 160
    iget-object p2, p0, Ldef/atx;->mTempRectF:Landroid/graphics/RectF;

    iget p3, p0, Ldef/atx;->mRadius:F

    iget p7, p0, Ldef/atx;->mRadius:F

    iget-object p8, p0, Ldef/atx;->bLL:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p7, p8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 163
    iget-object p2, p0, Ldef/atx;->RT:Landroid/graphics/Paint;

    invoke-virtual {p2}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p2

    .line 164
    iget p3, p2, Landroid/graphics/Paint$FontMetrics;->bottom:F

    iget p7, p2, Landroid/graphics/Paint$FontMetrics;->top:F

    sub-float/2addr p3, p7

    .line 165
    iget-object p7, p0, Ldef/atx;->mText:Ljava/lang/String;

    iget p8, p0, Ldef/atx;->bLH:F

    div-float/2addr p8, p6

    add-float/2addr p5, p8

    iget p8, p0, Ldef/atx;->bLG:F

    sub-float/2addr p8, p3

    div-float/2addr p8, p6

    add-float/2addr p4, p8

    iget p2, p2, Landroid/graphics/Paint$FontMetrics;->top:F

    sub-float/2addr p4, p2

    iget-object p2, p0, Ldef/atx;->RT:Landroid/graphics/Paint;

    invoke-virtual {p1, p7, p5, p4, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getMinWidth()F
    .locals 1

    .line 117
    iget v0, p0, Ldef/atx;->bLK:F

    return v0
.end method

.method public getSize(Landroid/graphics/Paint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)I
    .locals 0
    .param p1    # Landroid/graphics/Paint;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 131
    iget p1, p0, Ldef/atx;->bLH:F

    iget p2, p0, Ldef/atx;->bLI:F

    add-float/2addr p1, p2

    float-to-int p1, p1

    return p1
.end method

.method public jo(I)V
    .locals 2

    int-to-float p1, p1

    .line 113
    iget-object v0, p0, Ldef/atx;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    iput p1, p0, Ldef/atx;->bLI:F

    return-void
.end method
