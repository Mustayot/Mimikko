.class public Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "AppearanceListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/servant/beans/ServantAppearanceData;",
        ">;"
    }
.end annotation


# instance fields
.field private cWg:Landroid/content/res/ColorStateList;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 29
    sget v0, Lcom/mimikko/servant/b$l;->item_servant_appearance:I

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(ILjava/util/List;)V

    .line 31
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 32
    sget v1, Lcom/mimikko/servant/b$f;->textColorGrayDark_custom:I

    invoke-static {p1, v1}, Ldef/bgr;->getColor(Landroid/content/Context;I)I

    move-result v1

    goto :goto_0

    :cond_0
    sget v1, Lcom/mimikko/servant/b$f;->textColorGrayDark:I

    .line 33
    invoke-static {p1, v1}, Ldef/bgr;->getColor(Landroid/content/Context;I)I

    move-result v1

    :goto_0
    if-eqz v0, :cond_1

    .line 34
    sget v0, Lcom/mimikko/servant/b$f;->textColorGrayDarkX_custom:I

    invoke-static {p1, v0}, Ldef/bgr;->getColor(Landroid/content/Context;I)I

    move-result p1

    goto :goto_1

    :cond_1
    sget v0, Lcom/mimikko/servant/b$f;->textColorGrayDarkX:I

    .line 35
    invoke-static {p1, v0}, Ldef/bgr;->getColor(Landroid/content/Context;I)I

    move-result p1

    :goto_1
    const v0, 0x10100a1

    .line 36
    invoke-static {v0, v1, p1}, Ldef/bgr;->s(III)Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;->cWg:Landroid/content/res/ColorStateList;

    return-void
.end method

.method private a(Landroid/content/Context;Landroid/widget/CheckBox;)V
    .locals 3

    .line 59
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/servant/b$h;->ic_title_not_choice:I

    .line 60
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    .line 59
    invoke-static {v0, v1, v2}, Landroid/support/graphics/drawable/VectorDrawableCompat;->create(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/support/graphics/drawable/VectorDrawableCompat;

    move-result-object v0

    .line 61
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/servant/b$h;->ic_title_choice:I

    .line 62
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    .line 61
    invoke-static {v1, v2, p1}, Landroid/support/graphics/drawable/VectorDrawableCompat;->create(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/support/graphics/drawable/VectorDrawableCompat;

    move-result-object p1

    .line 64
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bja;->getSkinThemeColor()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/support/graphics/drawable/VectorDrawableCompat;->setTint(I)V

    const v1, 0x10100a0

    .line 66
    invoke-static {v1, v0, p1}, Ldef/bgu;->a(ILandroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p1

    .line 68
    invoke-virtual {p2, p1}, Landroid/widget/CheckBox;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private oF(I)Ljava/lang/String;
    .locals 1

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    goto :goto_0

    .line 87
    :pswitch_0
    sget p1, Lcom/mimikko/servant/b$n;->servant_dialog_vpk_unzip_failed:I

    goto :goto_0

    .line 90
    :pswitch_1
    sget p1, Lcom/mimikko/servant/b$n;->servant_dialog_vpk_download_failed:I

    goto :goto_0

    .line 84
    :pswitch_2
    sget p1, Lcom/mimikko/servant/b$n;->servant_dialog_vpk_unzipping:I

    goto :goto_0

    .line 81
    :pswitch_3
    sget p1, Lcom/mimikko/servant/b$n;->servant_dialog_vpk_downloading:I

    goto :goto_0

    .line 75
    :pswitch_4
    sget p1, Lcom/mimikko/servant/b$n;->servant_dialog_vpk_need_update:I

    goto :goto_0

    .line 78
    :pswitch_5
    sget p1, Lcom/mimikko/servant/b$n;->servant_dialog_vpk_need_download:I

    :goto_0
    if-eqz p1, :cond_0

    .line 96
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, ""

    return-object p1

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/servant/beans/ServantAppearanceData;)V
    .locals 7

    .line 42
    sget v0, Lcom/mimikko/servant/b$i;->iv_servant_appearance_cover:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/widget/ImageView;

    .line 43
    sget v0, Lcom/mimikko/servant/b$i;->tv_servant_appearance_name:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 44
    sget v1, Lcom/mimikko/servant/b$i;->cb_servant_appearance:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    .line 46
    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getStatus()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 47
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getDisplayName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getStatus()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;->oF(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 48
    iget-object v1, p0, Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;->cWg:Landroid/content/res/ColorStateList;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 49
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setSelected(Z)V

    .line 50
    invoke-virtual {p1, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 51
    invoke-static {}, Ldef/bid;->auF()Ldef/bid;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;->mContext:Landroid/content/Context;

    .line 52
    invoke-virtual {p2}, Lcom/mimikko/servant/beans/ServantAppearanceData;->getCover()Ljava/lang/String;

    move-result-object v3

    .line 53
    invoke-virtual {v4}, Landroid/widget/ImageView;->getMeasuredWidth()I

    move-result v5

    invoke-virtual {v4}, Landroid/widget/ImageView;->getMeasuredHeight()I

    move-result v6

    .line 51
    invoke-virtual/range {v1 .. v6}, Ldef/bid;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;II)V

    .line 54
    iget-object p2, p0, Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;->mContext:Landroid/content/Context;

    invoke-direct {p0, p2, p1}, Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;->a(Landroid/content/Context;Landroid/widget/CheckBox;)V

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 24
    check-cast p2, Lcom/mimikko/servant/beans/ServantAppearanceData;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/servant/function/appearance/adater/AppearanceListAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/servant/beans/ServantAppearanceData;)V

    return-void
.end method
