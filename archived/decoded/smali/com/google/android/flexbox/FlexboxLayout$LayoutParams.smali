.class public Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;
.super Landroid/view/ViewGroup$MarginLayoutParams;
.source "FlexboxLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/flexbox/FlexboxLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LayoutParams"
.end annotation


# static fields
.field private static final MAX_SIZE:I = 0xffffff

.field private static final aTS:I = 0x1

.field private static final aTT:F = 0.0f

.field private static final aTU:F = 1.0f

.field public static final aTV:F = -1.0f

.field public static final aTW:I = -0x1

.field public static final aTX:I = 0x0

.field public static final aTY:I = 0x1

.field public static final aTZ:I = 0x2

.field public static final aUa:I = 0x3

.field public static final aUb:I = 0x4


# instance fields
.field public aUc:F

.field public aUd:F

.field public aUe:I

.field public aUf:F

.field public aUg:Z

.field public maxHeight:I

.field public maxWidth:I

.field public minHeight:I

.field public minWidth:I

.field public order:I


# direct methods
.method public constructor <init>(II)V
    .locals 1

    .line 2047
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-direct {p0, v0}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    .line 1929
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->order:I

    const/4 p1, 0x0

    .line 1936
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUc:F

    const/high16 p1, 0x3f800000    # 1.0f

    .line 1943
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUd:F

    const/4 p1, -0x1

    .line 1955
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUe:I

    const/high16 p1, -0x40800000    # -1.0f

    .line 1967
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUf:F

    const p1, 0xffffff

    .line 1982
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxWidth:I

    .line 1987
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxHeight:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 7

    .line 2002
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x1

    .line 1929
    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->order:I

    const/4 v1, 0x0

    .line 1936
    iput v1, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUc:F

    const/high16 v2, 0x3f800000    # 1.0f

    .line 1943
    iput v2, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUd:F

    const/4 v3, -0x1

    .line 1955
    iput v3, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUe:I

    const/high16 v4, -0x40800000    # -1.0f

    .line 1967
    iput v4, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUf:F

    const v5, 0xffffff

    .line 1982
    iput v5, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxWidth:I

    .line 1987
    iput v5, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxHeight:I

    .line 2004
    sget-object v6, Lcom/google/android/flexbox/b$l;->FlexboxLayout_Layout:[I

    .line 2005
    invoke-virtual {p1, p2, v6}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 2006
    sget p2, Lcom/google/android/flexbox/b$l;->FlexboxLayout_Layout_layout_order:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->order:I

    .line 2007
    sget p2, Lcom/google/android/flexbox/b$l;->FlexboxLayout_Layout_layout_flexGrow:I

    .line 2008
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUc:F

    .line 2009
    sget p2, Lcom/google/android/flexbox/b$l;->FlexboxLayout_Layout_layout_flexShrink:I

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUd:F

    .line 2011
    sget p2, Lcom/google/android/flexbox/b$l;->FlexboxLayout_Layout_layout_alignSelf:I

    .line 2012
    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUe:I

    .line 2013
    sget p2, Lcom/google/android/flexbox/b$l;->FlexboxLayout_Layout_layout_flexBasisPercent:I

    .line 2014
    invoke-virtual {p1, p2, v0, v0, v4}, Landroid/content/res/TypedArray;->getFraction(IIIF)F

    move-result p2

    iput p2, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUf:F

    .line 2016
    sget p2, Lcom/google/android/flexbox/b$l;->FlexboxLayout_Layout_layout_minWidth:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->minWidth:I

    .line 2017
    sget p2, Lcom/google/android/flexbox/b$l;->FlexboxLayout_Layout_layout_minHeight:I

    .line 2018
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->minHeight:I

    .line 2019
    sget p2, Lcom/google/android/flexbox/b$l;->FlexboxLayout_Layout_layout_maxWidth:I

    invoke-virtual {p1, p2, v5}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxWidth:I

    .line 2021
    sget p2, Lcom/google/android/flexbox/b$l;->FlexboxLayout_Layout_layout_maxHeight:I

    invoke-virtual {p1, p2, v5}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxHeight:I

    .line 2023
    sget p2, Lcom/google/android/flexbox/b$l;->FlexboxLayout_Layout_layout_wrapBefore:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUg:Z

    .line 2024
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    .line 2043
    invoke-direct {p0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    .line 1929
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->order:I

    const/4 p1, 0x0

    .line 1936
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUc:F

    const/high16 p1, 0x3f800000    # 1.0f

    .line 1943
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUd:F

    const/4 p1, -0x1

    .line 1955
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUe:I

    const/high16 p1, -0x40800000    # -1.0f

    .line 1967
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUf:F

    const p1, 0xffffff

    .line 1982
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxWidth:I

    .line 1987
    iput p1, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxHeight:I

    return-void
.end method

.method public constructor <init>(Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;)V
    .locals 1

    .line 2028
    invoke-direct {p0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V

    const/4 v0, 0x1

    .line 1929
    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->order:I

    const/4 v0, 0x0

    .line 1936
    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUc:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1943
    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUd:F

    const/4 v0, -0x1

    .line 1955
    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUe:I

    const/high16 v0, -0x40800000    # -1.0f

    .line 1967
    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUf:F

    const v0, 0xffffff

    .line 1982
    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxWidth:I

    .line 1987
    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxHeight:I

    .line 2030
    iget v0, p1, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->order:I

    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->order:I

    .line 2031
    iget v0, p1, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUc:F

    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUc:F

    .line 2032
    iget v0, p1, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUd:F

    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUd:F

    .line 2033
    iget v0, p1, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUe:I

    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUe:I

    .line 2034
    iget v0, p1, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUf:F

    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUf:F

    .line 2035
    iget v0, p1, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->minWidth:I

    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->minWidth:I

    .line 2036
    iget v0, p1, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->minHeight:I

    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->minHeight:I

    .line 2037
    iget v0, p1, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxWidth:I

    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxWidth:I

    .line 2038
    iget v0, p1, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxHeight:I

    iput v0, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->maxHeight:I

    .line 2039
    iget-boolean p1, p1, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUg:Z

    iput-boolean p1, p0, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->aUg:Z

    return-void
.end method
