.class public Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;
.super Landroid/support/v7/widget/AppCompatTextView;
.source "VectorCompatTextView.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "VectorCompatTextView"


# instance fields
.field private cVA:Landroid/content/res/ColorStateList;

.field private cVB:Z

.field private cVC:Z

.field private cVD:Z

.field private cVE:Z

.field private cVF:I

.field private cVG:I

.field private cVH:Z

.field private cVz:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 44
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 48
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 54
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->d(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private G(Landroid/graphics/drawable/Drawable;)V
    .locals 2

    if-eqz p1, :cond_2

    .line 187
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_0

    .line 188
    invoke-static {p1}, Landroid/support/v4/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 190
    :cond_0
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVz:Z

    if-eqz v0, :cond_1

    .line 191
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->getCurrentTextColor()I

    move-result v0

    invoke-static {p1, v0}, Landroid/support/v4/graphics/drawable/DrawableCompat;->setTint(Landroid/graphics/drawable/Drawable;I)V

    goto :goto_0

    .line 192
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVA:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_2

    .line 193
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVA:Landroid/content/res/ColorStateList;

    invoke-static {p1, v0}, Landroid/support/v4/graphics/drawable/DrawableCompat;->setTintList(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private a(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 6

    .line 235
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVB:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 236
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 237
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->getTextSize()F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 238
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    .line 239
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 240
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    invoke-virtual {v0, v4, v1, v2, v3}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 242
    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v0

    goto :goto_0

    .line 243
    :cond_0
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVD:Z

    if-eqz v0, :cond_1

    .line 244
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->getMeasuredWidth()I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 246
    :goto_0
    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVC:Z

    if-eqz v2, :cond_2

    .line 247
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    .line 248
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->getTextSize()F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 249
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    .line 250
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    .line 251
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    invoke-virtual {v2, v5, v1, v3, v4}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 253
    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v2

    goto :goto_1

    .line 254
    :cond_2
    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVE:Z

    if-eqz v2, :cond_3

    .line 255
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->getMeasuredHeight()I

    move-result v2

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    .line 258
    :goto_1
    iget v3, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVG:I

    .line 259
    iget v4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVF:I

    if-eqz p2, :cond_5

    if-nez v3, :cond_4

    .line 262
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    mul-int v3, v3, v0

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    div-int/2addr v3, v5

    .line 263
    :cond_4
    invoke-virtual {p2, v1, v1, v0, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_5
    if-eqz p4, :cond_7

    if-nez v3, :cond_6

    .line 266
    invoke-virtual {p4}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    mul-int v3, v3, v0

    invoke-virtual {p4}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    div-int/2addr v3, v5

    .line 267
    :cond_6
    invoke-virtual {p4, v1, v1, v0, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_7
    if-eqz p1, :cond_9

    if-nez v4, :cond_8

    .line 271
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    mul-int v0, v0, v2

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    div-int v4, v0, v3

    .line 272
    :cond_8
    invoke-virtual {p1, v1, v1, v4, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_9
    if-eqz p3, :cond_b

    if-nez v4, :cond_a

    .line 275
    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    mul-int v0, v0, v2

    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    div-int v4, v0, v3

    .line 276
    :cond_a
    invoke-virtual {p3, v1, v1, v4, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 279
    :cond_b
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/AppCompatTextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->a(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private varargs a([Landroid/graphics/drawable/Drawable;)V
    .locals 6

    .line 143
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    aget-object v3, p1, v2

    .line 144
    invoke-direct {p0, v3}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->G(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 147
    :cond_0
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVB:Z

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVC:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVD:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVE:Z

    if-nez v0, :cond_1

    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVF:I

    if-nez v0, :cond_1

    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVG:I

    if-nez v0, :cond_1

    .line 149
    aget-object v0, p1, v1

    aget-object v1, p1, v4

    aget-object v3, p1, v3

    aget-object p1, p1, v2

    invoke-super {p0, v0, v1, v3, p1}, Landroid/support/v7/widget/AppCompatTextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_5

    .line 151
    :cond_1
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVB:Z

    const/4 v5, 0x4

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVC:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVD:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVE:Z

    if-eqz v0, :cond_2

    goto :goto_1

    .line 179
    :cond_2
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVF:I

    if-gtz v0, :cond_3

    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVG:I

    if-lez v0, :cond_d

    .line 180
    :cond_3
    new-array v0, v5, [Landroid/graphics/drawable/Drawable;

    aget-object v5, p1, v1

    aput-object v5, v0, v1

    aget-object v1, p1, v4

    aput-object v1, v0, v4

    aget-object v1, p1, v3

    aput-object v1, v0, v3

    aget-object p1, p1, v2

    aput-object p1, v0, v2

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->b([Landroid/graphics/drawable/Drawable;)V

    goto :goto_5

    .line 153
    :cond_4
    :goto_1
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVB:Z

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVD:Z

    if-eqz v0, :cond_6

    :cond_5
    aget-object v0, p1, v1

    if-nez v0, :cond_9

    aget-object v0, p1, v3

    if-nez v0, :cond_9

    :cond_6
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVC:Z

    if-nez v0, :cond_7

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVE:Z

    if-eqz v0, :cond_8

    :cond_7
    aget-object v0, p1, v4

    if-nez v0, :cond_9

    aget-object v0, p1, v2

    if-eqz v0, :cond_8

    goto :goto_2

    :cond_8
    const/4 v0, 0x0

    goto :goto_3

    :cond_9
    :goto_2
    const/4 v0, 0x1

    :goto_3
    if-eqz v0, :cond_c

    .line 160
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVF:I

    if-gtz v0, :cond_b

    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVG:I

    if-lez v0, :cond_a

    goto :goto_4

    .line 163
    :cond_a
    aget-object v0, p1, v1

    aget-object v1, p1, v4

    aget-object v3, p1, v3

    aget-object p1, p1, v2

    invoke-virtual {p0, v0, v1, v3, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_5

    .line 161
    :cond_b
    :goto_4
    new-array v0, v5, [Landroid/graphics/drawable/Drawable;

    aget-object v5, p1, v1

    aput-object v5, v0, v1

    aget-object v1, p1, v4

    aput-object v1, v0, v4

    aget-object v1, p1, v3

    aput-object v1, v0, v3

    aget-object p1, p1, v2

    aput-object p1, v0, v2

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->b([Landroid/graphics/drawable/Drawable;)V

    goto :goto_5

    .line 166
    :cond_c
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView$1;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView$1;-><init>(Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;[Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_d
    :goto_5
    return-void
.end method

.method private auq()V
    .locals 5

    .line 290
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 291
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    .line 292
    invoke-direct {p0, v4}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->G(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 295
    :cond_0
    aget-object v1, v0, v2

    const/4 v2, 0x1

    aget-object v2, v0, v2

    const/4 v3, 0x2

    aget-object v3, v0, v3

    const/4 v4, 0x3

    aget-object v0, v0, v4

    invoke-super {p0, v1, v2, v3, v0}, Landroid/support/v7/widget/AppCompatTextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private varargs b([Landroid/graphics/drawable/Drawable;)V
    .locals 6

    .line 199
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p1, v2

    if-nez v3, :cond_0

    goto :goto_1

    .line 204
    :cond_0
    iget v4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVF:I

    if-lez v4, :cond_1

    iget v4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVG:I

    if-lez v4, :cond_1

    .line 205
    iget v4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVF:I

    iget v5, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVG:I

    invoke-virtual {v3, v1, v1, v4, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_1

    .line 206
    :cond_1
    iget v4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVF:I

    if-lez v4, :cond_2

    .line 207
    iget v4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVF:I

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v5

    mul-int v4, v4, v5

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    div-int/2addr v4, v5

    .line 208
    iget v5, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVF:I

    invoke-virtual {v3, v1, v1, v5, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_1

    .line 210
    :cond_2
    iget v4, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVG:I

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    mul-int v4, v4, v5

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v5

    div-int/2addr v4, v5

    .line 211
    iget v5, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVG:I

    invoke-virtual {v3, v1, v1, v4, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 215
    :cond_3
    aget-object v0, p1, v1

    const/4 v1, 0x1

    aget-object v1, p1, v1

    const/4 v2, 0x2

    aget-object v2, p1, v2

    const/4 v3, 0x3

    aget-object p1, p1, v3

    invoke-super {p0, v0, v1, v2, p1}, Landroid/support/v7/widget/AppCompatTextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private d(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 8

    if-eqz p2, :cond_10

    .line 59
    sget-object v0, Ldef/bfp$m;->VectorCompatTextView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 67
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    .line 68
    sget p1, Ldef/bfp$m;->VectorCompatTextView_drawableLeftCompat:I

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 69
    sget v0, Ldef/bfp$m;->VectorCompatTextView_drawableTopCompat:I

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 70
    sget v1, Ldef/bfp$m;->VectorCompatTextView_drawableRightCompat:I

    invoke-virtual {p2, v1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 71
    sget v2, Ldef/bfp$m;->VectorCompatTextView_drawableBottomCompat:I

    invoke-virtual {p2, v2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 73
    sget v3, Ldef/bfp$m;->VectorCompatTextView_drawableStartCompat:I

    invoke-virtual {p2, v3}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 74
    sget v4, Ldef/bfp$m;->VectorCompatTextView_drawableEndCompat:I

    invoke-virtual {p2, v4}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    move-object v5, v2

    move-object v6, v3

    move-object v2, v4

    move-object v3, v0

    move-object v4, v1

    move-object v0, p1

    goto :goto_5

    .line 76
    :cond_0
    sget v0, Ldef/bfp$m;->VectorCompatTextView_drawableLeftCompat:I

    const/4 v1, -0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    .line 77
    sget v3, Ldef/bfp$m;->VectorCompatTextView_drawableTopCompat:I

    invoke-virtual {p2, v3, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    .line 78
    sget v4, Ldef/bfp$m;->VectorCompatTextView_drawableRightCompat:I

    invoke-virtual {p2, v4, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v4

    .line 79
    sget v5, Ldef/bfp$m;->VectorCompatTextView_drawableBottomCompat:I

    invoke-virtual {p2, v5, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v5

    .line 80
    sget v6, Ldef/bfp$m;->VectorCompatTextView_drawableStartCompat:I

    invoke-virtual {p2, v6, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    .line 81
    sget v7, Ldef/bfp$m;->VectorCompatTextView_drawableEndCompat:I

    invoke-virtual {p2, v7, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    if-eq v0, v1, :cond_1

    .line 84
    invoke-static {p1, v0}, Landroid/support/v7/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v2

    :goto_0
    if-eq v3, v1, :cond_2

    .line 86
    invoke-static {p1, v3}, Landroid/support/v7/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    goto :goto_1

    :cond_2
    move-object v3, v2

    :goto_1
    if-eq v4, v1, :cond_3

    .line 88
    invoke-static {p1, v4}, Landroid/support/v7/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    goto :goto_2

    :cond_3
    move-object v4, v2

    :goto_2
    if-eq v5, v1, :cond_4

    .line 90
    invoke-static {p1, v5}, Landroid/support/v7/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    goto :goto_3

    :cond_4
    move-object v5, v2

    :goto_3
    if-eq v6, v1, :cond_5

    .line 92
    invoke-static {p1, v6}, Landroid/support/v7/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    goto :goto_4

    :cond_5
    move-object v6, v2

    :goto_4
    if-eq v7, v1, :cond_6

    .line 94
    invoke-static {p1, v7}, Landroid/support/v7/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 96
    :cond_6
    :goto_5
    invoke-static {p0}, Landroid/support/v4/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result p1

    const/4 v1, 0x1

    const/4 v7, 0x0

    if-ne p1, v1, :cond_7

    const/4 p1, 0x1

    goto :goto_6

    :cond_7
    const/4 p1, 0x0

    :goto_6
    if-eqz v6, :cond_9

    if-nez p1, :cond_8

    move-object v0, v6

    goto :goto_7

    :cond_8
    move-object v4, v6

    :cond_9
    :goto_7
    if-eqz v2, :cond_b

    if-nez p1, :cond_a

    move-object v4, v2

    goto :goto_8

    :cond_a
    move-object v0, v2

    .line 113
    :cond_b
    :goto_8
    sget p1, Ldef/bfp$m;->VectorCompatTextView_tintDrawableInTextColor:I

    invoke-virtual {p2, p1, v7}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVz:Z

    .line 114
    sget p1, Ldef/bfp$m;->VectorCompatTextView_drawableCompatTint:I

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVA:Landroid/content/res/ColorStateList;

    .line 115
    sget p1, Ldef/bfp$m;->VectorCompatTextView_drawableAdjustTextWidth:I

    invoke-virtual {p2, p1, v7}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVB:Z

    .line 116
    sget p1, Ldef/bfp$m;->VectorCompatTextView_drawableAdjustTextHeight:I

    invoke-virtual {p2, p1, v7}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVC:Z

    .line 117
    sget p1, Ldef/bfp$m;->VectorCompatTextView_drawableAdjustViewWidth:I

    invoke-virtual {p2, p1, v7}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVD:Z

    .line 118
    sget p1, Ldef/bfp$m;->VectorCompatTextView_drawableAdjustViewHeight:I

    invoke-virtual {p2, p1, v7}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVE:Z

    .line 119
    sget p1, Ldef/bfp$m;->VectorCompatTextView_drawableWidth:I

    invoke-virtual {p2, p1, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVF:I

    .line 120
    sget p1, Ldef/bfp$m;->VectorCompatTextView_drawableHeight:I

    invoke-virtual {p2, p1, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVG:I

    .line 121
    sget p1, Ldef/bfp$m;->VectorCompatTextView_textIsMarquee:I

    invoke-virtual {p2, p1, v7}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVH:Z

    .line 122
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 124
    iget p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVF:I

    if-gez p1, :cond_c

    .line 125
    iput v7, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVF:I

    .line 126
    :cond_c
    iget p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVG:I

    if-gez p1, :cond_d

    .line 127
    iput v7, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVG:I

    .line 128
    :cond_d
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVB:Z

    if-eqz p1, :cond_e

    .line 129
    iput-boolean v7, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVD:Z

    .line 130
    :cond_e
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVC:Z

    if-eqz p1, :cond_f

    .line 131
    iput-boolean v7, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVE:Z

    :cond_f
    const/4 p1, 0x4

    .line 133
    new-array p1, p1, [Landroid/graphics/drawable/Drawable;

    aput-object v0, p1, v7

    aput-object v3, p1, v1

    const/4 p2, 0x2

    aput-object v4, p1, p2

    const/4 p2, 0x3

    aput-object v5, p1, p2

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->a([Landroid/graphics/drawable/Drawable;)V

    .line 135
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVH:Z

    if-eqz p1, :cond_10

    .line 136
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 137
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setSingleLine(Z)V

    :cond_10
    return-void
.end method


# virtual methods
.method public aur()Z
    .locals 1

    .line 299
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVz:Z

    return v0
.end method

.method protected drawableStateChanged()V
    .locals 5

    .line 348
    invoke-super {p0}, Landroid/support/v7/widget/AppCompatTextView;->drawableStateChanged()V

    .line 350
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVz:Z

    if-eqz v0, :cond_2

    .line 351
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 354
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    if-eqz v4, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-eqz v2, :cond_2

    .line 362
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->auq()V

    :cond_2
    return-void
.end method

.method public getDrawableCompatTint()Landroid/content/res/ColorStateList;
    .locals 1

    .line 311
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVA:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public isFocused()Z
    .locals 1

    .line 369
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVH:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    .line 372
    :cond_0
    invoke-super {p0}, Landroid/support/v7/widget/AppCompatTextView;->isFocused()Z

    move-result v0

    return v0
.end method

.method public setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p4    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 378
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/AppCompatTextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 379
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->auq()V

    return-void
.end method

.method public setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p4    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 385
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/AppCompatTextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 386
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->auq()V

    return-void
.end method

.method public setDrawableTint(I)V
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 317
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVA:Landroid/content/res/ColorStateList;

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-void

    .line 319
    :cond_0
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVA:Landroid/content/res/ColorStateList;

    .line 320
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->auq()V

    return-void
.end method

.method public setDrawableTint(Landroid/content/res/ColorStateList;)V
    .locals 1
    .param p1    # Landroid/content/res/ColorStateList;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 324
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVA:Landroid/content/res/ColorStateList;

    if-ne v0, p1, :cond_0

    return-void

    .line 326
    :cond_0
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVA:Landroid/content/res/ColorStateList;

    .line 327
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->auq()V

    return-void
.end method

.method public setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V
    .locals 4

    .line 220
    invoke-super {p0, p1, p2}, Landroid/support/v7/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 222
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVB:Z

    if-nez p1, :cond_0

    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVC:Z

    if-eqz p1, :cond_2

    .line 223
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/4 p2, 0x0

    .line 224
    aget-object v0, p1, p2

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-nez v0, :cond_1

    aget-object v0, p1, v3

    if-nez v0, :cond_1

    aget-object v0, p1, v2

    if-nez v0, :cond_1

    aget-object v0, p1, v1

    if-nez v0, :cond_1

    return-void

    .line 227
    :cond_1
    aget-object p2, p1, p2

    aget-object v0, p1, v3

    aget-object v2, p1, v2

    aget-object p1, p1, v1

    invoke-direct {p0, p2, v0, v2, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->a(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    :cond_2
    return-void
.end method

.method public setTextColor(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 284
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatTextView;->setTextColor(I)V

    .line 286
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->auq()V

    return-void
.end method

.method public setTintDrawableInTextColor(Z)V
    .locals 1

    .line 303
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVz:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 306
    :cond_0
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->cVz:Z

    .line 307
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->auq()V

    return-void
.end method
