.class public Lskin/support/widget/i;
.super Lskin/support/widget/h;
.source "SkinCompatTextHelperV17.java"


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x11
.end annotation

.annotation build Landroid/support/annotation/RequiresApi;
    value = 0x11
.end annotation


# instance fields
.field private eiu:I

.field private eiv:I


# direct methods
.method public constructor <init>(Landroid/widget/TextView;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lskin/support/widget/h;-><init>(Landroid/widget/TextView;)V

    const/4 p1, 0x0

    .line 22
    iput p1, p0, Lskin/support/widget/i;->eiu:I

    .line 23
    iput p1, p0, Lskin/support/widget/i;->eiv:I

    return-void
.end method


# virtual methods
.method protected bcx()V
    .locals 7

    .line 60
    iget v0, p0, Lskin/support/widget/i;->eir:I

    invoke-static {v0}, Lskin/support/widget/i;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/widget/i;->eir:I

    .line 61
    iget v0, p0, Lskin/support/widget/i;->eir:I

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 62
    iget-object v0, p0, Lskin/support/widget/i;->mView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v2, p0, Lskin/support/widget/i;->eir:I

    invoke-static {v0, v2}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 64
    :goto_0
    iget v2, p0, Lskin/support/widget/i;->eit:I

    invoke-static {v2}, Lskin/support/widget/i;->tq(I)I

    move-result v2

    iput v2, p0, Lskin/support/widget/i;->eit:I

    .line 65
    iget v2, p0, Lskin/support/widget/i;->eit:I

    if-eqz v2, :cond_1

    .line 66
    iget-object v2, p0, Lskin/support/widget/i;->mView:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v3, p0, Lskin/support/widget/i;->eit:I

    invoke-static {v2, v3}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    goto :goto_1

    :cond_1
    move-object v2, v1

    .line 68
    :goto_1
    iget v3, p0, Lskin/support/widget/i;->eis:I

    invoke-static {v3}, Lskin/support/widget/i;->tq(I)I

    move-result v3

    iput v3, p0, Lskin/support/widget/i;->eis:I

    .line 69
    iget v3, p0, Lskin/support/widget/i;->eis:I

    if-eqz v3, :cond_2

    .line 70
    iget-object v3, p0, Lskin/support/widget/i;->mView:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v3

    iget v4, p0, Lskin/support/widget/i;->eis:I

    invoke-static {v3, v4}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    goto :goto_2

    :cond_2
    move-object v3, v1

    .line 72
    :goto_2
    iget v4, p0, Lskin/support/widget/i;->eiq:I

    invoke-static {v4}, Lskin/support/widget/i;->tq(I)I

    move-result v4

    iput v4, p0, Lskin/support/widget/i;->eiq:I

    .line 73
    iget v4, p0, Lskin/support/widget/i;->eiq:I

    if-eqz v4, :cond_3

    .line 74
    iget-object v4, p0, Lskin/support/widget/i;->mView:Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v4

    iget v5, p0, Lskin/support/widget/i;->eiq:I

    invoke-static {v4, v5}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    goto :goto_3

    :cond_3
    move-object v4, v1

    .line 76
    :goto_3
    iget v5, p0, Lskin/support/widget/i;->eiu:I

    if-eqz v5, :cond_4

    .line 77
    iget-object v5, p0, Lskin/support/widget/i;->mView:Landroid/widget/TextView;

    invoke-virtual {v5}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v5

    iget v6, p0, Lskin/support/widget/i;->eiu:I

    invoke-static {v5, v6}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    goto :goto_4

    :cond_4
    move-object v5, v1

    :goto_4
    if-nez v5, :cond_5

    goto :goto_5

    :cond_5
    move-object v0, v5

    .line 82
    :goto_5
    iget v5, p0, Lskin/support/widget/i;->eiv:I

    if-eqz v5, :cond_6

    .line 83
    iget-object v1, p0, Lskin/support/widget/i;->mView:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v5, p0, Lskin/support/widget/i;->eiv:I

    invoke-static {v1, v5}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :cond_6
    if-nez v1, :cond_7

    move-object v1, v3

    .line 88
    :cond_7
    iget v3, p0, Lskin/support/widget/i;->eir:I

    if-nez v3, :cond_8

    iget v3, p0, Lskin/support/widget/i;->eit:I

    if-nez v3, :cond_8

    iget v3, p0, Lskin/support/widget/i;->eis:I

    if-nez v3, :cond_8

    iget v3, p0, Lskin/support/widget/i;->eiq:I

    if-nez v3, :cond_8

    iget v3, p0, Lskin/support/widget/i;->eiu:I

    if-nez v3, :cond_8

    iget v3, p0, Lskin/support/widget/i;->eiv:I

    if-eqz v3, :cond_9

    .line 94
    :cond_8
    iget-object v3, p0, Lskin/support/widget/i;->mView:Landroid/widget/TextView;

    invoke-virtual {v3, v0, v2, v1, v4}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    :cond_9
    return-void
.end method

.method public loadFromAttributes(Landroid/util/AttributeSet;I)V
    .locals 3

    .line 31
    iget-object v0, p0, Lskin/support/widget/i;->mView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 33
    sget-object v1, Ldef/clm$l;->SkinCompatTextHelper:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, p2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 35
    sget v1, Ldef/clm$l;->SkinCompatTextHelper_android_drawableStart:I

    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 36
    sget v1, Ldef/clm$l;->SkinCompatTextHelper_android_drawableStart:I

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v1

    iput v1, p0, Lskin/support/widget/i;->eiu:I

    .line 37
    iget v1, p0, Lskin/support/widget/i;->eiu:I

    invoke-static {v1}, Lskin/support/widget/c;->tq(I)I

    move-result v1

    iput v1, p0, Lskin/support/widget/i;->eiu:I

    .line 39
    :cond_0
    sget v1, Ldef/clm$l;->SkinCompatTextHelper_android_drawableEnd:I

    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 40
    sget v1, Ldef/clm$l;->SkinCompatTextHelper_android_drawableEnd:I

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v1

    iput v1, p0, Lskin/support/widget/i;->eiv:I

    .line 41
    iget v1, p0, Lskin/support/widget/i;->eiv:I

    invoke-static {v1}, Lskin/support/widget/c;->tq(I)I

    move-result v1

    iput v1, p0, Lskin/support/widget/i;->eiv:I

    .line 43
    :cond_1
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 44
    invoke-super {p0, p1, p2}, Lskin/support/widget/h;->loadFromAttributes(Landroid/util/AttributeSet;I)V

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

    .line 49
    iput p1, p0, Lskin/support/widget/i;->eiu:I

    .line 50
    iput p2, p0, Lskin/support/widget/i;->eit:I

    .line 51
    iput p3, p0, Lskin/support/widget/i;->eiv:I

    .line 52
    iput p4, p0, Lskin/support/widget/i;->eiq:I

    .line 53
    invoke-virtual {p0}, Lskin/support/widget/i;->bcx()V

    return-void
.end method
