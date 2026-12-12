.class public Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;
.super Landroid/view/View;
.source "CircleColorView.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CircleColorView"


# instance fields
.field private cCk:Z

.field private cCl:F

.field private cCm:F

.field private mPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 35
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 22
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->cCk:Z

    .line 36
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->XP()V

    return-void
.end method

.method private XP()V
    .locals 2

    .line 40
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->mPaint:Landroid/graphics/Paint;

    .line 41
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    return-void
.end method


# virtual methods
.method public getPaintColor()I
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    return v0
.end method

.method public isSelected()Z
    .locals 1

    .line 87
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->cCk:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 58
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 59
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 60
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    .line 62
    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    int-to-float v0, v0

    int-to-float v1, v1

    .line 63
    iget v2, p0, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->cCl:F

    iget-object v3, p0, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 64
    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->cCk:Z

    if-eqz v2, :cond_0

    .line 65
    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 66
    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Ldef/bbe$g;->note_circle_color_stroke_width:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 67
    iget v2, p0, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->cCm:F

    iget-object v3, p0, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 46
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 47
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Ldef/bbe$g;->note_circleSize:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p2, p1

    const v0, 0x3f19999a    # 0.6f

    mul-float v0, v0, p2

    .line 48
    iput v0, p0, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->cCl:F

    const v0, 0x3f4ccccd    # 0.8f

    mul-float p2, p2, v0

    .line 49
    iput p2, p0, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->cCm:F

    mul-int/lit8 p1, p1, 0x2

    .line 50
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->getPaddingLeft()I

    move-result p2

    add-int/2addr p2, p1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->getPaddingRight()I

    move-result v0

    add-int/2addr p2, v0

    .line 51
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->getPaddingTop()I

    move-result v0

    add-int/2addr p1, v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->getPaddingBottom()I

    move-result v0

    add-int/2addr p1, v0

    .line 52
    invoke-virtual {p0, p2, p1}, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->setMeasuredDimension(II)V

    return-void
.end method

.method public setPaintColor(I)V
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 78
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->invalidate()V

    return-void
.end method

.method public setSelector(Z)V
    .locals 0

    .line 72
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->cCk:Z

    .line 73
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->invalidate()V

    return-void
.end method
