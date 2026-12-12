.class public Lcom/mimikko/common/ui/settinglist/ListItem;
.super Landroid/widget/RelativeLayout;
.source "ListItem.java"


# instance fields
.field private bLD:Landroid/widget/TextView;

.field private bLE:Landroid/widget/TextView;

.field private bLF:Landroid/widget/ImageView;

.field private iconView:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 34
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 35
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 39
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 40
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/common/ui/settinglist/ListItem;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # I
        .annotation build Landroid/support/annotation/AttrRes;
        .end annotation
    .end param

    .line 44
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 45
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/common/ui/settinglist/ListItem;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public getArrowImageView()Landroid/widget/ImageView;
    .locals 1

    .line 213
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLF:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getContent()Ljava/lang/String;
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLE:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLE:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method public getContentTextView()Landroid/widget/TextView;
    .locals 1

    .line 217
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLE:Landroid/widget/TextView;

    return-object v0
.end method

.method public getIcon()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->iconView:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->iconView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getIconImageView()Landroid/widget/ImageView;
    .locals 1

    .line 209
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->iconView:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getLabel()Ljava/lang/String;
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLD:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLD:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method public getLabelTextView()Landroid/widget/TextView;
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLD:Landroid/widget/TextView;

    return-object v0
.end method

.method protected init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 9

    .line 49
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/mimikko/common/c$l;->item_setting_list:I

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 50
    sget v0, Lcom/mimikko/common/c$i;->icon:I

    invoke-virtual {p0, v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->iconView:Landroid/widget/ImageView;

    .line 51
    sget v0, Lcom/mimikko/common/c$i;->label:I

    invoke-virtual {p0, v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLD:Landroid/widget/TextView;

    .line 52
    sget v0, Lcom/mimikko/common/c$i;->content:I

    invoke-virtual {p0, v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLE:Landroid/widget/TextView;

    .line 53
    sget v0, Lcom/mimikko/common/c$i;->arrow:I

    invoke-virtual {p0, v0}, Lcom/mimikko/common/ui/settinglist/ListItem;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLF:Landroid/widget/ImageView;

    const-string v0, ""

    const-string v1, ""

    const/4 v3, 0x0

    .line 57
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 58
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    const/4 v6, -0x1

    const/4 v7, 0x0

    if-eqz p2, :cond_1

    .line 66
    sget-object v0, Lcom/mimikko/common/c$o;->ListItem:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 67
    sget v0, Lcom/mimikko/common/c$o;->ListItem_label:I

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 68
    sget v1, Lcom/mimikko/common/c$o;->ListItem_icon:I

    invoke-virtual {p2, v1, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v1

    if-eq v1, v6, :cond_0

    .line 70
    invoke-static {p1, v1}, Landroid/support/v7/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    move-object v7, p1

    .line 72
    :cond_0
    sget p1, Lcom/mimikko/common/c$o;->ListItem_contentText:I

    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 73
    sget p1, Lcom/mimikko/common/c$o;->ListItem_hintArrow:I

    invoke-virtual {p2, p1, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 74
    sget p1, Lcom/mimikko/common/c$o;->ListItem_iconVisibility:I

    invoke-virtual {p2, p1, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    .line 75
    sget p1, Lcom/mimikko/common/c$o;->ListItem_iconColor:I

    invoke-virtual {p2, p1, v6}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    .line 76
    sget v2, Lcom/mimikko/common/c$o;->ListItem_labelColor:I

    invoke-virtual {p2, v2, v6}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    .line 77
    sget v8, Lcom/mimikko/common/c$o;->ListItem_contentColor:I

    invoke-virtual {p2, v8, v6}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v8

    .line 78
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    const/4 v2, -0x1

    const/4 v8, -0x1

    .line 80
    :goto_0
    iget-object p2, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->iconView:Landroid/widget/ImageView;

    invoke-virtual {p2, v7}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 81
    iget-object p2, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->iconView:Landroid/widget/ImageView;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    const/16 v7, 0x8

    if-eqz v5, :cond_2

    const/4 v5, 0x0

    goto :goto_1

    :cond_2
    const/16 v5, 0x8

    :goto_1
    invoke-virtual {p2, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    if-eq p1, v6, :cond_3

    .line 83
    iget-object p2, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->iconView:Landroid/widget/ImageView;

    invoke-static {p2, p1}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 85
    :cond_3
    iget-object p1, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLD:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eq v2, v6, :cond_4

    .line 87
    iget-object p1, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLD:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 89
    :cond_4
    iget-object p1, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLE:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eq v8, v6, :cond_5

    .line 91
    iget-object p1, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLE:Landroid/widget/TextView;

    invoke-virtual {p1, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 93
    :cond_5
    iget-object p1, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLF:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/mimikko/common/ui/settinglist/ListItem;->isClickable()Z

    move-result p2

    if-eqz p2, :cond_6

    const/4 p2, 0x0

    goto :goto_2

    :cond_6
    const/4 p2, 0x4

    :goto_2
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 94
    iget-object p1, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLF:Landroid/widget/ImageView;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_7

    const/16 v3, 0x8

    :cond_7
    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public setArrowIconColor(I)V
    .locals 1

    .line 187
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLF:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 188
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLF:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    :cond_0
    return-void
.end method

.method public setArrowImageGone(Z)V
    .locals 1

    .line 203
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLF:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 204
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLF:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    const/16 p1, 0x8

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public setBackground(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 183
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setClickable(Z)V
    .locals 1

    .line 196
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->setClickable(Z)V

    .line 197
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLF:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 198
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLF:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public setContent(Ljava/lang/String;)V
    .locals 1

    .line 170
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLE:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 171
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLE:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public setContentColorByInt(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 126
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLE:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 127
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLE:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    return-void
.end method

.method public setContentColorByRes(I)V
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorRes;
        .end annotation
    .end param

    .line 132
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLE:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 133
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLE:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/mimikko/common/ui/settinglist/ListItem;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    return-void
.end method

.method public setContentTextColor(I)V
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLE:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 177
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLE:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    return-void
.end method

.method public setIcon(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 108
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->iconView:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 109
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->iconView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_0
    return-void
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->iconView:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 103
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->iconView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public setIconViewColor(I)V
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->iconView:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 145
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->iconView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    :cond_0
    return-void
.end method

.method public setIconVisbility(Z)V
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->iconView:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 139
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->iconView:Landroid/widget/ImageView;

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

.method public setLabel(Ljava/lang/String;)V
    .locals 1

    .line 154
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLD:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 155
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLD:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public setLabelColorByInt(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 114
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLD:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 115
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLD:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    return-void
.end method

.method public setLabelColorByRes(I)V
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorRes;
        .end annotation
    .end param

    .line 120
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLD:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 121
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLD:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/mimikko/common/ui/settinglist/ListItem;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    return-void
.end method

.method public setLabelTextColor(I)V
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLD:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 161
    iget-object v0, p0, Lcom/mimikko/common/ui/settinglist/ListItem;->bLD:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    return-void
.end method
