.class public Lcom/mimikko/user/function/vipdetail/VipDetailActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;
.source "VipDetailActivity.java"

# interfaces
.implements Landroid/support/v4/view/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;,
        Lcom/mimikko/user/function/vipdetail/VipDetailActivity$b;,
        Lcom/mimikko/user/function/vipdetail/VipDetailActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/user/vip_detail"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "VipDetailActivity"


# instance fields
.field bYc:Landroid/support/v4/view/ViewPager;

.field dqL:Landroid/view/View;

.field drU:Landroid/widget/TextView;

.field drt:Landroid/graphics/drawable/ColorDrawable;

.field duV:Landroid/support/v7/widget/RecyclerView;

.field private duW:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/user/beans/VipViewProfile;",
            ">;"
        }
    .end annotation
.end field

.field private duX:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/user/beans/VipPrivilegeItem;",
            ">;"
        }
    .end annotation
.end field

.field duY:Lcom/mimikko/user/function/vipdetail/VipDetailActivity$b;

.field vipLevel:I
    .annotation build Ldef/fc;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;Landroid/view/ViewGroup;I)Lcom/mimikko/user/widget/VipCardContainerView;
    .locals 0

    .line 54
    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->q(Landroid/view/ViewGroup;I)Lcom/mimikko/user/widget/VipCardContainerView;

    move-result-object p0

    return-object p0
.end method

.method private a(Lcom/mimikko/user/beans/VipPrivilegeItem;Lcom/mimikko/user/beans/VipViewProfile;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/user/beans/VipPrivilegeItem;",
            "Lcom/mimikko/user/beans/VipViewProfile;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;",
            ">;"
        }
    .end annotation

    .line 165
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 166
    iget v8, p2, Lcom/mimikko/user/beans/VipViewProfile;->iconColorTint:I

    .line 167
    iget p2, p2, Lcom/mimikko/user/beans/VipViewProfile;->iconTextTint:I

    .line 168
    iget v1, p1, Lcom/mimikko/user/beans/VipPrivilegeItem;->level:I

    if-nez v1, :cond_0

    .line 170
    new-instance p1, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;

    sget v3, Lcom/mimikko/user/b$h;->ic_vip_item_max_energy:I

    sget v4, Lcom/mimikko/user/b$q;->vip_detail_extra_energy_desc_no_add:I

    move-object v1, p1

    move-object v2, p0

    move v5, v8

    move v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;-><init>(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;IIII)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 172
    new-instance p1, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;

    sget v3, Lcom/mimikko/user/b$h;->ic_vip_item_extra_exp:I

    sget v4, Lcom/mimikko/user/b$q;->vip_detail_extra_exp_desc_no_add:I

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;-><init>(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;IIII)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 174
    new-instance p1, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;

    sget v3, Lcom/mimikko/user/b$h;->ic_vip_item_hour_energy:I

    sget v4, Lcom/mimikko/user/b$q;->vip_detail_extra_love_desc_no_add:I

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;-><init>(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;IIII)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 176
    new-instance p1, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;

    sget v3, Lcom/mimikko/user/b$h;->ic_vip_item_resign_card:I

    sget v4, Lcom/mimikko/user/b$q;->vip_detail_extra_registCard_desc_no_add:I

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;-><init>(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;IIII)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 179
    :cond_0
    new-instance v9, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;

    sget v3, Lcom/mimikko/user/b$h;->ic_vip_item_max_energy:I

    sget v4, Lcom/mimikko/user/b$q;->vip_item_msg_max_energy:I

    iget v5, p1, Lcom/mimikko/user/beans/VipPrivilegeItem;->maxEnergy:I

    move-object v1, v9

    move-object v2, p0

    move v6, v8

    move v7, p2

    invoke-direct/range {v1 .. v7}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;-><init>(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;IIIII)V

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 181
    new-instance v9, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;

    sget v3, Lcom/mimikko/user/b$h;->ic_vip_item_extra_exp:I

    sget v4, Lcom/mimikko/user/b$q;->vip_item_extra_exp:I

    iget v5, p1, Lcom/mimikko/user/beans/VipPrivilegeItem;->extraExp:I

    move-object v1, v9

    invoke-direct/range {v1 .. v7}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;-><init>(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;IIIII)V

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 183
    new-instance v9, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;

    sget v3, Lcom/mimikko/user/b$h;->ic_vip_item_hour_energy:I

    sget v4, Lcom/mimikko/user/b$q;->vip_item_hour_energy:I

    iget v5, p1, Lcom/mimikko/user/beans/VipPrivilegeItem;->hourEnergy:I

    move-object v1, v9

    invoke-direct/range {v1 .. v7}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;-><init>(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;IIIII)V

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 185
    new-instance v9, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;

    sget v3, Lcom/mimikko/user/b$h;->ic_vip_item_resign_card:I

    sget v4, Lcom/mimikko/user/b$q;->vip_item_resign_card:I

    iget v5, p1, Lcom/mimikko/user/beans/VipPrivilegeItem;->resignCardCount:I

    move-object v1, v9

    invoke-direct/range {v1 .. v7}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;-><init>(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;IIIII)V

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 187
    new-instance p1, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;

    sget v3, Lcom/mimikko/user/b$h;->ic_vip_item_letter:I

    sget v4, Lcom/mimikko/user/b$q;->vip_privilege_item_note_letter:I

    move-object v1, p1

    move v5, v8

    move v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;-><init>(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;IIII)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 189
    new-instance p1, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;

    sget v3, Lcom/mimikko/user/b$h;->ic_vip_item_lottery:I

    sget v4, Lcom/mimikko/user/b$q;->vip_privilege_item_lottery:I

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;-><init>(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;IIII)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 191
    new-instance p1, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;

    sget v3, Lcom/mimikko/user/b$h;->ic_vip_item_title:I

    sget v4, Lcom/mimikko/user/b$q;->vip_privilege_item_title:I

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;-><init>(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;IIII)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 193
    new-instance p1, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;

    sget v3, Lcom/mimikko/user/b$h;->ic_vip_item_appearences:I

    sget v4, Lcom/mimikko/user/b$q;->vip_privilege_item_appearences:I

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$c;-><init>(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;IIII)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    return-object v0
.end method

