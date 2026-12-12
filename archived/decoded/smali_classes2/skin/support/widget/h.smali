.class public Lskin/support/widget/h;
.super Lskin/support/widget/c;
.source "SkinCompatTextHelper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "h"


# instance fields
.field private ehs:I

.field private eip:I

.field protected eiq:I

.field protected eir:I

.field protected eis:I

.field protected eit:I

.field final mView:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/widget/TextView;)V
    .locals 1

    .line 38
    invoke-direct {p0}, Lskin/support/widget/c;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput v0, p0, Lskin/support/widget/h;->ehs:I

    .line 32
    iput v0, p0, Lskin/support/widget/h;->eip:I

    .line 33
    iput v0, p0, Lskin/support/widget/h;->eiq:I

    .line 34
    iput v0, p0, Lskin/support/widget/h;->eir:I

    .line 35
    iput v0, p0, Lskin/support/widget/h;->eis:I

    .line 36
    iput v0, p0, Lskin/support/widget/h;->eit:I

    .line 39
    iput-object p1, p0, Lskin/support/widget/h;->mView:Landroid/widget/TextView;

    return-void
.end method

.method private bcv()V
    .locals 2

    .line 102
    iget v0, p0, Lskin/support/widget/h;->eip:I

    invoke-static {v0}, Lskin/support/widget/h;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/widget/h;->eip:I

    .line 103
    iget v0, p0, Lskin/support/widget/h;->eip:I

    sget v1, Ldef/clm$d;->abc_hint_foreground_material_light:I

    if-ne v0, v1, :cond_0

    return-void

    .line 106
    :cond_0
    iget v0, p0, Lskin/support/widget/h;->eip:I

    if-eqz v0, :cond_1

    .line 110
    :try_start_0
    iget-object v0, p0, Lskin/support/widget/h;->mView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/widget/h;->eip:I

    invoke-static {v0, v1}, Ldef/clw;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v0

    .line 111
    iget-object v1, p0, Lskin/support/widget/h;->mView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setHintTextColor(Landroid/content/res/ColorStateList;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method private bcw()V
    .locals 2

    .line 118
    iget v0, p0, Lskin/support/widget/h;->ehs:I

    invoke-static {v0}, Lskin/support/widget/h;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/widget/h;->ehs:I

    .line 119
    iget v0, p0, Lskin/support/widget/h;->ehs:I

    sget v1, Ldef/clm$d;->abc_primary_text_disable_only_material_light:I

    if-eq v0, v1, :cond_2

    iget v0, p0, Lskin/support/widget/h;->ehs:I

    sget v1, Ldef/clm$d;->abc_secondary_text_material_light:I

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 123
    :cond_0
    iget v0, p0, Lskin/support/widget/h;->ehs:I

    if-eqz v0, :cond_1

    .line 127
    :try_start_0
    iget-object v0, p0, Lskin/support/widget/h;->mView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/widget/h;->ehs:I

    invoke-static {v0, v1}, Ldef/clw;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object v0

    .line 128
    iget-object v1, p0, Lskin/support/widget/h;->mView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method public static u(Landroid/widget/TextView;)Lskin/support/widget/h;
    .locals 2

    .line 23
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x11

    if-lt v0, v1, :cond_0

    .line 24
    new-instance v0, Lskin/support/widget/i;

    invoke-direct {v0, p0}, Lskin/support/widget/i;-><init>(Landroid/widget/TextView;)V

    return-object v0

    .line 26
    :cond_0
    new-instance v0, Lskin/support/widget/h;

    invoke-direct {v0, p0}, Lskin/support/widget/h;-><init>(Landroid/widget/TextView;)V

    return-object v0
.end method


# virtual methods
.method public aeq()V
    .locals 0

    .line 187
    invoke-virtual {p0}, Lskin/support/widget/h;->bcx()V

    .line 188
    invoke-direct {p0}, Lskin/support/widget/h;->bcw()V

    .line 189
    invoke-direct {p0}, Lskin/support/widget/h;->bcv()V

    return-void
.end method

.method protected bcx()V
    .locals 0

    .line 153
    invoke-virtual {p0}, Lskin/support/widget/h;->bcy()V

    return-void
.end method

.method protected bcy()V
    .locals 5

    .line 158
    iget v0, p0, Lskin/support/widget/h;->eir:I

    invoke-static {v0}, Lskin/support/widget/h;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/widget/h;->eir:I

    .line 159
    iget v0, p0, Lskin/support/widget/h;->eir:I

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 160
    iget-object v0, p0, Lskin/support/widget/h;->mView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v2, p0, Lskin/support/widget/h;->eir:I

    invoke-static {v0, v2}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 162
    :goto_0
    iget v2, p0, Lskin/support/widget/h;->eit:I

    invoke-static {v2}, Lskin/support/widget/h;->tq(I)I

    move-result v2

    iput v2, p0, Lskin/support/widget/h;->eit:I

    .line 163
    iget v2, p0, Lskin/support/widget/h;->eit:I

    if-eqz v2, :cond_1

    .line 164
    iget-object v2, p0, Lskin/support/widget/h;->mView:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v3, p0, Lskin/support/widget/h;->eit:I

    invoke-static {v2, v3}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    goto :goto_1

    :cond_1
    move-object v2, v1

    .line 166
    :goto_1
    iget v3, p0, Lskin/support/widget/h;->eis:I

    invoke-static {v3}, Lskin/support/widget/h;->tq(I)I

    move-result v3

    iput v3, p0, Lskin/support/widget/h;->eis:I

    .line 167
    iget v3, p0, Lskin/support/widget/h;->eis:I

    if-eqz v3, :cond_2

    .line 168
    iget-object v3, p0, Lskin/support/widget/h;->mView:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v3

    iget v4, p0, Lskin/support/widget/h;->eis:I

    invoke-static {v3, v4}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    goto :goto_2

    :cond_2
    move-object v3, v1

    .line 170
    :goto_2
    iget v4, p0, Lskin/support/widget/h;->eiq:I

    invoke-static {v4}, Lskin/support/widget/h;->tq(I)I

    move-result v4

    iput v4, p0, Lskin/support/widget/h;->eiq:I

    .line 171
    iget v4, p0, Lskin/support/widget/h;->eiq:I

    if-eqz v4, :cond_3

    .line 172
    iget-object v1, p0, Lskin/support/widget/h;->mView:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v4, p0, Lskin/support/widget/h;->eiq:I

    invoke-static {v1, v4}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 174
    :cond_3
    iget v4, p0, Lskin/support/widget/h;->eir:I

    if-nez v4, :cond_4

    iget v4, p0, Lskin/support/widget/h;->eit:I

    if-nez v4, :cond_4

    iget v4, p0, Lskin/support/widget/h;->eis:I

    if-nez v4, :cond_4

    iget v4, p0, Lskin/support/widget/h;->eiq:I

    if-eqz v4, :cond_5

    .line 178
    :cond_4
    iget-object v4, p0, Lskin/support/widget/h;->mView:Landroid/widget/TextView;

    invoke-virtual {v4, v0, v2, v3, v1}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    :cond_5
    return-void
.end method

.method public getTextColorResId()I
    .locals 1

    .line 183
    iget v0, p0, Lskin/support/widget/h;->ehs:I

    return v0
.end method

.method public loadFromAttributes(Landroid/util/AttributeSet;I)V
    .locals 5

    .line 43
    iget-object v0, p0, Lskin/support/widget/h;->mView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 46
    sget-object v1, Ldef/clm$l;->SkinCompatTextHelper:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, p2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 47
    sget v3, Ldef/clm$l;->SkinCompatTextHelper_android_textAppearance:I

    invoke-virtual {v1, v3, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    .line 49
    sget v4, Ldef/clm$l;->SkinCompatTextHelper_android_drawableLeft:I

    invoke-virtual {v1, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 50
    sget v4, Ldef/clm$l;->SkinCompatTextHelper_android_drawableLeft:I

    invoke-virtual {v1, v4, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v4

    iput v4, p0, Lskin/support/widget/h;->eir:I

    .line 52
    :cond_0
    sget v4, Ldef/clm$l;->SkinCompatTextHelper_android_drawableTop:I

    invoke-virtual {v1, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 53
    sget v4, Ldef/clm$l;->SkinCompatTextHelper_android_drawableTop:I

    invoke-virtual {v1, v4, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v4

    iput v4, p0, Lskin/support/widget/h;->eit:I

    .line 55
    :cond_1
    sget v4, Ldef/clm$l;->SkinCompatTextHelper_android_drawableRight:I

    invoke-virtual {v1, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 56
    sget v4, Ldef/clm$l;->SkinCompatTextHelper_android_drawableRight:I

    invoke-virtual {v1, v4, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v4

    iput v4, p0, Lskin/support/widget/h;->eis:I

    .line 58
    :cond_2
    sget v4, Ldef/clm$l;->SkinCompatTextHelper_android_drawableBottom:I

    invoke-virtual {v1, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 59
    sget v4, Ldef/clm$l;->SkinCompatTextHelper_android_drawableBottom:I

    invoke-virtual {v1, v4, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v4

    iput v4, p0, Lskin/support/widget/h;->eiq:I

    .line 61
    :cond_3
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    if-eqz v3, :cond_6

    .line 64
    sget-object v1, Ldef/clm$l;->SkinTextAppearance:[I

    invoke-virtual {v0, v3, v1}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 65
    sget v3, Ldef/clm$l;->SkinTextAppearance_android_textColor:I

    invoke-virtual {v1, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 66
    sget v3, Ldef/clm$l;->SkinTextAppearance_android_textColor:I

    invoke-virtual {v1, v3, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    iput v3, p0, Lskin/support/widget/h;->ehs:I

    .line 68
    :cond_4
    sget v3, Ldef/clm$l;->SkinTextAppearance_android_textColorHint:I

    invoke-virtual {v1, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 69
    sget v3, Ldef/clm$l;->SkinTextAppearance_android_textColorHint:I

    invoke-virtual {v1, v3, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    iput v3, p0, Lskin/support/widget/h;->eip:I

    .line 72
    :cond_5
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 76
    :cond_6
    sget-object v1, Ldef/clm$l;->SkinTextAppearance:[I

    invoke-virtual {v0, p1, v1, p2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 77
    sget p2, Ldef/clm$l;->SkinTextAppearance_android_textColor:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 78
    sget p2, Ldef/clm$l;->SkinTextAppearance_android_textColor:I

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lskin/support/widget/h;->ehs:I

    .line 80
    :cond_7
    sget p2, Ldef/clm$l;->SkinTextAppearance_android_textColorHint:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_8

    .line 81
    sget p2, Ldef/clm$l;->SkinTextAppearance_android_textColorHint:I

    invoke-virtual {p1, p2, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lskin/support/widget/h;->eip:I

    .line 84
    :cond_8
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 85
    invoke-virtual {p0}, Lskin/support/widget/h;->aeq()V

    return-void
.end method

.method public onSetTextAppearance(Landroid/content/Context;I)V
    .locals 1

    .line 89
    sget-object v0, Ldef/clm$l;->SkinTextAppearance:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 90
    sget p2, Ldef/clm$l;->SkinTextAppearance_android_textColor:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 91
    sget p2, Ldef/clm$l;->SkinTextAppearance_android_textColor:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lskin/support/widget/h;->ehs:I

    .line 93
    :cond_0
    sget p2, Ldef/clm$l;->SkinTextAppearance_android_textColorHint:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 94
    sget p2, Ldef/clm$l;->SkinTextAppearance_android_textColorHint:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lskin/support/widget/h;->eip:I

    .line 96
    :cond_1
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 97
    invoke-direct {p0}, Lskin/support/widget/h;->bcw()V

    .line 98
    invoke-direct {p0}, Lskin/support/widget/h;->bcv()V

    return-void
.end method

.method public v(IIII)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .param p3    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .param p4    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 136
    iput p1, p0, Lskin/support/widget/h;->eir:I

    .line 137
    iput p2, p0, Lskin/support/widget/h;->eit:I

    .line 138
    iput p3, p0, Lskin/support/widget/h;->eis:I

    .line 139
    iput p4, p0, Lskin/support/widget/h;->eiq:I

    .line 140
    invoke-virtual {p0}, Lskin/support/widget/h;->bcx()V

    return-void
.end method

.method public w(IIII)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .param p3    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .param p4    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 145
    iput p1, p0, Lskin/support/widget/h;->eir:I

    .line 146
    iput p2, p0, Lskin/support/widget/h;->eit:I

    .line 147
    iput p3, p0, Lskin/support/widget/h;->eis:I

    .line 148
    iput p4, p0, Lskin/support/widget/h;->eiq:I

    .line 149
    invoke-virtual {p0}, Lskin/support/widget/h;->bcy()V

    return-void
.end method
