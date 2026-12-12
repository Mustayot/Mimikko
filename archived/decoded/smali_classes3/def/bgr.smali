.class public Ldef/bgr;
.super Ljava/lang/Object;
.source "ColorUtils.java"


# static fields
.field private static final bsT:I = 0x101009e

.field private static final bsU:I = 0x10100a0

.field private static final bsV:I = 0x10100a7

.field public static final cSV:I = 0x141e00
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation
.end field

.field private static final cSW:I = 0xb4


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getColor(Landroid/content/Context;I)I
    .locals 0
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorRes;
        .end annotation
    .end param

    .line 44
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    return p0
.end method

.method public static hA(I)Landroid/content/res/ColorStateList;
    .locals 9

    const/4 v0, 0x6

    .line 83
    new-array v1, v0, [[I

    const/4 v2, 0x2

    new-array v3, v2, [I

    fill-array-data v3, :array_0

    const/4 v4, 0x0

    aput-object v3, v1, v4

    const/4 v3, 0x1

    new-array v5, v3, [I

    const v6, -0x101009e

    aput v6, v5, v4

    aput-object v5, v1, v3

    new-array v5, v2, [I

    fill-array-data v5, :array_1

    aput-object v5, v1, v2

    new-array v5, v2, [I

    fill-array-data v5, :array_2

    const/4 v6, 0x3

    aput-object v5, v1, v6

    new-array v5, v3, [I

    const v7, 0x10100a0

    aput v7, v5, v4

    const/4 v7, 0x4

    aput-object v5, v1, v7

    new-array v5, v3, [I

    const v8, -0x10100a0

    aput v8, v5, v4

    const/4 v8, 0x5

    aput-object v5, v1, v8

    .line 92
    new-array v0, v0, [I

    const/high16 v5, -0x1f000000

    sub-int v5, p0, v5

    aput v5, v0, v4

    const/high16 v4, 0x10000000

    aput v4, v0, v3

    const/high16 v3, -0x30000000

    sub-int/2addr p0, v3

    aput p0, v0, v2

    const/high16 v2, 0x20000000

    aput v2, v0, v6

    aput p0, v0, v7

    aput v2, v0, v8

    .line 100
    new-instance p0, Landroid/content/res/ColorStateList;

    invoke-direct {p0, v1, v0}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    return-object p0

    :array_0
    .array-data 4
        -0x101009e
        0x10100a0
    .end array-data

    :array_1
    .array-data 4
        0x10100a0
        0x10100a7
    .end array-data

    :array_2
    .array-data 4
        -0x10100a0
        0x10100a7
    .end array-data
.end method

.method public static hz(I)Landroid/content/res/ColorStateList;
    .locals 9

    const/4 v0, 0x6

    .line 62
    new-array v1, v0, [[I

    const/4 v2, 0x2

    new-array v3, v2, [I

    fill-array-data v3, :array_0

    const/4 v4, 0x0

    aput-object v3, v1, v4

    const/4 v3, 0x1

    new-array v5, v3, [I

    const v6, -0x101009e

    aput v6, v5, v4

    aput-object v5, v1, v3

    new-array v5, v2, [I

    fill-array-data v5, :array_1

    aput-object v5, v1, v2

    new-array v5, v2, [I

    fill-array-data v5, :array_2

    const/4 v6, 0x3

    aput-object v5, v1, v6

    new-array v5, v3, [I

    const v7, 0x10100a0

    aput v7, v5, v4

    const/4 v7, 0x4

    aput-object v5, v1, v7

    new-array v5, v3, [I

    const v8, -0x10100a0

    aput v8, v5, v4

    const/4 v8, 0x5

    aput-object v5, v1, v8

    .line 71
    new-array v0, v0, [I

    const/high16 v5, -0x56000000

    sub-int v5, p0, v5

    aput v5, v0, v4

    const v4, -0x454546

    aput v4, v0, v3

    const/high16 v3, -0x67000000

    sub-int v3, p0, v3

    aput v3, v0, v2

    aput v3, v0, v6

    const/high16 v2, -0x1000000

    or-int/2addr p0, v2

    aput p0, v0, v7

    const p0, -0x111112

    aput p0, v0, v8

    .line 79
    new-instance p0, Landroid/content/res/ColorStateList;

    invoke-direct {p0, v1, v0}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    return-object p0

    :array_0
    .array-data 4
        -0x101009e
        0x10100a0
    .end array-data

    :array_1
    .array-data 4
        0x10100a7
        -0x10100a0
    .end array-data

    :array_2
    .array-data 4
        0x10100a7
        0x10100a0
    .end array-data
.end method

.method public static l(IF)I
    .locals 2
    .param p0    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p1    # F
        .annotation build Landroid/support/annotation/FloatRange;
            from = 0.0
            to = 1.0
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 56
    invoke-static {p1, v0, v1}, Ldef/bha;->b(FFF)F

    move-result p1

    const v0, 0xffffff

    and-int/2addr p0, v0

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float p1, p1, v0

    float-to-int p1, p1

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method

.method public static nV(I)I
    .locals 1
    .param p0    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    const v0, 0x141e00

    sub-int/2addr p0, v0

    return p0
.end method

.method public static nW(I)I
    .locals 6

    .line 104
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-double v0, v0

    const-wide v2, 0x3fd3333333333333L    # 0.3

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-double v2, v2

    const-wide v4, 0x3fe2e147ae147ae1L    # 0.59

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    add-double/2addr v0, v2

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-double v2, p0

    const-wide v4, 0x3fbc28f5c28f5c29L    # 0.11

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    add-double/2addr v0, v2

    double-to-int p0, v0

    return p0
.end method

.method public static nX(I)Z
    .locals 1

    .line 112
    invoke-static {p0}, Ldef/bgr;->nW(I)I

    move-result p0

    const/16 v0, 0xb4

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static s(III)Landroid/content/res/ColorStateList;
    .locals 6
    .param p0    # I
        .annotation build Landroid/support/annotation/AttrRes;
        .end annotation
    .end param
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    const/4 v0, 0x2

    .line 36
    new-array v1, v0, [[I

    const/4 v2, 0x1

    .line 37
    new-array v3, v2, [I

    neg-int v4, p0

    const/4 v5, 0x0

    aput v4, v3, v5

    aput-object v3, v1, v5

    .line 38
    new-array v3, v2, [I

    aput p0, v3, v5

    aput-object v3, v1, v2

    .line 39
    new-array p0, v0, [I

    aput p1, p0, v5

    aput p2, p0, v2

    .line 40
    new-instance p1, Landroid/content/res/ColorStateList;

    invoke-direct {p1, v1, p0}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    return-object p1
.end method

.method public static setAlphaComponent(II)I
    .locals 2
    .param p0    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
            to = 0xffL
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/ColorInt;
    .end annotation

    const/4 v0, 0x0

    const/16 v1, 0xff

    .line 49
    invoke-static {p1, v0, v1}, Ldef/bha;->c(III)I

    move-result p1

    const v0, 0xffffff

    and-int/2addr p0, v0

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method
