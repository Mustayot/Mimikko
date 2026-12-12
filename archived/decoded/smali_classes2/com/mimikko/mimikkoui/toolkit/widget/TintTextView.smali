.class public Lcom/mimikko/mimikkoui/toolkit/widget/TintTextView;
.super Landroid/support/v7/widget/AppCompatTextView;
.source "TintTextView.java"


# instance fields
.field protected cVw:Landroid/content/res/ColorStateList;

.field protected cVx:Landroid/content/res/ColorStateList;

.field protected cVy:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 28
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/TintTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 32
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/toolkit/widget/TintTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 36
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 38
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/TintTextView;->getContext()Landroid/content/Context;

    move-result-object p1

    sget-object v0, Ldef/bfp$m;->TintTextView:[I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 41
    sget p2, Ldef/bfp$m;->TintTextView_drawableTint:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 42
    sget p2, Ldef/bfp$m;->TintTextView_drawableTint:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    .line 43
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/toolkit/widget/TintTextView;->setDrawableTint(Landroid/content/res/ColorStateList;)V

    .line 45
    :cond_0
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private aup()V
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/TintTextView;->cVw:Landroid/content/res/ColorStateList;

    invoke-static {p0, v0}, Ldef/bhs;->a(Landroid/widget/TextView;Landroid/content/res/ColorStateList;)V

    return-void
.end method


# virtual methods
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

    .line 62
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/AppCompatTextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x1

    .line 63
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/TintTextView;->cVy:Z

    return-void
.end method

.method public setDrawableTint(Landroid/content/res/ColorStateList;)V
    .locals 2

    .line 49
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/TintTextView;->cVw:Landroid/content/res/ColorStateList;

    if-ne p1, v0, :cond_0

    if-eqz p1, :cond_0

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/TintTextView;->cVy:Z

    if-eqz v0, :cond_2

    .line 50
    :cond_0
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/TintTextView;->cVw:Landroid/content/res/ColorStateList;

    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/TintTextView;->cVy:Z

    .line 52
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1

    .line 53
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/TintTextView;->setCompoundDrawableTintList(Landroid/content/res/ColorStateList;)V

    goto :goto_0

    .line 55
    :cond_1
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/TintTextView;->aup()V

    :cond_2
    :goto_0
    return-void
.end method

.method public setSupportBackgroundTintList(Landroid/content/res/ColorStateList;)V
    .locals 1
    .param p1    # Landroid/content/res/ColorStateList;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/TintTextView;->cVx:Landroid/content/res/ColorStateList;

    if-eq v0, p1, :cond_0

    .line 73
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/TintTextView;->cVx:Landroid/content/res/ColorStateList;

    .line 74
    invoke-static {p0, p1}, Landroid/support/v4/view/ViewCompat;->setBackgroundTintList(Landroid/view/View;Landroid/content/res/ColorStateList;)V

    :cond_0
    return-void
.end method