.method static synthetic a(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;)Ljava/util/List;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->duW:Ljava/util/List;

    return-object p0
.end method

.method private a(Lcom/mimikko/user/widget/UserExtraInfoView;Z)V
    .locals 3

    .line 254
    invoke-virtual {p0}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 255
    invoke-virtual {p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->getPrimaryView()Landroid/widget/TextView;

    move-result-object v1

    if-eqz p2, :cond_0

    sget v2, Lcom/mimikko/user/b$f;->textColorBlackTint:I

    .line 256
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    goto :goto_0

    :cond_0
    sget v2, Lcom/mimikko/user/b$f;->textColorWhite:I

    .line 257
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    .line 255
    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 258
    invoke-virtual {p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->getSecondaryView()Landroid/widget/TextView;

    move-result-object v1

    if-eqz p2, :cond_1

    sget v2, Lcom/mimikko/user/b$f;->textColorBlackTint:I

    .line 259
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    goto :goto_1

    :cond_1
    sget v2, Lcom/mimikko/user/b$f;->textColorWhite:I

    .line 260
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    .line 258
    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 261
    invoke-virtual {p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->getTertiaryView()Landroid/widget/TextView;

    move-result-object p1

    if-eqz p2, :cond_2

    sget p2, Lcom/mimikko/user/b$f;->textColorBlackTint:I

    .line 262
    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    goto :goto_2

    :cond_2
    sget p2, Lcom/mimikko/user/b$f;->textColorWhite:I

    .line 263
    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    .line 261
    :goto_2
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private a(Lcom/mimikko/user/beans/VipPrivilegeItem;)Z
    .locals 0

    .line 267
    iget p1, p1, Lcom/mimikko/user/beans/VipPrivilegeItem;->level:I

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private synthetic aE(Landroid/view/View;)V
    .locals 2

    .line 127
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/store/shopcenter"

    .line 128
    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string v0, "WhichPage"

    const-string v1, "Vip"

    .line 129
    invoke-virtual {p1, v0, v1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 130
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;)Ljava/util/List;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->duX:Ljava/util/List;

    return-object p0
.end method

.method public static synthetic lambda$LAB0Ewr9nUk0ZNAsGGY-wlaTGpM(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->aE(Landroid/view/View;)V

    return-void
.end method

.method private po(I)V
    .locals 4

    .line 160
    iget-object v0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->drU:Landroid/widget/TextView;

    if-nez p1, :cond_0

    sget p1, Lcom/mimikko/user/b$q;->user_privilege_title:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    sget v1, Lcom/mimikko/user/b$q;->vip_privilege_title:I

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 161
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v3

    invoke-virtual {p0, v1, v2}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 160
    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private q(Landroid/view/ViewGroup;I)Lcom/mimikko/user/widget/VipCardContainerView;
    .locals 12

    const-string v0, "VipDetailActivity"

    .line 200
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "createVipCardView: position="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    iget-object v0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->duW:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/beans/VipViewProfile;

    .line 202
    iget-object v1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->duX:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/user/beans/VipPrivilegeItem;

    .line 203
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    sget v3, Lcom/mimikko/user/b$l;->layout_vip_info_card:I

    const/4 v4, 0x0

    .line 204
    invoke-virtual {v2, v3, p1, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/mimikko/user/widget/VipCardContainerView;

    .line 206
    sget v3, Lcom/mimikko/user/b$i;->tv_vip_detail_title:I

    invoke-virtual {v2, v3}, Lcom/mimikko/user/widget/VipCardContainerView;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 207
    sget v5, Lcom/mimikko/user/b$i;->tv_vip_detail_sub_title:I

    invoke-virtual {v2, v5}, Lcom/mimikko/user/widget/VipCardContainerView;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    .line 208
    sget v6, Lcom/mimikko/user/b$i;->layout_vip_detail_extra_coins:I

    invoke-virtual {v2, v6}, Lcom/mimikko/user/widget/VipCardContainerView;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/mimikko/user/widget/UserExtraInfoView;

    .line 209
    sget v7, Lcom/mimikko/user/b$i;->layout_vip_detail_extra_love:I

    invoke-virtual {v2, v7}, Lcom/mimikko/user/widget/VipCardContainerView;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/mimikko/user/widget/UserExtraInfoView;

    .line 210
    sget v8, Lcom/mimikko/user/b$i;->layout_vip_detail_extra_exp:I

    invoke-virtual {v2, v8}, Lcom/mimikko/user/widget/VipCardContainerView;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Lcom/mimikko/user/widget/UserExtraInfoView;

    .line 212
    iget v9, v0, Lcom/mimikko/user/beans/VipViewProfile;->cardStartColor:I

    iget v10, v0, Lcom/mimikko/user/beans/VipViewProfile;->cardEndColor:I

    invoke-virtual {v2, v9, v10}, Lcom/mimikko/user/widget/VipCardContainerView;->setGradientColors(II)V

    .line 213
    iget v9, v0, Lcom/mimikko/user/beans/VipViewProfile;->cardShadowColor:I

    invoke-virtual {v2, v9}, Lcom/mimikko/user/widget/VipCardContainerView;->setShadowColor(I)V

    .line 214
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    iget v9, v0, Lcom/mimikko/user/beans/VipViewProfile;->cardCharaDrawableRes:I

    invoke-static {p1, v9}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/mimikko/user/widget/VipCardContainerView;->setCharaDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 215
    iget-boolean p1, v0, Lcom/mimikko/user/beans/VipViewProfile;->isDark:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v9, Lcom/mimikko/user/b$f;->textColorBlackTint:I

    invoke-virtual {p1, v9}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    goto :goto_0

    .line 216
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v9, Lcom/mimikko/user/b$f;->textColorWhite:I

    invoke-virtual {p1, v9}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    .line 215
    :goto_0
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 218
    invoke-direct {p0, v1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->a(Lcom/mimikko/user/beans/VipPrivilegeItem;)Z

    move-result p1

    const/4 v9, 0x1

    if-eqz p1, :cond_1

    sget p1, Lcom/mimikko/user/b$q;->mimikko_vip_level:I

    new-array v10, v9, [Ljava/lang/Object;

    iget v11, v1, Lcom/mimikko/user/beans/VipPrivilegeItem;->level:I

    .line 219
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v4

    invoke-virtual {p0, p1, v10}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    sget p1, Lcom/mimikko/user/b$q;->common_user:I

    .line 220
    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 218
    :goto_1
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 222
    iget-object p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->duX:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v9

    if-ne p2, p1, :cond_2

    sget p1, Lcom/mimikko/user/b$q;->vip_subtitle_max_level:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 223
    :cond_2
    invoke-direct {p0, v1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->a(Lcom/mimikko/user/beans/VipPrivilegeItem;)Z

    move-result p1

    if-eqz p1, :cond_3

    sget p1, Lcom/mimikko/user/b$q;->mimikko_vip_content_desc:I

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    iget v3, v1, Lcom/mimikko/user/beans/VipPrivilegeItem;->remarkDays:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, p2, v4

    iget v3, v1, Lcom/mimikko/user/beans/VipPrivilegeItem;->level:I

    add-int/2addr v3, v9

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, p2, v9

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_3
    sget p1, Lcom/mimikko/user/b$q;->common_user_content_desc:I

    .line 224
    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 222
    :goto_2
    invoke-virtual {v5, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 225
    iget-boolean p1, v0, Lcom/mimikko/user/beans/VipViewProfile;->isDark:Z

    invoke-direct {p0, v6, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->a(Lcom/mimikko/user/widget/UserExtraInfoView;Z)V

    .line 226
    iget-boolean p1, v0, Lcom/mimikko/user/beans/VipViewProfile;->isDark:Z

    invoke-direct {p0, v7, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->a(Lcom/mimikko/user/widget/UserExtraInfoView;Z)V

    .line 227
    iget-boolean p1, v0, Lcom/mimikko/user/beans/VipViewProfile;->isDark:Z

    invoke-direct {p0, v8, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->a(Lcom/mimikko/user/widget/UserExtraInfoView;Z)V

    .line 228
    sget p1, Lcom/mimikko/user/b$q;->add_percent:I

    new-array p2, v9, [Ljava/lang/Object;

    iget v0, v1, Lcom/mimikko/user/beans/VipPrivilegeItem;->coinPercent:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, v4

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setPrimaryText(Ljava/lang/CharSequence;)V

    .line 229
    sget p1, Lcom/mimikko/user/b$q;->vip_coin:I

    invoke-virtual {v6, p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setSecondaryText(I)V

    .line 230
    invoke-direct {p0, v1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->a(Lcom/mimikko/user/beans/VipPrivilegeItem;)Z

    move-result p1

    if-eqz p1, :cond_4

    sget p1, Lcom/mimikko/user/b$q;->vip_detail_extra_coins_desc:I

    new-array p2, v9, [Ljava/lang/Object;

    iget v0, v1, Lcom/mimikko/user/beans/VipPrivilegeItem;->extraCoins:I

    .line 231
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, v4

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    :cond_4
    sget p1, Lcom/mimikko/user/b$q;->vip_detail_extra_coins_desc_no_add:I

    .line 232
    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 230
    :goto_3
    invoke-virtual {v6, p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setTertiaryText(Ljava/lang/CharSequence;)V

    .line 234
    sget p1, Lcom/mimikko/user/b$q;->add_percent:I

    new-array p2, v9, [Ljava/lang/Object;

    iget v0, v1, Lcom/mimikko/user/beans/VipPrivilegeItem;->lovePercent:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, v4

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setPrimaryText(Ljava/lang/CharSequence;)V

    .line 235
    sget p1, Lcom/mimikko/user/b$q;->vip_love:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setSecondaryText(Ljava/lang/CharSequence;)V

    .line 236
    invoke-direct {p0, v1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->a(Lcom/mimikko/user/beans/VipPrivilegeItem;)Z

    move-result p1

    if-eqz p1, :cond_5

    sget p1, Lcom/mimikko/user/b$q;->vip_detail_extra_love_desc:I

    new-array p2, v9, [Ljava/lang/Object;

    iget v0, v1, Lcom/mimikko/user/beans/VipPrivilegeItem;->hourEnergy:I

    .line 237
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, v4

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_4

    :cond_5
    sget p1, Lcom/mimikko/user/b$q;->vip_detail_extra_love_desc_no_add:I

    .line 238
    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 236
    :goto_4
    invoke-virtual {v7, p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setTertiaryText(Ljava/lang/CharSequence;)V

    .line 240
    sget p1, Lcom/mimikko/user/b$q;->add_percent:I

    new-array p2, v9, [Ljava/lang/Object;

    iget v0, v1, Lcom/mimikko/user/beans/VipPrivilegeItem;->expPercent:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, v4

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v8, p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setPrimaryText(Ljava/lang/CharSequence;)V

    .line 241
    sget p1, Lcom/mimikko/user/b$q;->vip_exp:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v8, p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setSecondaryText(Ljava/lang/CharSequence;)V

    .line 242
    invoke-direct {p0, v1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->a(Lcom/mimikko/user/beans/VipPrivilegeItem;)Z

    move-result p1

    if-eqz p1, :cond_6

    sget p1, Lcom/mimikko/user/b$q;->vip_detail_extra_exp_desc:I

    new-array p2, v9, [Ljava/lang/Object;

    iget v0, v1, Lcom/mimikko/user/beans/VipPrivilegeItem;->extraExp:I

    .line 243
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, v4

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_5

    :cond_6
    sget p1, Lcom/mimikko/user/b$q;->vip_detail_extra_exp_desc_no_add:I

    .line 244
    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 242
    :goto_5
    invoke-virtual {v8, p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setTertiaryText(Ljava/lang/CharSequence;)V

    .line 246
    invoke-direct {p0, v1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->a(Lcom/mimikko/user/beans/VipPrivilegeItem;)Z

    move-result p1

    if-eqz p1, :cond_7

    sget p1, Lcom/mimikko/user/b$h;->ic_arrow_up_10dp:I

    goto :goto_6

    :cond_7
    const/4 p1, 0x0

    :goto_6
    invoke-virtual {v6, p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setTertiaryCompoundDrawable(I)V

    .line 247
    invoke-direct {p0, v1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->a(Lcom/mimikko/user/beans/VipPrivilegeItem;)Z

    move-result p1

    if-eqz p1, :cond_8

    sget p1, Lcom/mimikko/user/b$h;->ic_arrow_up_10dp:I

    goto :goto_7

    :cond_8
    const/4 p1, 0x0

    :goto_7
    invoke-virtual {v7, p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setTertiaryCompoundDrawable(I)V

    .line 248
    invoke-direct {p0, v1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->a(Lcom/mimikko/user/beans/VipPrivilegeItem;)Z

    move-result p1

    if-eqz p1, :cond_9

    sget v4, Lcom/mimikko/user/b$h;->ic_arrow_up_10dp:I

    :cond_9
    invoke-virtual {v8, v4}, Lcom/mimikko/user/widget/UserExtraInfoView;->setTertiaryCompoundDrawable(I)V

    return-object v2
.end method


# virtual methods
.method protected abX()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected getLayoutId()I
    .locals 1

    .line 79
    sget v0, Lcom/mimikko/user/b$l;->activity_vip_detail:I

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 84
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 85
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    .line 86
    invoke-static {p0}, Ldef/bhm;->ac(Landroid/app/Activity;)V

    .line 88
    sget p1, Lcom/mimikko/user/b$i;->main_content:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 89
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v0

    .line 90
    invoke-static {p0}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v2

    .line 91
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v3

    .line 89
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 93
    sget p1, Lcom/mimikko/user/b$i;->header_bg:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->dqL:Landroid/view/View;

    .line 94
    sget p1, Lcom/mimikko/user/b$i;->tv_vip_detail_privilege_title:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->drU:Landroid/widget/TextView;

    .line 96
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/ColorDrawable;-><init>()V

    iput-object p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->drt:Landroid/graphics/drawable/ColorDrawable;

    .line 97
    invoke-virtual {p0}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/mimikko/user/b$h;->img_user_center_bg_chara:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 98
    new-instance v0, Landroid/graphics/drawable/LayerDrawable;

    const/4 v1, 0x2

    new-array v2, v1, [Landroid/graphics/drawable/Drawable;

    iget-object v3, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->drt:Landroid/graphics/drawable/ColorDrawable;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    aput-object p1, v2, v3

    invoke-direct {v0, v2}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 99
    iget-object p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->dqL:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 101
    sget p1, Lcom/mimikko/user/b$i;->rlv_vip_privilege_list:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/RecyclerView;

    iput-object p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->duV:Landroid/support/v7/widget/RecyclerView;

    .line 102
    iget-object p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->duV:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {p1, v3}, Landroid/support/v7/widget/RecyclerView;->setHasFixedSize(Z)V

    const/high16 p1, 0x41a00000    # 20.0f

    .line 103
    invoke-static {p0, p1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    .line 104
    iget-object v0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->duV:Landroid/support/v7/widget/RecyclerView;

    new-instance v2, Ldef/bgm;

    invoke-direct {v2, v4, p1, v3, v4}, Ldef/bgm;-><init>(IIZZ)V

    invoke-virtual {v0, v2}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 106
    new-instance p1, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$b;

    invoke-direct {p1, p0}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$b;-><init>(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;)V

    iput-object p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->duY:Lcom/mimikko/user/function/vipdetail/VipDetailActivity$b;

    .line 107
    iget-object p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->duV:Landroid/support/v7/widget/RecyclerView;

    iget-object v0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->duY:Lcom/mimikko/user/function/vipdetail/VipDetailActivity$b;

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 109
    invoke-static {p0}, Ldef/bmc;->hp(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->duW:Ljava/util/List;

    .line 110
    invoke-static {p0}, Ldef/bmc;->hq(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->duX:Ljava/util/List;

    .line 111
    sget p1, Lcom/mimikko/user/b$i;->view_pager:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v4/view/ViewPager;

    iput-object p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->bYc:Landroid/support/v4/view/ViewPager;

    .line 112
    iget-object p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v1}, Landroid/support/v4/view/ViewPager;->setOffscreenPageLimit(I)V

    .line 113
    iget-object p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p0}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$g;->vip_card_view_pager_padding_h:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/support/v4/view/ViewPager;->setPageMargin(I)V

    .line 114
    iget-object p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, p0}, Landroid/support/v4/view/ViewPager;->addOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 115
    iget-object p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->bYc:Landroid/support/v4/view/ViewPager;

    new-instance v0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$a;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$a;-><init>(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 117
    iget-object p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->bYc:Landroid/support/v4/view/ViewPager;

    iget v0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->vipLevel:I

    invoke-virtual {p1, v0, v4}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    .line 119
    iget p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->vipLevel:I

    iget-object v0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->duX:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v3

    invoke-static {p1, v4, v0}, Ldef/bha;->c(III)I

    move-result p1

    iput p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->vipLevel:I

    .line 120
    sget p1, Lcom/mimikko/user/b$i;->tv_vip_detail_open_vip:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 121
    iget v0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->vipLevel:I

    if-nez v0, :cond_0

    sget v0, Lcom/mimikko/user/b$q;->open_vip:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/mimikko/user/b$q;->vip_renew:I

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 122
    iget v0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->vipLevel:I

    if-nez v0, :cond_1

    .line 123
    iget v0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->vipLevel:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->onPageSelected(I)V

    .line 126
    :cond_1
    new-instance v0, Lcom/mimikko/user/function/vipdetail/-$$Lambda$VipDetailActivity$LAB0Ewr9nUk0ZNAsGGY-wlaTGpM;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/vipdetail/-$$Lambda$VipDetailActivity$LAB0Ewr9nUk0ZNAsGGY-wlaTGpM;-><init>(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onPageScrollStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 2

    .line 137
    iget-object p3, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->duW:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/mimikko/user/beans/VipViewProfile;

    iget p3, p3, Lcom/mimikko/user/beans/VipViewProfile;->headerMaskColor:I

    .line 138
    iget-object v0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->duW:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-lt p1, v0, :cond_0

    move p1, p3

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->duW:Ljava/util/List;

    add-int/lit8 p1, p1, 0x1

    .line 139
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/VipViewProfile;

    iget p1, p1, Lcom/mimikko/user/beans/VipViewProfile;->headerMaskColor:I

    .line 140
    :goto_0
    iget-object v0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->drt:Landroid/graphics/drawable/ColorDrawable;

    invoke-static {}, Ldef/bfu;->atB()Ldef/bfu;

    move-result-object v1

    .line 141
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p2, p3, p1}, Ldef/bfu;->evaluate(FLjava/lang/Integer;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object p1

    .line 140
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/ColorDrawable;->setColor(I)V

    return-void
.end method

.method public onPageSelected(I)V
    .locals 2

    .line 146
    iget-object v0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->duX:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/beans/VipPrivilegeItem;

    .line 147
    iget-object v1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->duW:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/VipViewProfile;

    .line 148
    iget v1, v0, Lcom/mimikko/user/beans/VipPrivilegeItem;->level:I

    invoke-direct {p0, v1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->po(I)V

    .line 149
    invoke-direct {p0, v0, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->a(Lcom/mimikko/user/beans/VipPrivilegeItem;Lcom/mimikko/user/beans/VipViewProfile;)Ljava/util/List;

    move-result-object p1

    .line 150
    iget-object v0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->duY:Lcom/mimikko/user/function/vipdetail/VipDetailActivity$b;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$b;->setNewData(Ljava/util/List;)V

    return-void
.end method
