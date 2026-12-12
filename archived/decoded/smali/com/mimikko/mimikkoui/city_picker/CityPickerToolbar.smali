.class public Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;
.super Landroid/support/v7/widget/Toolbar;
.source "CityPickerToolbar.java"


# instance fields
.field protected bRZ:Landroid/widget/ImageView;

.field private mStatusBarBackground:Landroid/graphics/drawable/Drawable;

.field protected mTitleTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 29
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 33
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 37
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/Toolbar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 39
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->cB(Landroid/content/Context;)V

    .line 40
    sget p1, Lcom/mimikko/mimikkoui/city_picker/b$e;->cp_common_bg:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->setBackgroundResource(I)V

    return-void
.end method

.method private cB(Landroid/content/Context;)V
    .locals 1

    .line 58
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/mimikko/mimikkoui/city_picker/b$j;->city_picker_toolbar:I

    invoke-virtual {p1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 59
    sget v0, Lcom/mimikko/mimikkoui/city_picker/b$h;->tv_toolbar_back:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->bRZ:Landroid/widget/ImageView;

    .line 60
    sget v0, Lcom/mimikko/mimikkoui/city_picker/b$h;->tv_toolbar_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->mTitleTextView:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public getHomeImageView()Landroid/widget/ImageView;
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->bRZ:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getTitleTextView()Landroid/widget/TextView;
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->mTitleTextView:Landroid/widget/TextView;

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 106
    invoke-super {p0, p1}, Landroid/support/v7/widget/Toolbar;->onDraw(Landroid/graphics/Canvas;)V

    .line 107
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 108
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->getPaddingTop()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 109
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_0
    return-void
.end method

.method protected onFinishInflate()V
    .locals 4

    .line 45
    invoke-super {p0}, Landroid/support/v7/widget/Toolbar;->onFinishInflate()V

    .line 47
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ldef/bhm;->h(Landroid/app/Activity;Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 49
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/mimikko/mimikkoui/city_picker/b$e;->city_picker_toolbar_white_icon_status_bar_color_mask:I

    invoke-static {v2, v3}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-direct {v0, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 52
    iput-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;

    .line 54
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->mStatusBarBackground:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->setWillNotDraw(Z)V

    return-void
.end method

.method public setNavigationIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 1
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 73
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->bRZ:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->bRZ:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 75
    :goto_0
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->setNavigationIconVisible(Z)V

    goto :goto_1

    .line 77
    :cond_1
    invoke-super {p0, p1}, Landroid/support/v7/widget/Toolbar;->setNavigationIcon(Landroid/graphics/drawable/Drawable;)V

    :goto_1
    return-void
.end method

.method public setNavigationIconVisible(Z)V
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->bRZ:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 92
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->bRZ:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public setNavigationOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->bRZ:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 84
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->bRZ:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 86
    :cond_0
    invoke-super {p0, p1}, Landroid/support/v7/widget/Toolbar;->setNavigationOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_0
    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->mTitleTextView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 65
    iget-object v0, p0, Lcom/mimikko/mimikkoui/city_picker/CityPickerToolbar;->mTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 67
    :cond_0
    invoke-super {p0, p1}, Landroid/support/v7/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method
