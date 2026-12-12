.class public Lcom/mimikko/mimikkoui/note/widgets/a;
.super Landroid/graphics/drawable/Drawable;
.source "RoundCornerDrawable.java"


# static fields
.field public static final NORMAL:I = 0x10

.field public static final cCR:I = 0x1

.field public static final cCS:I = 0x2

.field public static final cCT:I = 0x4

.field public static final cCU:I = 0x8

.field public static final cCV:I = 0xf


# instance fields
.field protected final bGT:Landroid/graphics/RectF;

.field protected final cCW:Landroid/graphics/RectF;

.field protected final cCX:Landroid/graphics/BitmapShader;

.field private cCY:I

.field protected final cornerRadius:F

.field protected final paint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;II)V
    .locals 1

    .line 34
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 29
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cCW:Landroid/graphics/RectF;

    int-to-float p2, p2

    .line 35
    iput p2, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cornerRadius:F

    .line 36
    iput p3, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cCY:I

    .line 38
    new-instance p2, Landroid/graphics/BitmapShader;

    sget-object p3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v0, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {p2, p1, p3, v0}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cCX:Landroid/graphics/BitmapShader;

    .line 39
    new-instance p2, Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    const/4 v0, 0x0

    invoke-direct {p2, v0, v0, p3, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->bGT:Landroid/graphics/RectF;

    .line 41
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->paint:Landroid/graphics/Paint;

    .line 42
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->paint:Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 43
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->paint:Landroid/graphics/Paint;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cCX:Landroid/graphics/BitmapShader;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 60
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cCW:Landroid/graphics/RectF;

    iget v1, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cornerRadius:F

    iget v2, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cornerRadius:F

    iget-object v3, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 61
    iget v0, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cCY:I

    xor-int/lit8 v0, v0, 0xf

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 64
    iget v5, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cornerRadius:F

    iget v6, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cornerRadius:F

    iget-object v7, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->paint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_0
    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_1

    .line 67
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cCW:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    iget v2, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cornerRadius:F

    sub-float v4, v1, v2

    const/4 v5, 0x0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cCW:Landroid/graphics/RectF;

    iget v6, v1, Landroid/graphics/RectF;->right:F

    iget v7, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cornerRadius:F

    iget-object v8, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->paint:Landroid/graphics/Paint;

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_1
    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_2

    const/4 v3, 0x0

    .line 70
    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cCW:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iget v2, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cornerRadius:F

    sub-float v4, v1, v2

    iget v5, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cornerRadius:F

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cCW:Landroid/graphics/RectF;

    iget v6, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v7, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->paint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_2
    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_3

    .line 73
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cCW:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    iget v1, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cornerRadius:F

    sub-float v3, v0, v1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cCW:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    iget v1, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cornerRadius:F

    sub-float v4, v0, v1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cCW:Landroid/graphics/RectF;

    iget v5, v0, Landroid/graphics/RectF;->right:F

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cCW:Landroid/graphics/RectF;

    iget v6, v0, Landroid/graphics/RectF;->bottom:F

    iget-object v7, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->paint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_3
    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 3

    .line 48
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 49
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cCW:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    int-to-float p1, p1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v1, p1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 50
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    .line 51
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->bGT:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cCW:Landroid/graphics/RectF;

    sget-object v2, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 52
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->cCX:Landroid/graphics/BitmapShader;

    invoke-virtual {v0, p1}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    return-void
.end method

.method public setAlpha(I)V
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/a;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
