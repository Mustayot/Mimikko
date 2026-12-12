.class public Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;
.super Landroid/support/v7/widget/AppCompatMultiAutoCompleteTextView;
.source "SkinCompatMultiAutoCompleteTextView.java"

# interfaces
.implements Lskin/support/widget/g;


# static fields
.field private static final TINT_ATTRS:[I


# instance fields
.field private cXS:Lskin/support/widget/h;

.field private cnK:Lskin/support/widget/a;

.field private ehY:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x1

    .line 20
    new-array v0, v0, [I

    const/4 v1, 0x0

    const v2, 0x1010176

    aput v2, v0, v1

    sput-object v0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->TINT_ATTRS:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 28
    invoke-direct {p0, p1, v0}, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 32
    sget v0, Ldef/clm$b;->editTextStyle:I

    invoke-direct {p0, p1, p2, v0}, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 36
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/AppCompatMultiAutoCompleteTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 23
    iput v0, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->ehY:I

    .line 37
    sget-object v1, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->TINT_ATTRS:[I

    invoke-virtual {p1, p2, v1, p3, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 38
    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 39
    invoke-virtual {p1, v0, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->ehY:I

    .line 41
    :cond_0
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 42
    invoke-direct {p0}, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->bcr()V

    .line 43
    new-instance p1, Lskin/support/widget/a;

    invoke-direct {p1, p0}, Lskin/support/widget/a;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->cnK:Lskin/support/widget/a;

    .line 44
    iget-object p1, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->cnK:Lskin/support/widget/a;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/a;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    .line 45
    invoke-static {p0}, Lskin/support/widget/h;->u(Landroid/widget/TextView;)Lskin/support/widget/h;

    move-result-object p1

    iput-object p1, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->cXS:Lskin/support/widget/h;

    .line 46
    iget-object p1, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->cXS:Lskin/support/widget/h;

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/h;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private bcr()V
    .locals 2

    .line 57
    iget v0, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->ehY:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->ehY:I

    .line 58
    iget v0, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->ehY:I

    if-eqz v0, :cond_0

    .line 59
    invoke-virtual {p0}, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->ehY:I

    invoke-static {v0, v1}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 61
    invoke-virtual {p0, v0}, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->setDropDownBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 1

    .line 107
    iget-object v0, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 108
    iget-object v0, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0}, Lskin/support/widget/a;->aeq()V

    .line 110
    :cond_0
    iget-object v0, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_1

    .line 111
    iget-object v0, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0}, Lskin/support/widget/h;->aeq()V

    .line 113
    :cond_1
    invoke-direct {p0}, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->bcr()V

    return-void
.end method

.method public setBackgroundResource(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 68
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatMultiAutoCompleteTextView;->setBackgroundResource(I)V

    .line 69
    iget-object v0, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 70
    iget-object v0, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0, p1}, Lskin/support/widget/a;->onSetBackgroundResource(I)V

    :cond_0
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

    .line 90
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/AppCompatMultiAutoCompleteTextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    .line 91
    iget-object v0, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 92
    iget-object v0, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->cXS:Lskin/support/widget/h;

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

    .line 99
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/AppCompatMultiAutoCompleteTextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 100
    iget-object v0, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 101
    iget-object v0, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0, p1, p2, p3, p4}, Lskin/support/widget/h;->w(IIII)V

    :cond_0
    return-void
.end method

.method public setDropDownBackgroundResource(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 51
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatMultiAutoCompleteTextView;->setDropDownBackgroundResource(I)V

    .line 52
    iput p1, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->ehY:I

    .line 53
    invoke-direct {p0}, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->bcr()V

    return-void
.end method

.method public setTextAppearance(I)V
    .locals 1

    .line 76
    invoke-virtual {p0}, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->setTextAppearance(Landroid/content/Context;I)V

    return-void
.end method

.method public setTextAppearance(Landroid/content/Context;I)V
    .locals 1

    .line 81
    invoke-super {p0, p1, p2}, Landroid/support/v7/widget/AppCompatMultiAutoCompleteTextView;->setTextAppearance(Landroid/content/Context;I)V

    .line 82
    iget-object v0, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->cXS:Lskin/support/widget/h;

    if-eqz v0, :cond_0

    .line 83
    iget-object v0, p0, Lskin/support/widget/SkinCompatMultiAutoCompleteTextView;->cXS:Lskin/support/widget/h;

    invoke-virtual {v0, p1, p2}, Lskin/support/widget/h;->onSetTextAppearance(Landroid/content/Context;I)V

    :cond_0
    return-void
.end method
