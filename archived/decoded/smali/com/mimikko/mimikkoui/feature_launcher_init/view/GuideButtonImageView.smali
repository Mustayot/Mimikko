.class public Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;
.super Landroid/widget/FrameLayout;
.source "GuideButtonImageView.java"


# instance fields
.field bZx:Landroid/support/v7/widget/AppCompatImageView;

.field bZy:Landroid/support/v7/widget/AppCompatImageView;

.field bZz:Landroid/support/v7/widget/AppCompatImageView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 5
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 35
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 37
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;->Qz()V

    .line 40
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;->getContext()Landroid/content/Context;

    move-result-object p3

    sget-object v0, Ldef/awf$o;->GuideButtonImageView:[I

    invoke-virtual {p3, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 42
    sget p3, Ldef/awf$o;->GuideButtonImageView_leftImage:I

    sget v0, Ldef/awf$h;->ic_btn_back:I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    .line 43
    sget v0, Ldef/awf$o;->GuideButtonImageView_rightImage:I

    sget v1, Ldef/awf$h;->ic_btn_next:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    .line 44
    sget v1, Ldef/awf$o;->GuideButtonImageView_centerTextImage:I

    const/4 v2, -0x1

    invoke-virtual {p2, v1, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v1

    .line 45
    sget v3, Ldef/awf$o;->GuideButtonImageView_isShowBack:I

    const/4 v4, 0x0

    invoke-virtual {p2, v3, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    const/4 v4, 0x0

    if-eq p3, v2, :cond_0

    .line 47
    invoke-static {p1, p3}, Landroid/support/v7/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    goto :goto_0

    :cond_0
    move-object p3, v4

    :goto_0
    if-eq v0, v2, :cond_1

    .line 50
    invoke-static {p1, v0}, Landroid/support/v7/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_1

    :cond_1
    move-object v0, v4

    :goto_1
    if-eq v1, v2, :cond_2

    .line 53
    invoke-static {p1, v1}, Landroid/support/v7/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 55
    :cond_2
    invoke-virtual {p0, p3}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;->setLeftDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 56
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;->setRightDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 57
    invoke-virtual {p0, v4}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;->setCenterTextDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 58
    invoke-virtual {p0, v3}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;->setShowBack(Z)V

    .line 59
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    :cond_3
    return-void
.end method

.method private Qz()V
    .locals 3

    .line 65
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Ldef/awf$l;->layout_btn_image:I

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 66
    sget v1, Ldef/awf$i;->iv_right:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v7/widget/AppCompatImageView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;->bZx:Landroid/support/v7/widget/AppCompatImageView;

    .line 67
    sget v1, Ldef/awf$i;->iv_left:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v7/widget/AppCompatImageView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;->bZy:Landroid/support/v7/widget/AppCompatImageView;

    .line 68
    sget v1, Ldef/awf$i;->iv_center:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/AppCompatImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;->bZz:Landroid/support/v7/widget/AppCompatImageView;

    return-void
.end method


# virtual methods
.method public setCenterTextDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;->bZz:Landroid/support/v7/widget/AppCompatImageView;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 86
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;->bZz:Landroid/support/v7/widget/AppCompatImageView;

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public setLeftDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;->bZy:Landroid/support/v7/widget/AppCompatImageView;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 80
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;->bZy:Landroid/support/v7/widget/AppCompatImageView;

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public setRightDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;->bZx:Landroid/support/v7/widget/AppCompatImageView;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;->bZx:Landroid/support/v7/widget/AppCompatImageView;

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public setShowBack(Z)V
    .locals 4

    .line 92
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;->bZy:Landroid/support/v7/widget/AppCompatImageView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;->bZx:Landroid/support/v7/widget/AppCompatImageView;

    if-eqz v0, :cond_2

    .line 93
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;->bZy:Landroid/support/v7/widget/AppCompatImageView;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    const/16 v3, 0x8

    :goto_0
    invoke-virtual {v0, v3}, Landroid/support/v7/widget/AppCompatImageView;->setVisibility(I)V

    .line 94
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;->bZx:Landroid/support/v7/widget/AppCompatImageView;

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Landroid/support/v7/widget/AppCompatImageView;->setVisibility(I)V

    :cond_2
    return-void
.end method
