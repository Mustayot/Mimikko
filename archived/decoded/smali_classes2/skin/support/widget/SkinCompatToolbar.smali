.class public Lskin/support/widget/SkinCompatToolbar;
.super Landroid/support/v7/widget/Toolbar;
.source "SkinCompatToolbar.java"

# interfaces
.implements Lskin/support/widget/g;


# instance fields
.field private cnK:Lskin/support/widget/a;

.field private eiw:I

.field private eix:I

.field private eiy:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 26
    invoke-direct {p0, p1, v0}, Lskin/support/widget/SkinCompatToolbar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 30
    sget v0, Ldef/clm$b;->toolbarStyle:I

    invoke-direct {p0, p1, p2, v0}, Lskin/support/widget/SkinCompatToolbar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 4
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 34
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/Toolbar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Lskin/support/widget/SkinCompatToolbar;->eiw:I

    .line 21
    iput v0, p0, Lskin/support/widget/SkinCompatToolbar;->eix:I

    .line 22
    iput v0, p0, Lskin/support/widget/SkinCompatToolbar;->eiy:I

    .line 35
    new-instance v1, Lskin/support/widget/a;

    invoke-direct {v1, p0}, Lskin/support/widget/a;-><init>(Landroid/view/View;)V

    iput-object v1, p0, Lskin/support/widget/SkinCompatToolbar;->cnK:Lskin/support/widget/a;

    .line 36
    iget-object v1, p0, Lskin/support/widget/SkinCompatToolbar;->cnK:Lskin/support/widget/a;

    invoke-virtual {v1, p2, p3}, Lskin/support/widget/a;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    .line 38
    sget-object v1, Ldef/clm$l;->Toolbar:[I

    invoke-virtual {p1, p2, v1, p3, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 39
    sget v2, Ldef/clm$l;->Toolbar_navigationIcon:I

    invoke-virtual {v1, v2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    iput v2, p0, Lskin/support/widget/SkinCompatToolbar;->eiy:I

    .line 41
    sget v2, Ldef/clm$l;->Toolbar_titleTextAppearance:I

    invoke-virtual {v1, v2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    .line 42
    sget v3, Ldef/clm$l;->Toolbar_subtitleTextAppearance:I

    invoke-virtual {v1, v3, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    .line 43
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    if-eqz v2, :cond_0

    .line 45
    sget-object v1, Ldef/clm$l;->SkinTextAppearance:[I

    invoke-virtual {p1, v2, v1}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 46
    sget v2, Ldef/clm$l;->SkinTextAppearance_android_textColor:I

    invoke-virtual {v1, v2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    iput v2, p0, Lskin/support/widget/SkinCompatToolbar;->eiw:I

    .line 47
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    :cond_0
    if-eqz v3, :cond_1

    .line 50
    sget-object v1, Ldef/clm$l;->SkinTextAppearance:[I

    invoke-virtual {p1, v3, v1}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 51
    sget v2, Ldef/clm$l;->SkinTextAppearance_android_textColor:I

    invoke-virtual {v1, v2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    iput v2, p0, Lskin/support/widget/SkinCompatToolbar;->eix:I

    .line 52
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 54
    :cond_1
    sget-object v1, Ldef/clm$l;->Toolbar:[I

    invoke-virtual {p1, p2, v1, p3, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 55
    sget p2, Ldef/clm$l;->Toolbar_titleTextColor:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 56
    sget p2, Ldef/clm$l;->Toolbar_titleTextColor:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lskin/support/widget/SkinCompatToolbar;->eiw:I

    .line 58
    :cond_2
    sget p2, Ldef/clm$l;->Toolbar_subtitleTextColor:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 59
    sget p2, Ldef/clm$l;->Toolbar_subtitleTextColor:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lskin/support/widget/SkinCompatToolbar;->eix:I

    .line 61
    :cond_3
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 62
    invoke-direct {p0}, Lskin/support/widget/SkinCompatToolbar;->bcz()V

    .line 63
    invoke-direct {p0}, Lskin/support/widget/SkinCompatToolbar;->bcA()V

    .line 64
    invoke-direct {p0}, Lskin/support/widget/SkinCompatToolbar;->bcB()V

    return-void
.end method

.method private bcA()V
    .locals 2

    .line 75
    iget v0, p0, Lskin/support/widget/SkinCompatToolbar;->eix:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/widget/SkinCompatToolbar;->eix:I

    .line 76
    iget v0, p0, Lskin/support/widget/SkinCompatToolbar;->eix:I

    if-eqz v0, :cond_0

    .line 77
    invoke-virtual {p0}, Lskin/support/widget/SkinCompatToolbar;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/widget/SkinCompatToolbar;->eix:I

    invoke-static {v0, v1}, Ldef/clw;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lskin/support/widget/SkinCompatToolbar;->setSubtitleTextColor(I)V

    :cond_0
    return-void
.end method

.method private bcB()V
    .locals 2

    .line 82
    iget v0, p0, Lskin/support/widget/SkinCompatToolbar;->eiy:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/widget/SkinCompatToolbar;->eiy:I

    .line 83
    iget v0, p0, Lskin/support/widget/SkinCompatToolbar;->eiy:I

    if-eqz v0, :cond_0

    .line 84
    invoke-virtual {p0}, Lskin/support/widget/SkinCompatToolbar;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/widget/SkinCompatToolbar;->eiy:I

    invoke-static {v0, v1}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lskin/support/widget/SkinCompatToolbar;->setNavigationIcon(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method private bcz()V
    .locals 2

    .line 68
    iget v0, p0, Lskin/support/widget/SkinCompatToolbar;->eiw:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/widget/SkinCompatToolbar;->eiw:I

    .line 69
    iget v0, p0, Lskin/support/widget/SkinCompatToolbar;->eiw:I

    if-eqz v0, :cond_0

    .line 70
    invoke-virtual {p0}, Lskin/support/widget/SkinCompatToolbar;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/widget/SkinCompatToolbar;->eiw:I

    invoke-static {v0, v1}, Ldef/clw;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lskin/support/widget/SkinCompatToolbar;->setTitleTextColor(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 1

    .line 105
    iget-object v0, p0, Lskin/support/widget/SkinCompatToolbar;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 106
    iget-object v0, p0, Lskin/support/widget/SkinCompatToolbar;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0}, Lskin/support/widget/a;->aeq()V

    .line 108
    :cond_0
    invoke-direct {p0}, Lskin/support/widget/SkinCompatToolbar;->bcz()V

    .line 109
    invoke-direct {p0}, Lskin/support/widget/SkinCompatToolbar;->bcA()V

    .line 110
    invoke-direct {p0}, Lskin/support/widget/SkinCompatToolbar;->bcB()V

    return-void
.end method

.method public setBackgroundResource(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 90
    invoke-super {p0, p1}, Landroid/support/v7/widget/Toolbar;->setBackgroundResource(I)V

    .line 91
    iget-object v0, p0, Lskin/support/widget/SkinCompatToolbar;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 92
    iget-object v0, p0, Lskin/support/widget/SkinCompatToolbar;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0, p1}, Lskin/support/widget/a;->onSetBackgroundResource(I)V

    :cond_0
    return-void
.end method

.method public setNavigationIcon(I)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 98
    invoke-super {p0, p1}, Landroid/support/v7/widget/Toolbar;->setNavigationIcon(I)V

    .line 99
    iput p1, p0, Lskin/support/widget/SkinCompatToolbar;->eiy:I

    .line 100
    invoke-direct {p0}, Lskin/support/widget/SkinCompatToolbar;->bcB()V

    return-void
.end method
