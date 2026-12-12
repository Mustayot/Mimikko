.class public Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;
.super Lskin/support/widget/SkinCompatButton;
.source "StateButton.java"


# instance fields
.field private cWd:I

.field private cWe:I

.field private cWf:I

.field cWg:Landroid/content/res/ColorStateList;

.field private cWh:Z

.field private cWi:F

.field private cWj:F

.field private cWk:I

.field private cWl:I

.field private cWm:I

.field private cWn:I

.field private cWo:I

.field private cWp:I

.field private cWq:I

.field private cWr:I

.field private cWs:I

.field private cWt:Landroid/graphics/drawable/GradientDrawable;

.field private cWu:Landroid/graphics/drawable/GradientDrawable;

.field private cWv:Landroid/graphics/drawable/GradientDrawable;

.field private cWw:[[I

.field cWx:Landroid/graphics/drawable/StateListDrawable;

.field private mDuration:I

.field private mRadius:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 64
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 68
    sget v0, Landroid/support/v7/appcompat/R$attr;->buttonStyle:I

    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 72
    invoke-direct {p0, p1, p2, p3}, Lskin/support/widget/SkinCompatButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 28
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWd:I

    .line 29
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWe:I

    .line 30
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWf:I

    .line 34
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->mDuration:I

    const/4 p3, 0x0

    .line 37
    iput p3, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->mRadius:F

    .line 41
    iput p3, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWi:F

    .line 42
    iput p3, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWj:F

    .line 43
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWk:I

    .line 44
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWl:I

    .line 45
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWm:I

    .line 46
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWn:I

    .line 47
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWo:I

    .line 48
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWp:I

    .line 51
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWq:I

    .line 52
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWr:I

    .line 53
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWs:I

    .line 73
    invoke-direct {p0, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->setup(Landroid/util/AttributeSet;)V

    return-void
.end method

.method private a(Landroid/graphics/drawable/GradientDrawable;II)V
    .locals 2

    .line 223
    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWi:F

    iget v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWj:F

    invoke-virtual {p1, p3, p2, v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(IIFF)V

    return-void
.end method

.method private auC()V
    .locals 3

    .line 217
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWt:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWn:I

    iget v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWk:I

    invoke-direct {p0, v0, v1, v2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->a(Landroid/graphics/drawable/GradientDrawable;II)V

    .line 218
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWu:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWo:I

    iget v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWl:I

    invoke-direct {p0, v0, v1, v2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->a(Landroid/graphics/drawable/GradientDrawable;II)V

    .line 219
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWv:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWp:I

    iget v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWm:I

    invoke-direct {p0, v0, v1, v2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->a(Landroid/graphics/drawable/GradientDrawable;II)V

    return-void
.end method

.method private auD()V
    .locals 3

    const/4 v0, 0x4

    .line 284
    new-array v0, v0, [I

    iget v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWe:I

    const/4 v2, 0x0

    aput v1, v0, v2

    iget v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWe:I

    const/4 v2, 0x1

    aput v1, v0, v2

    iget v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWd:I

    const/4 v2, 0x2

    aput v1, v0, v2

    iget v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWf:I

    const/4 v2, 0x3

    aput v1, v0, v2

    .line 285
    new-instance v1, Landroid/content/res/ColorStateList;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWw:[[I

    invoke-direct {v1, v2, v0}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    iput-object v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWg:Landroid/content/res/ColorStateList;

    .line 286
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWg:Landroid/content/res/ColorStateList;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->setTextColor(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method private setup(Landroid/util/AttributeSet;)V
    .locals 9

    const/4 v0, 0x4

    .line 78
    new-array v0, v0, [[I

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWw:[[I

    .line 80
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 81
    instance-of v1, v0, Landroid/graphics/drawable/StateListDrawable;

    if-eqz v1, :cond_0

    .line 82
    check-cast v0, Landroid/graphics/drawable/StateListDrawable;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWx:Landroid/graphics/drawable/StateListDrawable;

    goto :goto_0

    .line 84
    :cond_0
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWx:Landroid/graphics/drawable/StateListDrawable;

    .line 87
    :goto_0
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWt:Landroid/graphics/drawable/GradientDrawable;

    .line 88
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWu:Landroid/graphics/drawable/GradientDrawable;

    .line 89
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWv:Landroid/graphics/drawable/GradientDrawable;

    .line 92
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWw:[[I

    const/4 v1, 0x2

    new-array v2, v1, [I

    fill-array-data v2, :array_0

    const/4 v3, 0x0

    aput-object v2, v0, v3

    .line 93
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWw:[[I

    new-array v2, v1, [I

    fill-array-data v2, :array_1

    const/4 v4, 0x1

    aput-object v2, v0, v4

    .line 94
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWw:[[I

    new-array v2, v4, [I

    const v5, -0x101009e

    aput v5, v2, v3

    const/4 v5, 0x3

    aput-object v2, v0, v5

    .line 95
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWw:[[I

    new-array v2, v4, [I

    const v6, 0x101009e

    aput v6, v2, v3

    aput-object v2, v0, v1

    .line 97
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v2, Ldef/bic$o;->StateButton:[I

    invoke-virtual {v0, p1, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 101
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWg:Landroid/content/res/ColorStateList;

    .line 102
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWg:Landroid/content/res/ColorStateList;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWw:[[I

    aget-object v2, v2, v1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->getCurrentTextColor()I

    move-result v6

    invoke-virtual {v0, v2, v6}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v0

    .line 103
    iget-object v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWg:Landroid/content/res/ColorStateList;

    iget-object v6, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWw:[[I

    aget-object v6, v6, v3

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->getCurrentTextColor()I

    move-result v7

    invoke-virtual {v2, v6, v7}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v2

    .line 104
    iget-object v6, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWg:Landroid/content/res/ColorStateList;

    iget-object v7, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWw:[[I

    aget-object v7, v7, v5

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->getCurrentTextColor()I

    move-result v8

    invoke-virtual {v6, v7, v8}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v6

    .line 105
    sget v7, Ldef/bic$o;->StateButton_normalTextColor:I

    invoke-virtual {p1, v7, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWd:I

    .line 106
    sget v0, Ldef/bic$o;->StateButton_pressedTextColor:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWe:I

    .line 107
    sget v0, Ldef/bic$o;->StateButton_unableTextColor:I

    invoke-virtual {p1, v0, v6}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWf:I

    .line 108
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->auD()V

    .line 111
    sget v0, Ldef/bic$o;->StateButton_animationDuration:I

    iget v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->mDuration:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->mDuration:I

    .line 112
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWx:Landroid/graphics/drawable/StateListDrawable;

    iget v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->mDuration:I

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/StateListDrawable;->setEnterFadeDuration(I)V

    .line 113
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWx:Landroid/graphics/drawable/StateListDrawable;

    iget v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->mDuration:I

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/StateListDrawable;->setExitFadeDuration(I)V

    .line 116
    sget v0, Ldef/bic$o;->StateButton_normalBackgroundColor:I

    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWq:I

    .line 117
    sget v0, Ldef/bic$o;->StateButton_pressedBackgroundColor:I

    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWr:I

    .line 118
    sget v0, Ldef/bic$o;->StateButton_unableBackgroundColor:I

    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWs:I

    .line 119
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWt:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWq:I

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 120
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWu:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWr:I

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 121
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWv:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWs:I

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 124
    sget v0, Ldef/bic$o;->StateButton_radius:I

    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->mRadius:F

    .line 125
    sget v0, Ldef/bic$o;->StateButton_round:I

    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWh:Z

    .line 126
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWt:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->mRadius:F

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 127
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWu:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->mRadius:F

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 128
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWv:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->mRadius:F

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 131
    sget v0, Ldef/bic$o;->StateButton_strokeDashWidth:I

    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWi:F

    .line 132
    sget v0, Ldef/bic$o;->StateButton_strokeDashWidth:I

    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWj:F

    .line 133
    sget v0, Ldef/bic$o;->StateButton_normalStrokeWidth:I

    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWk:I

    .line 134
    sget v0, Ldef/bic$o;->StateButton_pressedStrokeWidth:I

    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWl:I

    .line 135
    sget v0, Ldef/bic$o;->StateButton_unableStrokeWidth:I

    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWm:I

    .line 136
    sget v0, Ldef/bic$o;->StateButton_normalStrokeColor:I

    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWn:I

    .line 137
    sget v0, Ldef/bic$o;->StateButton_pressedStrokeColor:I

    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWo:I

    .line 138
    sget v0, Ldef/bic$o;->StateButton_unableStrokeColor:I

    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWp:I

    .line 139
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->auC()V

    .line 142
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWx:Landroid/graphics/drawable/StateListDrawable;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWw:[[I

    aget-object v2, v2, v3

    iget-object v3, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWu:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v2, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 143
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWx:Landroid/graphics/drawable/StateListDrawable;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWw:[[I

    aget-object v2, v2, v4

    iget-object v3, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWu:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v2, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 144
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWx:Landroid/graphics/drawable/StateListDrawable;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWw:[[I

    aget-object v2, v2, v5

    iget-object v3, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWv:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v2, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 145
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWx:Landroid/graphics/drawable/StateListDrawable;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWw:[[I

    aget-object v1, v2, v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWt:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 147
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_1

    .line 148
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWx:Landroid/graphics/drawable/StateListDrawable;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 150
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWt:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 152
    :goto_1
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :array_0
    .array-data 4
        0x101009e
        0x10100a7
    .end array-data

    :array_1
    .array-data 4
        0x101009e
        0x101009c
    .end array-data
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 0

    .line 158
    invoke-super {p0, p1, p2}, Lskin/support/widget/SkinCompatButton;->onMeasure(II)V

    .line 159
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWh:Z

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->setRound(Z)V

    return-void
.end method

.method public setAnimationDuration(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
        .end annotation
    .end param

    .line 277
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->mDuration:I

    .line 278
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWx:Landroid/graphics/drawable/StateListDrawable;

    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->mDuration:I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/StateListDrawable;->setEnterFadeDuration(I)V

    return-void
.end method

.method public setNormalBackgroundColor(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 261
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWq:I

    .line 262
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWt:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWq:I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    return-void
.end method

.method public setNormalStrokeColor(I)V
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 165
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWn:I

    .line 166
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWt:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWn:I

    iget v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWk:I

    invoke-direct {p0, p1, v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->a(Landroid/graphics/drawable/GradientDrawable;II)V

    return-void
.end method

.method public setNormalStrokeWidth(I)V
    .locals 2

    .line 189
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWk:I

    .line 190
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWt:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWn:I

    iget v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWk:I

    invoke-direct {p0, p1, v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->a(Landroid/graphics/drawable/GradientDrawable;II)V

    return-void
.end method

.method public setNormalTextColor(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 297
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWd:I

    .line 298
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->auD()V

    return-void
.end method

.method public setPressedBackgroundColor(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 266
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWr:I

    .line 267
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWu:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWr:I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    return-void
.end method

.method public setPressedStrokeColor(I)V
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 170
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWo:I

    .line 171
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWu:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWo:I

    iget v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWl:I

    invoke-direct {p0, p1, v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->a(Landroid/graphics/drawable/GradientDrawable;II)V

    return-void
.end method

.method public setPressedStrokeWidth(I)V
    .locals 2

    .line 194
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWl:I

    .line 195
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWu:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWo:I

    iget v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWl:I

    invoke-direct {p0, p1, v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->a(Landroid/graphics/drawable/GradientDrawable;II)V

    return-void
.end method

.method public setPressedTextColor(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 303
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWe:I

    .line 304
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->auD()V

    return-void
.end method

.method public setRadius(F)V
    .locals 1
    .param p1    # F
        .annotation build Landroid/support/annotation/FloatRange;
            from = 0.0
        .end annotation
    .end param

    .line 229
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->mRadius:F

    .line 230
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWt:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->mRadius:F

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 231
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWu:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->mRadius:F

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 232
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWv:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->mRadius:F

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-void
.end method

.method public setRadius([F)V
    .locals 1

    .line 244
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWt:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 245
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWu:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 246
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWv:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    return-void
.end method

.method public setRound(Z)V
    .locals 1

    .line 236
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWh:Z

    .line 237
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->getMeasuredHeight()I

    move-result p1

    .line 238
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWh:Z

    if-eqz v0, :cond_0

    int-to-float p1, p1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    .line 239
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->setRadius(F)V

    :cond_0
    return-void
.end method

.method public setStateBackgroundColor(III)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p3    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 252
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWr:I

    .line 253
    iput p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWq:I

    .line 254
    iput p3, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWs:I

    .line 255
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWt:Landroid/graphics/drawable/GradientDrawable;

    iget p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWq:I

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 256
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWu:Landroid/graphics/drawable/GradientDrawable;

    iget p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWr:I

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 257
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWv:Landroid/graphics/drawable/GradientDrawable;

    iget p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWs:I

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    return-void
.end method

.method public setStateStrokeColor(III)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p3    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 180
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWn:I

    .line 181
    iput p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWo:I

    .line 182
    iput p3, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWp:I

    .line 183
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->auC()V

    return-void
.end method

.method public setStateStrokeWidth(III)V
    .locals 0

    .line 204
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWk:I

    .line 205
    iput p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWl:I

    .line 206
    iput p3, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWm:I

    .line 207
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->auC()V

    return-void
.end method

.method public setStateTextColor(III)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p3    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 290
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWd:I

    .line 291
    iput p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWe:I

    .line 292
    iput p3, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWf:I

    .line 293
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->auD()V

    return-void
.end method

.method public setStrokeDash(FF)V
    .locals 0

    .line 211
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWi:F

    .line 212
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWj:F

    .line 213
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->auC()V

    return-void
.end method

.method public setUnableBackgroundColor(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 271
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWs:I

    .line 272
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWv:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWs:I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    return-void
.end method

.method public setUnableStrokeColor(I)V
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 175
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWp:I

    .line 176
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWv:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWp:I

    iget v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWm:I

    invoke-direct {p0, p1, v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->a(Landroid/graphics/drawable/GradientDrawable;II)V

    return-void
.end method

.method public setUnableStrokeWidth(I)V
    .locals 2

    .line 199
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWm:I

    .line 200
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWv:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWp:I

    iget v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWm:I

    invoke-direct {p0, p1, v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->a(Landroid/graphics/drawable/GradientDrawable;II)V

    return-void
.end method

.method public setUnableTextColor(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 308
    iput p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->cWf:I

    .line 309
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/button/StateButton;->auD()V

    return-void
.end method
