.class public Ldef/bhx;
.super Ljava/lang/Object;
.source "BlurUtil.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BlurUtil"

.field public static final cTO:F = 0.125f

.field public static final cmh:I = 0x19


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Landroid/graphics/Bitmap;IF)Landroid/graphics/Bitmap;
    .locals 6
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 31
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    move-object v0, p0

    move-object v1, p1

    move v4, p2

    move v5, p3

    invoke-static/range {v0 .. v5}, Ldef/bhx;->a(Landroid/content/Context;Landroid/graphics/Bitmap;IIIF)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;Landroid/graphics/Bitmap;IIIF)Landroid/graphics/Bitmap;
    .locals 1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    if-gtz p4, :cond_1

    return-object p1

    :cond_1
    int-to-float p2, p2

    mul-float p2, p2, p5

    float-to-int p2, p2

    int-to-float p3, p3

    mul-float p3, p3, p5

    float-to-int p3, p3

    .line 51
    sget-object p5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p3, p5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 53
    new-instance p3, Landroid/graphics/Canvas;

    invoke-direct {p3, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 54
    invoke-static {p3, p1, p2}, Ldef/bhx;->a(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    .line 55
    new-instance p5, Landroid/graphics/Paint;

    invoke-direct {p5}, Landroid/graphics/Paint;-><init>()V

    const/4 v0, 0x2

    .line 56
    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setFlags(I)V

    const/4 v0, 0x0

    .line 57
    invoke-virtual {p3, p1, v0, v0, p5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 59
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x12

    const/4 p5, 0x1

    if-lt p1, p3, :cond_2

    .line 61
    :try_start_0
    invoke-static {p0, p2, p4}, Ldef/bhz;->a(Landroid/content/Context;Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catch Landroid/renderscript/RSRuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 63
    :catch_0
    invoke-static {p2, p4, p5}, Ldef/bhy;->a(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;

    move-result-object p0

    goto :goto_0

    .line 66
    :cond_2
    invoke-static {p2, p4, p5}, Ldef/bhy;->a(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static a(Landroid/content/Context;Landroid/graphics/drawable/Drawable;IIIF)Landroid/graphics/Bitmap;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    if-gtz p4, :cond_1

    .line 105
    invoke-static {p1}, Ldef/bgq;->D(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 107
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    .line 108
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    if-lez v2, :cond_4

    if-gez v1, :cond_2

    goto :goto_1

    :cond_2
    int-to-float p2, p2

    mul-float p2, p2, p5

    float-to-int p2, p2

    int-to-float p3, p3

    mul-float p3, p3, p5

    float-to-int p3, p3

    .line 113
    sget-object p5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p3, p5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 115
    new-instance p3, Landroid/graphics/Canvas;

    invoke-direct {p3, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 116
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p5

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    invoke-static {p3, v1, v2, p5, v0}, Ldef/bhx;->a(Landroid/graphics/Canvas;IIII)V

    const/4 p5, 0x0

    .line 117
    invoke-virtual {p1, p5, p5, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 118
    invoke-virtual {p1, p3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 120
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x12

    const/4 p5, 0x1

    if-lt p1, p3, :cond_3

    .line 122
    :try_start_0
    invoke-static {p0, p2, p4}, Ldef/bhz;->a(Landroid/content/Context;Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catch Landroid/renderscript/RSRuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 124
    :catch_0
    invoke-static {p2, p4, p5}, Ldef/bhy;->a(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;

    move-result-object p0

    goto :goto_0

    .line 127
    :cond_3
    invoke-static {p2, p4, p5}, Ldef/bhy;->a(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;

    move-result-object p0

    :goto_0
    return-object p0

    :cond_4
    :goto_1
    return-object v0
.end method

.method private static a(Landroid/graphics/Canvas;IIII)V
    .locals 2

    mul-int v0, p1, p4

    .line 83
    div-int/2addr v0, p2

    mul-int p2, p2, p3

    .line 84
    div-int/2addr p2, p1

    if-gt v0, p3, :cond_0

    move v0, p3

    goto :goto_0

    :cond_0
    move p2, p4

    :goto_0
    int-to-float v1, v0

    int-to-float p1, p1

    div-float/2addr v1, p1

    const/4 p1, 0x0

    if-le v0, p3, :cond_1

    sub-int/2addr v0, p3

    .line 94
    div-int/lit8 p3, v0, 0x2

    goto :goto_1

    :cond_1
    const/4 p3, 0x0

    :goto_1
    if-le p2, p4, :cond_2

    sub-int/2addr p2, p4

    .line 95
    div-int/lit8 p1, p2, 0x2

    :cond_2
    neg-int p2, p3

    int-to-float p2, p2

    neg-int p1, p1

    int-to-float p1, p1

    .line 96
    invoke-virtual {p0, p2, p1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 97
    invoke-virtual {p0, v1, v1}, Landroid/graphics/Canvas;->scale(FF)V

    return-void
.end method

.method private static a(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .locals 2

    .line 73
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 74
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    .line 77
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 78
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    .line 79
    invoke-static {p0, v0, p1, v1, p2}, Ldef/bhx;->a(Landroid/graphics/Canvas;IIII)V

    return-void
.end method

.method public static b(Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 6
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 22
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    const/16 v4, 0x19

    const/high16 v5, 0x3e000000    # 0.125f

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Ldef/bhx;->a(Landroid/content/Context;Landroid/graphics/Bitmap;IIIF)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static b(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .locals 6
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 26
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    const/16 v4, 0x19

    const/high16 v5, 0x3e000000    # 0.125f

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Ldef/bhx;->a(Landroid/content/Context;Landroid/graphics/drawable/Drawable;IIIF)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method
