.class public Lcom/mimikko/user/widget/VipCardContainerView;
.super Landroid/widget/FrameLayout;
.source "VipCardContainerView.java"


# instance fields
.field private abi:I

.field private final cCW:Landroid/graphics/RectF;

.field private dvX:Z

.field private dvY:[I

.field private dvZ:I

.field private dwa:I

.field private dwb:I

.field private dwc:Z

.field private dwd:Landroid/graphics/drawable/Drawable;

.field private dwe:Landroid/graphics/drawable/Drawable;

.field private dwf:I

.field private mPaint:Landroid/graphics/Paint;

.field private mPath:Landroid/graphics/Path;

.field private mShadowColor:I

.field private mShadowPaint:Landroid/graphics/Paint;

.field private mShadowRadius:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 49
    invoke-direct {p0, p1, v0}, Lcom/mimikko/user/widget/VipCardContainerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 53
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/user/widget/VipCardContainerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 57
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 39
    new-instance p3, Landroid/graphics/RectF;

    invoke-direct {p3}, Landroid/graphics/RectF;-><init>()V

    iput-object p3, p0, Lcom/mimikko/user/widget/VipCardContainerView;->cCW:Landroid/graphics/RectF;

    const/4 p3, 0x1

    const/4 v0, 0x0

    .line 59
    invoke-virtual {p0, p3, v0}, Lcom/mimikko/user/widget/VipCardContainerView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 60
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mPaint:Landroid/graphics/Paint;

    .line 61
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 62
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 63
    iput-boolean p3, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dvX:Z

    .line 65
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mShadowPaint:Landroid/graphics/Paint;

    .line 66
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mShadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 67
    iget-object p3, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mShadowPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 68
    iget-object p3, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mShadowPaint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 70
    sget-object p3, Lcom/mimikko/user/b$s;->VipCardContainerView:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 71
    sget p2, Lcom/mimikko/user/b$s;->VipCardContainerView_vcc_shadow_dx:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dvZ:I

    .line 72
    sget p2, Lcom/mimikko/user/b$s;->VipCardContainerView_vcc_shadow_dy:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwa:I

    .line 73
    sget p2, Lcom/mimikko/user/b$s;->VipCardContainerView_vcc_shadow_radius:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mShadowRadius:I

    .line 74
    sget p2, Lcom/mimikko/user/b$s;->VipCardContainerView_vcc_corner_radius:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/user/widget/VipCardContainerView;->abi:I

    .line 75
    sget p2, Lcom/mimikko/user/b$s;->VipCardContainerView_vcc_shadow_color:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mShadowColor:I

    .line 76
    sget p2, Lcom/mimikko/user/b$s;->VipCardContainerView_vcc_min_content_height:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwb:I

    .line 77
    sget p2, Lcom/mimikko/user/b$s;->VipCardContainerView_vcc_chara_drawable:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwd:Landroid/graphics/drawable/Drawable;

    .line 78
    sget p2, Lcom/mimikko/user/b$s;->VipCardContainerView_vcc_mask_drawable:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwe:Landroid/graphics/drawable/Drawable;

    .line 79
    sget p2, Lcom/mimikko/user/b$s;->VipCardContainerView_vcc_chara_drawable_offset_end:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwf:I

    .line 80
    sget p2, Lcom/mimikko/user/b$s;->VipCardContainerView_vcc_corner_only_has_top:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwc:Z

    .line 81
    iget-object p2, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwd:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p2}, Lcom/mimikko/user/widget/VipCardContainerView;->setCharaDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 83
    sget p2, Lcom/mimikko/user/b$s;->VipCardContainerView_vcc_start_color:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    .line 84
    sget p3, Lcom/mimikko/user/b$s;->VipCardContainerView_vcc_end_color:I

    invoke-virtual {p1, p3, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p3

    .line 86
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 88
    invoke-virtual {p0, p2, p3}, Lcom/mimikko/user/widget/VipCardContainerView;->setGradientColors(II)V

    .line 90
    iget p1, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mShadowColor:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/widget/VipCardContainerView;->setShadowColor(I)V

    return-void
.end method

.method private aDe()Z
    .locals 12

    .line 170
    iget-boolean v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dvX:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 173
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->cCW:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/mimikko/user/widget/VipCardContainerView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/mimikko/user/widget/VipCardContainerView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v4, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 174
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->cCW:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->left:F

    invoke-virtual {p0}, Lcom/mimikko/user/widget/VipCardContainerView;->getPaddingLeft()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    iput v2, v0, Landroid/graphics/RectF;->left:F

    .line 175
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->cCW:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->top:F

    invoke-virtual {p0}, Lcom/mimikko/user/widget/VipCardContainerView;->getPaddingTop()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    iput v2, v0, Landroid/graphics/RectF;->top:F

    .line 176
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->cCW:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->right:F

    invoke-virtual {p0}, Lcom/mimikko/user/widget/VipCardContainerView;->getPaddingRight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iput v2, v0, Landroid/graphics/RectF;->right:F

    .line 177
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->cCW:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p0}, Lcom/mimikko/user/widget/VipCardContainerView;->getPaddingBottom()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iput v2, v0, Landroid/graphics/RectF;->bottom:F

    .line 178
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwe:Landroid/graphics/drawable/Drawable;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 179
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwe:Landroid/graphics/drawable/Drawable;

    iget-object v3, p0, Lcom/mimikko/user/widget/VipCardContainerView;->cCW:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    float-to-int v3, v3

    iget-object v5, p0, Lcom/mimikko/user/widget/VipCardContainerView;->cCW:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    float-to-int v5, v5

    invoke-virtual {v0, v2, v2, v3, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 181
    :cond_1
    iget-boolean v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwc:Z

    const/4 v3, 0x2

    if-eqz v0, :cond_3

    .line 182
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mPath:Landroid/graphics/Path;

    if-nez v0, :cond_2

    .line 183
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mPath:Landroid/graphics/Path;

    goto :goto_0

    .line 185
    :cond_2
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 187
    :goto_0
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mPath:Landroid/graphics/Path;

    iget-object v5, p0, Lcom/mimikko/user/widget/VipCardContainerView;->cCW:Landroid/graphics/RectF;

    const/16 v6, 0x8

    new-array v6, v6, [F

    iget v7, p0, Lcom/mimikko/user/widget/VipCardContainerView;->abi:I

    int-to-float v7, v7

    aput v7, v6, v2

    iget v2, p0, Lcom/mimikko/user/widget/VipCardContainerView;->abi:I

    int-to-float v2, v2

    aput v2, v6, v1

    iget v2, p0, Lcom/mimikko/user/widget/VipCardContainerView;->abi:I

    int-to-float v2, v2

    aput v2, v6, v3

    const/4 v2, 0x3

    iget v7, p0, Lcom/mimikko/user/widget/VipCardContainerView;->abi:I

    int-to-float v7, v7

    aput v7, v6, v2

    const/4 v2, 0x4

    aput v4, v6, v2

    const/4 v2, 0x5

    aput v4, v6, v2

    const/4 v2, 0x6

    aput v4, v6, v2

    const/4 v2, 0x7

    aput v4, v6, v2

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v5, v6, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;[FLandroid/graphics/Path$Direction;)V

    .line 191
    :cond_3
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dvY:[I

    if-eqz v0, :cond_4

    .line 192
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->cCW:Landroid/graphics/RectF;

    iget v5, v0, Landroid/graphics/RectF;->left:F

    .line 193
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->cCW:Landroid/graphics/RectF;

    iget v6, v0, Landroid/graphics/RectF;->top:F

    .line 194
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->cCW:Landroid/graphics/RectF;

    iget v7, v0, Landroid/graphics/RectF;->right:F

    .line 195
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->cCW:Landroid/graphics/RectF;

    iget v8, v0, Landroid/graphics/RectF;->bottom:F

    .line 196
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mPaint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/LinearGradient;

    iget-object v9, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dvY:[I

    new-array v10, v3, [F

    fill-array-data v10, :array_0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v4, v2

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 200
    :cond_4
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->cCW:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v1

    return v0

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 141
    invoke-direct {p0}, Lcom/mimikko/user/widget/VipCardContainerView;->aDe()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 144
    :cond_0
    iget v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mShadowColor:I

    if-eqz v0, :cond_1

    .line 145
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->cCW:Landroid/graphics/RectF;

    iget v1, p0, Lcom/mimikko/user/widget/VipCardContainerView;->abi:I

    int-to-float v1, v1

    iget v2, p0, Lcom/mimikko/user/widget/VipCardContainerView;->abi:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mShadowPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 147
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dvY:[I

    if-eqz v0, :cond_3

    .line 148
    iget-boolean v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwc:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mPath:Landroid/graphics/Path;

    if-eqz v0, :cond_2

    .line 149
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 151
    :cond_2
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->cCW:Landroid/graphics/RectF;

    iget v1, p0, Lcom/mimikko/user/widget/VipCardContainerView;->abi:I

    int-to-float v1, v1

    iget v2, p0, Lcom/mimikko/user/widget/VipCardContainerView;->abi:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 154
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwd:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_4

    .line 155
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 156
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->cCW:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    iget v1, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwf:I

    int-to-float v1, v1

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwd:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 157
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwd:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 158
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 160
    :cond_4
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwe:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_5

    .line 161
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 162
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->cCW:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/mimikko/user/widget/VipCardContainerView;->cCW:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 163
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwe:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 164
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 166
    :cond_5
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 133
    iget-object p2, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwd:Landroid/graphics/drawable/Drawable;

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwd:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 134
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/user/widget/VipCardContainerView;->getPaddingBottom()I

    move-result v0

    add-int/2addr p2, v0

    iget v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwb:I

    .line 135
    invoke-virtual {p0}, Lcom/mimikko/user/widget/VipCardContainerView;->getPaddingBottom()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/mimikko/user/widget/VipCardContainerView;->getPaddingTop()I

    move-result v1

    add-int/2addr v0, v1

    .line 134
    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/high16 v0, 0x40000000    # 2.0f

    .line 136
    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 127
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    const/4 p1, 0x1

    .line 128
    iput-boolean p1, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dvX:Z

    return-void
.end method

.method public setCharaDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 3

    .line 110
    iput-object p1, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwd:Landroid/graphics/drawable/Drawable;

    .line 111
    iget-object p1, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwd:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_0

    .line 112
    iget-object p1, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwd:Landroid/graphics/drawable/Drawable;

    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwd:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    iget-object v1, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwd:Landroid/graphics/drawable/Drawable;

    .line 113
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    const/4 v2, 0x0

    .line 112
    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_0
    return-void
.end method

.method public setCornerRadius(I)V
    .locals 0

    .line 122
    iput p1, p0, Lcom/mimikko/user/widget/VipCardContainerView;->abi:I

    return-void
.end method

.method public setGradientColors(II)V
    .locals 3
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    const/4 v0, 0x1

    if-nez p1, :cond_1

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 97
    iput-object p1, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dvY:[I

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x2

    .line 95
    new-array v1, v1, [I

    const/4 v2, 0x0

    aput p1, v1, v2

    aput p2, v1, v0

    iput-object v1, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dvY:[I

    .line 99
    :goto_1
    iput-boolean v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dvX:Z

    return-void
.end method

.method public setMaskDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwe:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setShadowColor(I)V
    .locals 4

    if-eqz p1, :cond_0

    .line 104
    iput p1, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mShadowColor:I

    .line 105
    iget-object v0, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mShadowPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mimikko/user/widget/VipCardContainerView;->mShadowRadius:I

    int-to-float v1, v1

    iget v2, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dvZ:I

    int-to-float v2, v2

    iget v3, p0, Lcom/mimikko/user/widget/VipCardContainerView;->dwa:I

    int-to-float v3, v3

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    :cond_0
    return-void
.end method
