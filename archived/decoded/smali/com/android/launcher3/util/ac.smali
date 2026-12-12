.class public Lcom/android/launcher3/util/ac;
.super Ljava/lang/Object;
.source "Themes.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(ILandroid/graphics/ColorMatrix;)V
    .locals 4

    .line 111
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    .line 112
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v1

    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p0, v1

    .line 111
    invoke-virtual {p1, v0, v2, v3, p0}, Landroid/graphics/ColorMatrix;->setScale(FFFF)V

    return-void
.end method

.method public static aT(Landroid/content/Context;)I
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 35
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_0

    const v0, 0x1010435

    .line 36
    invoke-static {p0, v0}, Lcom/android/launcher3/util/ac;->h(Landroid/content/Context;I)I

    move-result p0

    return p0

    .line 38
    :cond_0
    sget v0, Lcom/android/launcher3/ba$d;->colorAccent:I

    invoke-static {p0, v0}, Lcom/android/launcher3/util/ac;->h(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method public static aU(Landroid/content/Context;)I
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 43
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_0

    const v0, 0x1010433

    .line 44
    invoke-static {p0, v0}, Lcom/android/launcher3/util/ac;->h(Landroid/content/Context;I)I

    move-result p0

    return p0

    .line 46
    :cond_0
    sget v0, Lcom/android/launcher3/ba$d;->colorPrimary:I

    invoke-static {p0, v0}, Lcom/android/launcher3/util/ac;->h(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method public static aV(Landroid/content/Context;)I
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 51
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_0

    const v0, 0x1010434

    .line 52
    invoke-static {p0, v0}, Lcom/android/launcher3/util/ac;->h(Landroid/content/Context;I)I

    move-result p0

    return p0

    .line 54
    :cond_0
    sget v0, Lcom/android/launcher3/ba$d;->colorPrimaryDark:I

    invoke-static {p0, v0}, Lcom/android/launcher3/util/ac;->h(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method public static aW(Landroid/content/Context;)I
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 59
    sget-boolean v0, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v0, :cond_0

    const v0, 0x101042c

    .line 60
    invoke-static {p0, v0}, Lcom/android/launcher3/util/ac;->h(Landroid/content/Context;I)I

    move-result p0

    return p0

    .line 62
    :cond_0
    sget v0, Lcom/android/launcher3/ba$d;->colorControlHighlight:I

    invoke-static {p0, v0}, Lcom/android/launcher3/util/ac;->h(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method public static h(Landroid/content/Context;I)I
    .locals 2

    const/4 v0, 0x1

    .line 68
    new-array v0, v0, [I

    const/4 v1, 0x0

    aput p1, v0, v1

    invoke-virtual {p0, v0}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p0

    .line 69
    invoke-virtual {p0, v1, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    .line 70
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    return p1
.end method

.method public static i(Landroid/content/Context;I)Z
    .locals 2

    const/4 v0, 0x1

    .line 75
    new-array v0, v0, [I

    const/4 v1, 0x0

    aput p1, v0, v1

    invoke-virtual {p0, v0}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p0

    .line 76
    invoke-virtual {p0, v1, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    .line 77
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    return p1
.end method

.method public static j(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 2

    const/4 v0, 0x1

    .line 82
    new-array v0, v0, [I

    const/4 v1, 0x0

    aput p1, v0, v1

    invoke-virtual {p0, v0}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p0

    .line 83
    invoke-virtual {p0, v1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 84
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    return-object p1
.end method

.method public static k(Landroid/content/Context;I)I
    .locals 2

    const/4 v0, 0x1

    .line 92
    new-array v0, v0, [I

    const/4 v1, 0x0

    aput p1, v0, v1

    invoke-virtual {p0, v0}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p0

    const/4 p1, 0x0

    .line 93
    invoke-virtual {p0, v1, p1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p1

    .line 94
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    const/high16 p0, 0x437f0000    # 255.0f

    mul-float p1, p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method
