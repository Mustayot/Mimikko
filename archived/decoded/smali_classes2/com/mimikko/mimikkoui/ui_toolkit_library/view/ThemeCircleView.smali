.class public Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;
.super Landroid/view/View;
.source "ThemeCircleView.java"


# instance fields
.field private cYG:Z

.field private cYH:I

.field private cYI:I

.field private cYJ:I

.field private mPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 21
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->cYG:Z

    .line 30
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 34
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 21
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->cYG:Z

    .line 36
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 40
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 21
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->cYG:Z

    .line 42
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->init()V

    return-void
.end method

.method private init()V
    .locals 2

    .line 47
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/bic$g;->dp_10:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->cYH:I

    .line 49
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/bic$g;->dp_12:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->cYI:I

    .line 51
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/bic$g;->dp_15:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->cYJ:I

    .line 53
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->mPaint:Landroid/graphics/Paint;

    .line 54
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    return-void
.end method


# virtual methods
.method public getIsShowOut()Z
    .locals 1

    .line 99
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->cYG:Z

    return v0
.end method

.method public getPaintColor()I
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 66
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 68
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 69
    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->cYJ:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->cYJ:I

    int-to-float v1, v1

    iget v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->cYH:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 70
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->cYG:Z

    if-eqz v0, :cond_0

    .line 71
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ldef/bic$g;->dp_5:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    const v2, 0x3dcccccd    # 0.1f

    mul-float v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 73
    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->cYJ:I

    int-to-float v0, v0

    iget v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->cYJ:I

    int-to-float v1, v1

    iget v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->cYI:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 60
    iget p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->cYJ:I

    mul-int/lit8 p1, p1, 0x2

    .line 61
    invoke-virtual {p0, p1, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->setMeasuredDimension(II)V

    return-void
.end method

.method public setInRadius(I)V
    .locals 0

    add-int/lit8 p1, p1, 0x4

    .line 94
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->cYI:I

    .line 95
    iget p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->cYI:I

    add-int/lit8 p1, p1, 0x4

    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->cYJ:I

    return-void
.end method

.method public setIsShowOut(Z)V
    .locals 0

    .line 78
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->cYG:Z

    .line 79
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->invalidate()V

    return-void
.end method

.method public setPaintColor(I)V
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 84
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/ThemeCircleView;->invalidate()V

    return-void
.end method
