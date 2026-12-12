.class public Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;
.super Landroid/support/design/widget/CollapsingToolbarLayout;
.source "SkinMaterialCollapsingToolbarLayout.java"

# interfaces
.implements Lskin/support/widget/g;


# instance fields
.field private cnK:Lskin/support/widget/a;

.field private ehv:I

.field private ehw:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, p1, v0}, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, p1, p2, v0}, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    .line 35
    invoke-direct {p0, p1, p2, p3}, Landroid/support/design/widget/CollapsingToolbarLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    .line 22
    iput v0, p0, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->ehv:I

    .line 23
    iput v0, p0, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->ehw:I

    .line 37
    sget-object v1, Ldef/cma$m;->CollapsingToolbarLayout:[I

    sget v2, Ldef/cma$l;->Widget_Design_CollapsingToolbar:I

    invoke-virtual {p1, p2, v1, p3, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 40
    sget p3, Ldef/cma$m;->CollapsingToolbarLayout_contentScrim:I

    invoke-virtual {p1, p3, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    iput p3, p0, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->ehv:I

    .line 41
    sget p3, Ldef/cma$m;->CollapsingToolbarLayout_statusBarScrim:I

    invoke-virtual {p1, p3, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    iput p3, p0, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->ehw:I

    .line 42
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 43
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->bcb()V

    .line 44
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->bca()V

    .line 45
    new-instance p1, Lskin/support/widget/a;

    invoke-direct {p1, p0}, Lskin/support/widget/a;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->cnK:Lskin/support/widget/a;

    .line 46
    iget-object p1, p0, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->cnK:Lskin/support/widget/a;

    invoke-virtual {p1, p2, v0}, Lskin/support/widget/a;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private bca()V
    .locals 2

    .line 50
    iget v0, p0, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->ehw:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->ehw:I

    .line 51
    iget v0, p0, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->ehw:I

    if-eqz v0, :cond_0

    .line 52
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->ehw:I

    invoke-static {v0, v1}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 54
    invoke-virtual {p0, v0}, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->setStatusBarScrim(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method private bcb()V
    .locals 2

    .line 60
    iget v0, p0, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->ehv:I

    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    iput v0, p0, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->ehv:I

    .line 61
    iget v0, p0, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->ehv:I

    if-eqz v0, :cond_0

    .line 62
    invoke-virtual {p0}, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->ehv:I

    invoke-static {v0, v1}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 64
    invoke-virtual {p0, v0}, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->setContentScrim(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 1

    .line 71
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->bcb()V

    .line 72
    invoke-direct {p0}, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->bca()V

    .line 73
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 74
    iget-object v0, p0, Lskin/support/design/widget/SkinMaterialCollapsingToolbarLayout;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0}, Lskin/support/widget/a;->aeq()V

    :cond_0
    return-void
.end method
