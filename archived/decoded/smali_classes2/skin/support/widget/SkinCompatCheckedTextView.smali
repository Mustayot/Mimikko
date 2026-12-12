.class public Lskin/support/widget/SkinCompatCheckedTextView;
.super Landroid/support/v7/widget/AppCompatCheckedTextView;
.source "SkinCompatCheckedTextView.java"

# interfaces
.implements Lskin/support/widget/g;


# static fields
.field private static final TINT_ATTRS:[I


# instance fields
.field private cXS:Lskin/support/widget/h;

.field private cnK:Lskin/support/widget/a;

.field private eic:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x1

    .line 20
    new-array v0, v0, [I

    const/4 v1, 0x0

    const v2, 0x1010108

    aput v2, v0, v1

    sput-object v0, Lskin/support/widget/SkinCompatCheckedTextView;->TINT_ATTRS:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 29
    invoke-direct {p0, p1, v0}, Lskin/support/widget/SkinCompatCheckedTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 33
    sget v0, Ldef/clm$b;->checkedTextViewStyle:I

    invoke-direct {p0, p1, p2, v0}, Lskin/support/widget/SkinCompatCheckedTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 37
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/AppCompatCheckedTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 23
    iput v0, p0, Lskin/support/widget/SkinCompatCheckedTextView;->eic:I

    .line 38
    new-instance v1, Lskin/support/widget/a;

    invoke-direct {v1, p0}, Lskin/support/widget/a;-><init>(Landroid/view/View;)V

    iput-object v1, p0, Lskin/support/widget/SkinCompatCheckedTextView;->cnK:Lskin/support/widget/a;

    .line 39
    iget-object v1, p0, Lskin/support/widget/SkinCompatCheckedTextView;->cnK:Lskin/support/widget/a;

    invoke-virtual {v1, p2, p3}, Lskin/support/widget/a;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    .line 40
    invoke-static {p0}, Lskin/support/widget/h;->u(Landroid/widget/TextView;)Lskin/support/widget/h;

    move-result-object v1

    iput-object v1, p0, Lskin/support/widget/SkinCompatCheckedTextView;->cXS:Lskin/support/widget/h;

    .line 41
    iget-object v1, p0, Lskin/support/widget/SkinCompatCheckedTextView;->cXS:Lskin/support/widget/h;

    invoke-virtual {v1, p2, p3}, Lskin/support/widget/h;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    .line 43
    sget-object v1, Lskin/support/widget/SkinCompatCheckedTextView;->TINT_ATTRS:[I

    invoke-virtual {p1, p2, v1, p3, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 44
    invoke-virtual {p1, v0, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lskin/support/widget/SkinCompatCheckedTextView;->eic:I

    .line 45
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 46
    invoke-direct {p0}, Lskin/support/widget/SkinCompatCheckedTextView;->bct()V

    return-void
.end method

.method private bct()V
    .locals 2

    .line 106
    iget v0, p0, Lskin/support/widget/SkinCompatCheckedTextView;->eic:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/widget/SkinCompatCheckedTextView;->eic:I

    .line 107
    iget v0, p0, Lskin/support/widget/SkinCompatCheckedTextView;->eic:I

    if-eqz v0, :cond_0

    .line 108
    invoke-virtual {p0}, Lskin/support/widget/SkinCompatCheckedTextView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/widget/SkinCompatCheckedTextView;->eic:I

    invoke-static {v0, v1}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lskin/support/widget/SkinCompatCheckedTextView;->setCheckMarkDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 1

    .line 96
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckedTextView;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 97
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckedTextView;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0}, Lskin/support/widget/a;->aeq()V

    .line 99
    :cond_0
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckedTextView;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_1

    .line 100
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckedTextView;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0}, Lskin/support/widget/h;->aeq()V

    .line 102
    :cond_1
    invoke-direct {p0}, Lskin/support/widget/SkinCompatCheckedTextView;->bct()V

    return-void
.end method

.method public setBackgroundResource(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 57
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatCheckedTextView;->setBackgroundResource(I)V

    .line 58
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckedTextView;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 59
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckedTextView;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0, p1}, Lskin/support/widget/a;->onSetBackgroundResource(I)V

    :cond_0
    return-void
.end method

.method public setCheckMarkDrawable(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 51
    iput p1, p0, Lskin/support/widget/SkinCompatCheckedTextView;->eic:I

    .line 52
    invoke-direct {p0}, Lskin/support/widget/SkinCompatCheckedTextView;->bct()V

    return-void
.end method

.method public setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V
    .locals 1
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

    .line 79
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/AppCompatCheckedTextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    .line 80
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckedTextView;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 81
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckedTextView;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0, p1, p2, p3, p4}, Lskin/support/widget/h;->v(IIII)V

    :cond_0
    return-void
.end method

.method public setCompoundDrawablesWithIntrinsicBounds(IIII)V
    .locals 1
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

    .line 88
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/AppCompatCheckedTextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 89
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckedTextView;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 90
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckedTextView;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0, p1, p2, p3, p4}, Lskin/support/widget/h;->w(IIII)V

    :cond_0
    return-void
.end method

.method public setTextAppearance(I)V
    .locals 1

    .line 65
    invoke-virtual {p0}, Lskin/support/widget/SkinCompatCheckedTextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lskin/support/widget/SkinCompatCheckedTextView;->setTextAppearance(Landroid/content/Context;I)V

    return-void
.end method

.method public setTextAppearance(Landroid/content/Context;I)V
    .locals 1

    .line 70
    invoke-super {p0, p1, p2}, Landroid/support/v7/widget/AppCompatCheckedTextView;->setTextAppearance(Landroid/content/Context;I)V

    .line 71
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckedTextView;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 72
    iget-object v0, p0, Lskin/support/widget/SkinCompatCheckedTextView;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0, p1, p2}, Lskin/support/widget/h;->onSetTextAppearance(Landroid/content/Context;I)V

    :cond_0
    return-void
.end method
