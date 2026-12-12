.class public Lcom/mimikko/user/function/main/c;
.super Ldef/bjq;
.source "VipPageFragment.java"

# interfaces
.implements Lcom/mimikko/user/function/main/b$b;


# static fields
.field private static final TAG:Ljava/lang/String; = "VipPageFragment"

.field public static final drf:Z = false

.field private static final drg:I = 0x1


# instance fields
.field dmn:Ldef/blo;

.field private dqL:Landroid/view/View;

.field private dqP:Lcom/mimikko/user/beans/UserVipInfo;

.field dqQ:Lcom/mimikko/user/function/main/b$a;

.field private drh:Lcom/mimikko/user/widget/VipCardContainerView;

.field private dri:Landroid/widget/FrameLayout;

.field private drj:Landroid/widget/TextView;

.field private drk:Landroid/widget/LinearLayout;

.field private drl:Landroid/widget/TextView;

.field private drm:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

.field private drn:Lcom/mimikko/user/widget/UserExtraInfoView;

.field private dro:Lcom/mimikko/user/widget/UserExtraInfoView;

.field private drp:Lcom/mimikko/user/widget/UserExtraInfoView;

.field private drq:Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;

.field private drr:Lcom/mimikko/user/function/main/view/VipLotteryLayout;

.field private drs:Lcom/mimikko/user/function/main/view/AmwayDailyLayout;

.field drt:Landroid/graphics/drawable/ColorDrawable;

.field dru:Ldef/blk;

.field private drv:Z

.field private drw:Z

.field private mDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 62
    invoke-direct {p0}, Ldef/bjq;-><init>()V

    const/4 v0, 0x0

    .line 88
    iput-boolean v0, p0, Lcom/mimikko/user/function/main/c;->drv:Z

    .line 89
    iput-boolean v0, p0, Lcom/mimikko/user/function/main/c;->drw:Z

    return-void
.end method

.method private ZR()V
    .locals 2

    .line 207
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drq:Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;

    new-instance v1, Lcom/mimikko/user/function/main/-$$Lambda$c$k4-dgzX1bLQOF7biHEpv_J1EiL4;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/main/-$$Lambda$c$k4-dgzX1bLQOF7biHEpv_J1EiL4;-><init>(Lcom/mimikko/user/function/main/c;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->setOnClickOpenVipListener(Landroid/view/View$OnClickListener;)V

    .line 217
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drq:Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;

    new-instance v1, Lcom/mimikko/user/function/main/-$$Lambda$c$urGCz_CnjXy0PPBeE9eCNKR1OCs;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/main/-$$Lambda$c$urGCz_CnjXy0PPBeE9eCNKR1OCs;-><init>(Lcom/mimikko/user/function/main/c;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->setOnClickVipPrivilegeListener(Landroid/view/View$OnClickListener;)V

    .line 224
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drr:Lcom/mimikko/user/function/main/view/VipLotteryLayout;

    new-instance v1, Lcom/mimikko/user/function/main/-$$Lambda$c$BXOTkBPJ8tcPjNyzEeKY0JWe3cs;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/main/-$$Lambda$c$BXOTkBPJ8tcPjNyzEeKY0JWe3cs;-><init>(Lcom/mimikko/user/function/main/c;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/main/view/VipLotteryLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 232
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drm:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    new-instance v1, Lcom/mimikko/user/function/main/-$$Lambda$c$uFHEDy7_w8LatYPGJi0preJCQdo;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/main/-$$Lambda$c$uFHEDy7_w8LatYPGJi0preJCQdo;-><init>(Lcom/mimikko/user/function/main/c;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 242
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drs:Lcom/mimikko/user/function/main/view/AmwayDailyLayout;

    new-instance v1, Lcom/mimikko/user/function/main/-$$Lambda$c$_UbGkgkVjD41i-q1nA271qyhfQc;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/main/-$$Lambda$c$_UbGkgkVjD41i-q1nA271qyhfQc;-><init>(Lcom/mimikko/user/function/main/c;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->setOnClickTodayAmwayListener(Landroid/view/View$OnClickListener;)V

    .line 255
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drs:Lcom/mimikko/user/function/main/view/AmwayDailyLayout;

    new-instance v1, Lcom/mimikko/user/function/main/-$$Lambda$c$B66XYCgOwCvCo9DEMcTeSdvo2W0;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/main/-$$Lambda$c$B66XYCgOwCvCo9DEMcTeSdvo2W0;-><init>(Lcom/mimikko/user/function/main/c;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->setOnClickHistoryAmwayListener(Landroid/view/View$OnClickListener;)V

    .line 266
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drp:Lcom/mimikko/user/widget/UserExtraInfoView;

    new-instance v1, Lcom/mimikko/user/function/main/-$$Lambda$c$PLyI8RqOYaXu6mDjxn44YCt_gpk;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/main/-$$Lambda$c$PLyI8RqOYaXu6mDjxn44YCt_gpk;-><init>(Lcom/mimikko/user/function/main/c;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/main/c;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/mimikko/user/function/main/c;->mDialog:Landroid/app/Dialog;

    return-object p1
.end method

.method private a(Lcom/mimikko/user/beans/InvitationCode;)V
    .locals 4

    .line 543
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/c;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$l;->dialog_invitation:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 545
    sget v1, Lcom/mimikko/user/b$i;->invitation_code:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 546
    invoke-virtual {p1}, Lcom/mimikko/user/beans/InvitationCode;->getInvitationCodeId()Ljava/lang/String;

    move-result-object p1

    .line 547
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 548
    invoke-direct {p0, p1, v2}, Lcom/mimikko/user/function/main/c;->q(Ljava/lang/String;Z)V

    .line 550
    new-instance v1, Ldef/bfz$a;

    invoke-virtual {p0}, Lcom/mimikko/user/function/main/c;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-direct {v1, v3}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 551
    invoke-virtual {v1, v0}, Ldef/bfz$a;->bW(Landroid/view/View;)Ldef/bfz$a;

    move-result-object v0

    .line 552
    invoke-virtual {v0, v2}, Ldef/bfz$a;->eJ(Z)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->copy:I

    new-instance v2, Lcom/mimikko/user/function/main/-$$Lambda$c$4ZNdBEaaDhb1Q5V2vrwc7Eu8j98;

    invoke-direct {v2, p0, p1}, Lcom/mimikko/user/function/main/-$$Lambda$c$4ZNdBEaaDhb1Q5V2vrwc7Eu8j98;-><init>(Lcom/mimikko/user/function/main/c;Ljava/lang/String;)V

    .line 553
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 557
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/main/c;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/main/c;I)V
    .locals 0

    .line 62
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/c;->pb(I)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/main/c;Lcom/mimikko/user/beans/InvitationCode;)V
    .locals 0

    .line 62
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/c;->a(Lcom/mimikko/user/beans/InvitationCode;)V

    return-void
.end method

.method private a(Lcom/mimikko/user/widget/UserExtraInfoView;Z)V
    .locals 3

    .line 194
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/c;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 195
    invoke-virtual {p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->getPrimaryView()Landroid/widget/TextView;

    move-result-object v1

    if-eqz p2, :cond_0

    sget v2, Lcom/mimikko/user/b$f;->textColorBlackTint:I

    .line 196
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    goto :goto_0

    :cond_0
    sget v2, Lcom/mimikko/user/b$f;->textColorWhite:I

    .line 197
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    .line 195
    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 198
    invoke-virtual {p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->getSecondaryView()Landroid/widget/TextView;

    move-result-object v1

    if-eqz p2, :cond_1

    sget v2, Lcom/mimikko/user/b$f;->textColorBlackTint:I

    .line 199
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    goto :goto_1

    :cond_1
    sget v2, Lcom/mimikko/user/b$f;->textColorWhite:I

    .line 200
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    .line 198
    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 201
    invoke-virtual {p1}, Lcom/mimikko/user/widget/UserExtraInfoView;->getTertiaryView()Landroid/widget/TextView;

    move-result-object p1

    if-eqz p2, :cond_2

    sget p2, Lcom/mimikko/user/b$f;->textColorBlackTint:I

    .line 202
    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    goto :goto_2

    :cond_2
    sget p2, Lcom/mimikko/user/b$f;->textColorWhite:I

    .line 203
    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    .line 201
    :goto_2
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/main/c;)Z
    .locals 0

    .line 62
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/c;->isDestroyed()Z

    move-result p0

    return p0
.end method

.method static synthetic a(Lcom/mimikko/user/function/main/c;Z)Z
    .locals 0

    .line 62
    iput-boolean p1, p0, Lcom/mimikko/user/function/main/c;->drw:Z

    return p1
.end method

.method public static aBl()Lcom/mimikko/user/function/main/c;
    .locals 1

    .line 95
    new-instance v0, Lcom/mimikko/user/function/main/c;

    invoke-direct {v0}, Lcom/mimikko/user/function/main/c;-><init>()V

    return-object v0
.end method

.method private aBm()V
    .locals 7

    .line 158
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget v1, v1, Lcom/mimikko/user/beans/UserVipInfo;->level:I

    invoke-static {v0, v1}, Ldef/bmc;->T(Landroid/content/Context;I)Lcom/mimikko/user/beans/VipViewProfile;

    move-result-object v0

    .line 159
    iget-object v1, p0, Lcom/mimikko/user/function/main/c;->drt:Landroid/graphics/drawable/ColorDrawable;

    iget v2, v0, Lcom/mimikko/user/beans/VipViewProfile;->headerMaskColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/ColorDrawable;->setColor(I)V

    .line 160
    iget-object v1, p0, Lcom/mimikko/user/function/main/c;->drh:Lcom/mimikko/user/widget/VipCardContainerView;

    iget v2, v0, Lcom/mimikko/user/beans/VipViewProfile;->cardStartColor:I

    iget v3, v0, Lcom/mimikko/user/beans/VipViewProfile;->cardEndColor:I

    invoke-virtual {v1, v2, v3}, Lcom/mimikko/user/widget/VipCardContainerView;->setGradientColors(II)V

    .line 161
    iget-object v1, p0, Lcom/mimikko/user/function/main/c;->drh:Lcom/mimikko/user/widget/VipCardContainerView;

    iget-object v2, p0, Lcom/mimikko/user/function/main/c;->mContext:Landroid/content/Context;

    iget v3, v0, Lcom/mimikko/user/beans/VipViewProfile;->cardCharaDrawableRes:I

    invoke-static {v2, v3}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimikko/user/widget/VipCardContainerView;->setCharaDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 163
    iget-object v1, p0, Lcom/mimikko/user/function/main/c;->drj:Landroid/widget/TextView;

    iget v2, v0, Lcom/mimikko/user/beans/VipViewProfile;->level:I

    if-lez v2, :cond_0

    sget v2, Lcom/mimikko/user/b$q;->vip_top_title_msg:I

    goto :goto_0

    :cond_0
    sget v2, Lcom/mimikko/user/b$q;->not_vip_top_title_msg:I

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 165
    iget-object v1, p0, Lcom/mimikko/user/function/main/c;->drl:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->isVip()Z

    move-result v2

    if-eqz v2, :cond_1

    sget v2, Lcom/mimikko/user/b$q;->mimikko_vip_level:I

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget v5, v5, Lcom/mimikko/user/beans/UserVipInfo;->level:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {p0, v2, v3}, Lcom/mimikko/user/function/main/c;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_1
    sget v2, Lcom/mimikko/user/b$q;->common_user:I

    .line 166
    invoke-virtual {p0, v2}, Lcom/mimikko/user/function/main/c;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 165
    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 168
    iget-object v1, p0, Lcom/mimikko/user/function/main/c;->drm:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->isVip()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mimikko/user/function/main/c;->mContext:Landroid/content/Context;

    new-instance v4, Ljava/util/Date;

    iget-object v5, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget-wide v5, v5, Lcom/mimikko/user/beans/UserVipInfo;->expireTime:J

    invoke-direct {v4, v5, v6}, Ljava/util/Date;-><init>(J)V

    sget v5, Lcom/mimikko/user/b$q;->mine_page_vip_expire_time_format:I

    .line 169
    invoke-static {v3, v4, v5}, Ldef/bgs;->a(Landroid/content/Context;Ljava/util/Date;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\u8fc7\u671f"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_2
    const-string v2, "\u4e86\u89e3\u4f1a\u5458\u7b49\u7ea7\u53ca\u798f\u5229"

    .line 168
    :goto_2
    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 172
    iget-object v1, p0, Lcom/mimikko/user/function/main/c;->drm:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    .line 173
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->isVip()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    move-object v2, v3

    goto :goto_3

    :cond_3
    iget-object v2, p0, Lcom/mimikko/user/function/main/c;->mContext:Landroid/content/Context;

    sget v4, Lcom/mimikko/user/b$h;->ic_arrow_right_15dp:I

    invoke-static {v2, v4}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 172
    :goto_3
    invoke-virtual {v1, v3, v3, v2, v3}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 176
    iget-object v1, p0, Lcom/mimikko/user/function/main/c;->drl:Landroid/widget/TextView;

    iget-boolean v2, v0, Lcom/mimikko/user/beans/VipViewProfile;->isDark:Z

    if-eqz v2, :cond_4

    invoke-virtual {p0}, Lcom/mimikko/user/function/main/c;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/mimikko/user/b$f;->textColorBlackTint:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    goto :goto_4

    .line 177
    :cond_4
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/c;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/mimikko/user/b$f;->textColorWhite:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    .line 176
    :goto_4
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 178
    iget-object v1, p0, Lcom/mimikko/user/function/main/c;->drn:Lcom/mimikko/user/widget/UserExtraInfoView;

    iget-boolean v2, v0, Lcom/mimikko/user/beans/VipViewProfile;->isDark:Z

    invoke-direct {p0, v1, v2}, Lcom/mimikko/user/function/main/c;->a(Lcom/mimikko/user/widget/UserExtraInfoView;Z)V

    .line 179
    iget-object v1, p0, Lcom/mimikko/user/function/main/c;->dro:Lcom/mimikko/user/widget/UserExtraInfoView;

    iget-boolean v2, v0, Lcom/mimikko/user/beans/VipViewProfile;->isDark:Z

    invoke-direct {p0, v1, v2}, Lcom/mimikko/user/function/main/c;->a(Lcom/mimikko/user/widget/UserExtraInfoView;Z)V

    .line 180
    iget-object v1, p0, Lcom/mimikko/user/function/main/c;->drp:Lcom/mimikko/user/widget/UserExtraInfoView;

    iget-boolean v0, v0, Lcom/mimikko/user/beans/VipViewProfile;->isDark:Z

    invoke-direct {p0, v1, v0}, Lcom/mimikko/user/function/main/c;->a(Lcom/mimikko/user/widget/UserExtraInfoView;Z)V

    .line 182
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drq:Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;

    iget-object v1, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget v1, v1, Lcom/mimikko/user/beans/UserVipInfo;->level:I

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->pd(I)V

    .line 183
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drs:Lcom/mimikko/user/function/main/view/AmwayDailyLayout;

    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->isVip()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->fz(Z)V

    .line 185
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget-boolean v0, v0, Lcom/mimikko/user/beans/UserVipInfo;->isCanUpLevel:Z

    if-eqz v0, :cond_5

    .line 186
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drq:Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;

    invoke-virtual {v0}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->aBy()V

    .line 188
    :cond_5
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->aBs()V

    .line 189
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->aBt()V

    .line 190
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->aBu()V

    return-void
.end method

.method private aBn()V
    .locals 3

    .line 284
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->act()V

    .line 285
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->dmn:Ldef/blo;

    invoke-interface {v0}, Ldef/blo;->aCI()Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/main/c$1;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/main/c$1;-><init>(Lcom/mimikko/user/function/main/c;)V

    sget-object v2, Lcom/trello/rxlifecycle2/android/FragmentEvent;->DESTROY:Lcom/trello/rxlifecycle2/android/FragmentEvent;

    .line 324
    invoke-virtual {p0, v2}, Lcom/mimikko/user/function/main/c;->a(Lcom/trello/rxlifecycle2/android/FragmentEvent;)Ldef/bnu;

    move-result-object v2

    .line 285
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private aBo()V
    .locals 3

    .line 331
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->act()V

    .line 332
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->dmn:Ldef/blo;

    invoke-interface {v0}, Ldef/blo;->aCK()Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/main/c$2;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/main/c$2;-><init>(Lcom/mimikko/user/function/main/c;)V

    sget-object v2, Lcom/trello/rxlifecycle2/android/FragmentEvent;->DESTROY:Lcom/trello/rxlifecycle2/android/FragmentEvent;

    .line 356
    invoke-virtual {p0, v2}, Lcom/mimikko/user/function/main/c;->a(Lcom/trello/rxlifecycle2/android/FragmentEvent;)Ldef/bnu;

    move-result-object v2

    .line 332
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private aBp()V
    .locals 3

    .line 363
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->dmn:Ldef/blo;

    const-string v1, "Vip"

    invoke-interface {v0, v1}, Ldef/blo;->lt(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/main/c$3;

    .line 364
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/c;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/mimikko/user/function/main/c$3;-><init>(Lcom/mimikko/user/function/main/c;Landroid/content/Context;)V

    sget-object v2, Lcom/trello/rxlifecycle2/android/FragmentEvent;->DESTROY:Lcom/trello/rxlifecycle2/android/FragmentEvent;

    .line 384
    invoke-virtual {p0, v2}, Lcom/mimikko/user/function/main/c;->a(Lcom/trello/rxlifecycle2/android/FragmentEvent;)Ldef/bnu;

    move-result-object v2

    .line 363
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private aBq()V
    .locals 3

    .line 415
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/store/shopcenter"

    .line 416
    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "WhichPage"

    const-string v2, "Vip"

    .line 417
    invoke-virtual {v0, v1, v2}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object v0

    .line 418
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/c;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private aBr()V
    .locals 2

    .line 422
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drs:Lcom/mimikko/user/function/main/view/AmwayDailyLayout;

    iget-object v1, p0, Lcom/mimikko/user/function/main/c;->dru:Ldef/blk;

    invoke-virtual {v0, v1}, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->a(Ldef/blk;)V

    return-void
.end method

.method private aBs()V
    .locals 8

    .line 426
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->isVip()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    .line 427
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget v3, v3, Lcom/mimikko/user/beans/UserVipInfo;->level:I

    invoke-static {v0, v3}, Ldef/bmc;->U(Landroid/content/Context;I)Lcom/mimikko/user/beans/VipPrivilegeItem;

    move-result-object v0

    .line 428
    iget-object v3, p0, Lcom/mimikko/user/function/main/c;->mContext:Landroid/content/Context;

    invoke-static {v3}, Ldef/bmc;->hr(Landroid/content/Context;)Lcom/mimikko/user/beans/VipPrivilegeItem;

    move-result-object v3

    iget v3, v3, Lcom/mimikko/user/beans/VipPrivilegeItem;->level:I

    .line 430
    iget v4, v0, Lcom/mimikko/user/beans/VipPrivilegeItem;->level:I

    if-ge v4, v3, :cond_0

    iget v0, v0, Lcom/mimikko/user/beans/VipPrivilegeItem;->remarkDays:I

    iget-object v4, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget v4, v4, Lcom/mimikko/user/beans/UserVipInfo;->activeDays:I

    sub-int/2addr v0, v4

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 433
    :goto_0
    iget-object v4, p0, Lcom/mimikko/user/function/main/c;->drn:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v5, Lcom/mimikko/user/b$q;->how_day:I

    new-array v6, v1, [Ljava/lang/Object;

    iget-object v7, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    if-nez v7, :cond_1

    const/4 v7, 0x0

    goto :goto_1

    :cond_1
    iget-object v7, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget v7, v7, Lcom/mimikko/user/beans/UserVipInfo;->activeDays:I

    :goto_1
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v2

    invoke-virtual {p0, v5, v6}, Lcom/mimikko/user/function/main/c;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/mimikko/user/widget/UserExtraInfoView;->setPrimaryText(Ljava/lang/CharSequence;)V

    .line 435
    iget-object v4, p0, Lcom/mimikko/user/function/main/c;->drn:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v5, Lcom/mimikko/user/b$q;->vip_active_day_dsc:I

    invoke-virtual {p0, v5}, Lcom/mimikko/user/function/main/c;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/mimikko/user/widget/UserExtraInfoView;->setSecondaryText(Ljava/lang/CharSequence;)V

    .line 436
    iget-object v4, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget v4, v4, Lcom/mimikko/user/beans/UserVipInfo;->level:I

    if-ne v4, v3, :cond_2

    .line 437
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drn:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v1, Lcom/mimikko/user/b$q;->vip_subtitle_max_level:I

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setTertiaryText(I)V

    goto :goto_2

    .line 438
    :cond_2
    iget-object v3, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget-boolean v3, v3, Lcom/mimikko/user/beans/UserVipInfo;->isCanUpLevel:Z

    if-nez v3, :cond_3

    .line 439
    iget-object v3, p0, Lcom/mimikko/user/function/main/c;->drn:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v4, Lcom/mimikko/user/b$q;->vip_upgrade_dist_day:I

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v2

    invoke-virtual {p0, v4, v1}, Lcom/mimikko/user/function/main/c;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/mimikko/user/widget/UserExtraInfoView;->setTertiaryText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 441
    :cond_3
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drn:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v1, Lcom/mimikko/user/b$q;->vip_upgrade_dist_ready:I

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setTertiaryText(I)V

    goto :goto_2

    .line 444
    :cond_4
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drn:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v3, Lcom/mimikko/user/b$q;->add_percent:I

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    invoke-virtual {p0, v3, v1}, Lcom/mimikko/user/function/main/c;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setPrimaryText(Ljava/lang/CharSequence;)V

    .line 445
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drn:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v1, Lcom/mimikko/user/b$q;->vip_coin:I

    invoke-virtual {p0, v1}, Lcom/mimikko/user/function/main/c;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setSecondaryText(Ljava/lang/CharSequence;)V

    .line 446
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drn:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v1, Lcom/mimikko/user/b$q;->vip_detail_extra_coins_desc_no_add:I

    invoke-virtual {p0, v1}, Lcom/mimikko/user/function/main/c;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setTertiaryText(Ljava/lang/CharSequence;)V

    :goto_2
    return-void
.end method

.method private aBt()V
    .locals 7

    .line 451
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->isVip()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 452
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->dro:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v3, Lcom/mimikko/user/b$q;->how_pieces:I

    new-array v4, v1, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget v5, v5, Lcom/mimikko/user/beans/UserVipInfo;->resignTimes:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v2

    invoke-virtual {p0, v3, v4}, Lcom/mimikko/user/function/main/c;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/mimikko/user/widget/UserExtraInfoView;->setPrimaryText(Ljava/lang/CharSequence;)V

    .line 453
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->dro:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v3, Lcom/mimikko/user/b$q;->resgin_card:I

    invoke-virtual {p0, v3}, Lcom/mimikko/user/function/main/c;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/mimikko/user/widget/UserExtraInfoView;->setSecondaryText(Ljava/lang/CharSequence;)V

    .line 454
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->dro:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v3, Lcom/mimikko/user/b$q;->next_resign_card_get_time:I

    new-array v1, v1, [Ljava/lang/Object;

    new-instance v4, Ljava/util/Date;

    iget-object v5, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget-wide v5, v5, Lcom/mimikko/user/beans/UserVipInfo;->resignNextGetTime:J

    invoke-direct {v4, v5, v6}, Ljava/util/Date;-><init>(J)V

    invoke-static {v4}, Ldef/bgs;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v2

    invoke-virtual {p0, v3, v1}, Lcom/mimikko/user/function/main/c;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setTertiaryText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 456
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->dro:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v3, Lcom/mimikko/user/b$q;->add_percent:I

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    invoke-virtual {p0, v3, v1}, Lcom/mimikko/user/function/main/c;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setPrimaryText(Ljava/lang/CharSequence;)V

    .line 457
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->dro:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v1, Lcom/mimikko/user/b$q;->vip_love:I

    invoke-virtual {p0, v1}, Lcom/mimikko/user/function/main/c;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setSecondaryText(Ljava/lang/CharSequence;)V

    .line 458
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->dro:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v1, Lcom/mimikko/user/b$q;->vip_detail_extra_love_desc_no_add:I

    invoke-virtual {p0, v1}, Lcom/mimikko/user/function/main/c;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setTertiaryText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method private aBu()V
    .locals 5

    .line 463
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->isVip()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 464
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drp:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v3, Lcom/mimikko/user/b$q;->several:I

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget v4, v4, Lcom/mimikko/user/beans/UserVipInfo;->invitationCodeCount:I

    .line 465
    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    .line 464
    invoke-virtual {p0, v3, v1}, Lcom/mimikko/user/function/main/c;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setPrimaryText(Ljava/lang/CharSequence;)V

    .line 466
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drp:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v1, Lcom/mimikko/user/b$q;->invite_code:I

    invoke-virtual {p0, v1}, Lcom/mimikko/user/function/main/c;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setSecondaryText(Ljava/lang/CharSequence;)V

    .line 467
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drp:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v1, Lcom/mimikko/user/b$q;->click_creat_invitation_code:I

    invoke-virtual {p0, v1}, Lcom/mimikko/user/function/main/c;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setTertiaryText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 469
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drp:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v3, Lcom/mimikko/user/b$q;->add_percent:I

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    invoke-virtual {p0, v3, v1}, Lcom/mimikko/user/function/main/c;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setPrimaryText(Ljava/lang/CharSequence;)V

    .line 470
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drp:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v1, Lcom/mimikko/user/b$q;->vip_exp:I

    invoke-virtual {p0, v1}, Lcom/mimikko/user/function/main/c;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setSecondaryText(Ljava/lang/CharSequence;)V

    .line 471
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drp:Lcom/mimikko/user/widget/UserExtraInfoView;

    sget v1, Lcom/mimikko/user/b$q;->vip_detail_extra_exp_desc_no_add:I

    invoke-virtual {p0, v1}, Lcom/mimikko/user/function/main/c;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/UserExtraInfoView;->setTertiaryText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method private aBv()V
    .locals 3

    .line 504
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->dismissDialog()V

    .line 505
    new-instance v0, Ldef/bfz$a;

    invoke-virtual {p0}, Lcom/mimikko/user/function/main/c;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/mimikko/user/b$h;->ic_vip_dialog_tip_img:I

    .line 506
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->vip_open_vip_privilege_tip_msg:I

    .line 507
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->open_vip:I

    new-instance v2, Lcom/mimikko/user/function/main/-$$Lambda$c$-hBXFjsT_823DAOfKFltlsHR5QM;

    invoke-direct {v2, p0}, Lcom/mimikko/user/function/main/-$$Lambda$c$-hBXFjsT_823DAOfKFltlsHR5QM;-><init>(Lcom/mimikko/user/function/main/c;)V

    .line 508
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 511
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/main/c;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private aBw()V
    .locals 3

    .line 524
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->dismissDialog()V

    .line 525
    new-instance v0, Ldef/bfz$a;

    invoke-virtual {p0}, Lcom/mimikko/user/function/main/c;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/mimikko/user/b$h;->ic_prompt_network_failed_100dp:I

    .line 526
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->vip_lotter_failed_tip_msg:I

    .line 527
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->confirm:I

    const/4 v2, 0x0

    .line 528
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 529
    invoke-virtual {v0}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/main/c;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private synthetic aF(Landroid/view/View;)V
    .locals 0

    .line 225
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->isVip()Z

    move-result p1

    if-nez p1, :cond_0

    .line 226
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->aBv()V

    return-void

    .line 229
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->aBn()V

    return-void
.end method

.method private synthetic aG(Landroid/view/View;)V
    .locals 0

    .line 208
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->isVip()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 210
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->aBo()V

    goto :goto_0

    .line 213
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->aBq()V

    :goto_0
    return-void
.end method

.method private act()V
    .locals 1

    .line 561
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bfy;->fU(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/main/c;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method static synthetic b(Lcom/mimikko/user/function/main/c;)Lcom/mimikko/user/beans/UserVipInfo;
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    return-object p0
.end method

.method static synthetic b(Lcom/mimikko/user/function/main/c;Z)Z
    .locals 0

    .line 62
    iput-boolean p1, p0, Lcom/mimikko/user/function/main/c;->drv:Z

    return p1
.end method

.method private synthetic bJ(Landroid/view/View;)V
    .locals 2

    .line 219
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/user/vip_detail"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string v0, "vipLevel"

    iget-object v1, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget v1, v1, Lcom/mimikko/user/beans/UserVipInfo;->level:I

    .line 220
    invoke-virtual {p1, v0, v1}, Ldef/att;->p(Ljava/lang/String;I)Ldef/att;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->mContext:Landroid/content/Context;

    .line 221
    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/user/function/main/c;)V
    .locals 0

    .line 62
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->dismissDialog()V

    return-void
.end method

.method private synthetic cE(Landroid/view/View;)V
    .locals 1

    .line 267
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->isVip()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 270
    :cond_0
    iget-object p1, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget p1, p1, Lcom/mimikko/user/beans/UserVipInfo;->invitationCodeCount:I

    if-gtz p1, :cond_1

    .line 271
    iget-object p1, p0, Lcom/mimikko/user/function/main/c;->mContext:Landroid/content/Context;

    sget v0, Lcom/mimikko/user/b$q;->invite_code_none:I

    invoke-static {p1, v0}, Ldef/bht;->K(Landroid/content/Context;I)V

    return-void

    .line 274
    :cond_1
    iget-boolean p1, p0, Lcom/mimikko/user/function/main/c;->drv:Z

    if-nez p1, :cond_2

    .line 275
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->aBp()V

    :cond_2
    return-void
.end method

.method private synthetic cF(Landroid/view/View;)V
    .locals 1

    .line 257
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->isVip()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 260
    :cond_0
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/information/dailyAmwayList"

    .line 261
    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 262
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/c;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic cG(Landroid/view/View;)V
    .locals 2

    .line 244
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->isVip()Z

    move-result p1

    if-nez p1, :cond_0

    .line 245
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->aBv()V

    return-void

    .line 248
    :cond_0
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/information/dailyAmwayDetail"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string v0, "key_amwayid"

    iget-object v1, p0, Lcom/mimikko/user/function/main/c;->dru:Ldef/blk;

    .line 249
    invoke-virtual {v1}, Ldef/blk;->getDayRecommendId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const v0, 0x10008000

    .line 250
    invoke-virtual {p1, v0}, Ldef/att;->jm(I)Ldef/att;

    move-result-object p1

    sget v0, Lcom/mimikko/user/b$a;->activity_open_enter:I

    sget v1, Lcom/mimikko/user/b$a;->activity_open_exit:I

    .line 251
    invoke-virtual {p1, v0, v1}, Ldef/att;->bh(II)Ldef/att;

    move-result-object p1

    .line 252
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/c;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic cH(Landroid/view/View;)V
    .locals 2

    .line 234
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->isVip()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 237
    :cond_0
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/user/vip_detail"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const-string v0, "vipLevel"

    iget-object v1, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget v1, v1, Lcom/mimikko/user/beans/UserVipInfo;->level:I

    .line 238
    invoke-virtual {p1, v0, v1}, Ldef/att;->p(Ljava/lang/String;I)Ldef/att;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->mContext:Landroid/content/Context;

    .line 239
    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic d(Lcom/mimikko/user/function/main/c;)Landroid/content/Context;
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/mimikko/user/function/main/c;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private dismissDialog()V
    .locals 1

    .line 573
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 574
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    .line 576
    iput-object v0, p0, Lcom/mimikko/user/function/main/c;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method static synthetic e(Lcom/mimikko/user/function/main/c;)Landroid/content/Context;
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/mimikko/user/function/main/c;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private synthetic e(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    const/4 p3, 0x1

    .line 554
    invoke-direct {p0, p1, p3}, Lcom/mimikko/user/function/main/c;->q(Ljava/lang/String;Z)V

    .line 555
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method static synthetic f(Lcom/mimikko/user/function/main/c;)V
    .locals 0

    .line 62
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->aBw()V

    return-void
.end method

.method static synthetic g(Lcom/mimikko/user/function/main/c;)Landroid/content/Context;
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/mimikko/user/function/main/c;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic h(Lcom/mimikko/user/function/main/c;)Z
    .locals 0

    .line 62
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/c;->isDestroyed()Z

    move-result p0

    return p0
.end method

.method static synthetic i(Lcom/mimikko/user/function/main/c;)V
    .locals 0

    .line 62
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->act()V

    return-void
.end method

.method private isVip()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method static synthetic j(Lcom/mimikko/user/function/main/c;)Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/mimikko/user/function/main/c;->drq:Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;

    return-object p0
.end method

.method static synthetic k(Lcom/mimikko/user/function/main/c;)V
    .locals 0

    .line 62
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->aBu()V

    return-void
.end method

.method public static synthetic lambda$-hBXFjsT_823DAOfKFltlsHR5QM(Lcom/mimikko/user/function/main/c;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/main/c;->s(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$4ZNdBEaaDhb1Q5V2vrwc7Eu8j98(Lcom/mimikko/user/function/main/c;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/main/c;->e(Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$B66XYCgOwCvCo9DEMcTeSdvo2W0(Lcom/mimikko/user/function/main/c;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/c;->cF(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$BXOTkBPJ8tcPjNyzEeKY0JWe3cs(Lcom/mimikko/user/function/main/c;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/c;->aF(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$PLyI8RqOYaXu6mDjxn44YCt_gpk(Lcom/mimikko/user/function/main/c;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/c;->cE(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$_UbGkgkVjD41i-q1nA271qyhfQc(Lcom/mimikko/user/function/main/c;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/c;->cG(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$k4-dgzX1bLQOF7biHEpv_J1EiL4(Lcom/mimikko/user/function/main/c;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/c;->aG(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$uFHEDy7_w8LatYPGJi0preJCQdo(Lcom/mimikko/user/function/main/c;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/c;->cH(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$urGCz_CnjXy0PPBeE9eCNKR1OCs(Lcom/mimikko/user/function/main/c;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/c;->bJ(Landroid/view/View;)V

    return-void
.end method

.method private pb(I)V
    .locals 4

    .line 515
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->dismissDialog()V

    .line 516
    new-instance v0, Ldef/bfz$a;

    invoke-virtual {p0}, Lcom/mimikko/user/function/main/c;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/mimikko/user/b$h;->ic_vip_dialog_tip_img:I

    .line 517
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$q;->msg_vip_lotter_count_none:I

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    .line 518
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {p0, v1, v2}, Lcom/mimikko/user/function/main/c;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object p1

    sget v0, Lcom/mimikko/user/b$q;->know:I

    const/4 v1, 0x0

    .line 519
    invoke-virtual {p1, v0, v1}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 520
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/main/c;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private pc(I)V
    .locals 3

    .line 533
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->dismissDialog()V

    .line 534
    sget v0, Lcom/mimikko/user/b$q;->msg_vip_upgrade_succcess:I

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/user/function/main/c;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 535
    new-instance v0, Ldef/bfz$a;

    invoke-virtual {p0}, Lcom/mimikko/user/function/main/c;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/mimikko/user/b$h;->ic_prompt_success_100dp:I

    .line 536
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nR(I)Ldef/bfz$a;

    move-result-object v0

    .line 537
    invoke-virtual {v0, p1}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object p1

    sget v0, Lcom/mimikko/user/b$q;->know:I

    const/4 v1, 0x0

    .line 538
    invoke-virtual {p1, v0, v1}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 539
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/main/c;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private q(Ljava/lang/String;Z)V
    .locals 1

    .line 565
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Ldef/bgp;->W(Landroid/content/Context;Ljava/lang/String;)Z

    if-eqz p2, :cond_0

    .line 568
    iget-object p1, p0, Lcom/mimikko/user/function/main/c;->mContext:Landroid/content/Context;

    sget p2, Lcom/mimikko/user/b$q;->copy_success:I

    invoke-virtual {p0, p2}, Lcom/mimikko/user/function/main/c;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private synthetic s(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 509
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->aBq()V

    return-void
.end method


# virtual methods
.method public aBa()V
    .locals 1

    .line 484
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->dqQ:Lcom/mimikko/user/function/main/b$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/main/b$a;->aBg()Lcom/mimikko/user/beans/UserVipInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    .line 485
    iget-boolean v0, p0, Lcom/mimikko/user/function/main/c;->drw:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 486
    iput-boolean v0, p0, Lcom/mimikko/user/function/main/c;->drw:Z

    .line 487
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    iget v0, v0, Lcom/mimikko/user/beans/UserVipInfo;->level:I

    invoke-direct {p0, v0}, Lcom/mimikko/user/function/main/c;->pc(I)V

    .line 489
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->aBm()V

    return-void
.end method

.method public aBb()V
    .locals 0

    .line 494
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->dismissDialog()V

    return-void
.end method

.method public aBc()V
    .locals 1

    .line 499
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->dqQ:Lcom/mimikko/user/function/main/b$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/main/b$a;->aBg()Lcom/mimikko/user/beans/UserVipInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    .line 500
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->aBm()V

    return-void
.end method

.method public ahz()V
    .locals 2

    .line 389
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/UserVipInfo;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 390
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->act()V

    .line 393
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->dqQ:Lcom/mimikko/user/function/main/b$a;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/main/b$a;->fx(Z)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 112
    sget v0, Lcom/mimikko/user/b$l;->fragment_vip_page:I

    return v0
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 0

    .line 100
    invoke-super {p0, p1}, Ldef/bjq;->onAttach(Landroid/content/Context;)V

    .line 101
    check-cast p1, Lcom/mimikko/user/function/main/b$a;

    iput-object p1, p0, Lcom/mimikko/user/function/main/c;->dqQ:Lcom/mimikko/user/function/main/b$a;

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 106
    invoke-super {p0, p1}, Ldef/bjq;->onCreate(Landroid/os/Bundle;)V

    .line 107
    iget-object p1, p0, Lcom/mimikko/user/function/main/c;->dqQ:Lcom/mimikko/user/function/main/b$a;

    invoke-interface {p1}, Lcom/mimikko/user/function/main/b$a;->aBg()Lcom/mimikko/user/beans/UserVipInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/main/c;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    return-void
.end method

.method public onDestroyView()V
    .locals 0

    .line 581
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->dismissDialog()V

    .line 582
    invoke-super {p0}, Ldef/bjq;->onDestroyView()V

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 587
    invoke-super {p0}, Ldef/bjq;->onResume()V

    const-string v0, "VipPageFragment"

    const-string v1, "onResume: "

    .line 588
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 589
    invoke-static {}, Lcom/mimikko/common/b;->Xm()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "VipPageFragment"

    const-string v1, "onResume: requestVipInfo"

    .line 590
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 591
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/c;->atI()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 592
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->act()V

    .line 593
    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->dqQ:Lcom/mimikko/user/function/main/b$a;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/main/b$a;->fx(Z)V

    :cond_0
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 4
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 117
    invoke-super {p0, p1, p2}, Ldef/bjq;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 118
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/c;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    invoke-static {p2}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p2

    const-class v0, Ldef/blo;

    invoke-virtual {p2, v0}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldef/blo;

    iput-object p2, p0, Lcom/mimikko/user/function/main/c;->dmn:Ldef/blo;

    .line 119
    sget p2, Lcom/mimikko/user/b$i;->layout_vip_parent:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout;

    iput-object p2, p0, Lcom/mimikko/user/function/main/c;->dri:Landroid/widget/FrameLayout;

    .line 120
    sget p2, Lcom/mimikko/user/b$i;->layout_vip_content:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/mimikko/user/function/main/c;->drk:Landroid/widget/LinearLayout;

    .line 121
    iget-object p2, p0, Lcom/mimikko/user/function/main/c;->drk:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/mimikko/user/function/main/c;->drk:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getPaddingLeft()I

    move-result v0

    iget-object v1, p0, Lcom/mimikko/user/function/main/c;->mContext:Landroid/content/Context;

    invoke-static {v1}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v1

    iget-object v2, p0, Lcom/mimikko/user/function/main/c;->drk:Landroid/widget/LinearLayout;

    .line 122
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getPaddingRight()I

    move-result v2

    iget-object v3, p0, Lcom/mimikko/user/function/main/c;->drk:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getPaddingBottom()I

    move-result v3

    .line 121
    invoke-virtual {p2, v0, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 124
    sget p2, Lcom/mimikko/user/b$i;->header_bg:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/mimikko/user/function/main/c;->dqL:Landroid/view/View;

    .line 125
    new-instance p2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/ColorDrawable;-><init>()V

    iput-object p2, p0, Lcom/mimikko/user/function/main/c;->drt:Landroid/graphics/drawable/ColorDrawable;

    .line 126
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/c;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v0, Lcom/mimikko/user/b$h;->img_user_center_bg_chara:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 127
    new-instance v0, Landroid/graphics/drawable/LayerDrawable;

    const/4 v1, 0x2

    new-array v1, v1, [Landroid/graphics/drawable/Drawable;

    iget-object v2, p0, Lcom/mimikko/user/function/main/c;->drt:Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object p2, v1, v2

    invoke-direct {v0, v1}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 128
    iget-object p2, p0, Lcom/mimikko/user/function/main/c;->dqL:Landroid/view/View;

    invoke-virtual {p2, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 129
    iget-object p2, p0, Lcom/mimikko/user/function/main/c;->dqL:Landroid/view/View;

    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    const/16 v3, 0x8

    :cond_0
    invoke-virtual {p2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 131
    sget p2, Lcom/mimikko/user/b$i;->vip_card_view:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mimikko/user/widget/VipCardContainerView;

    iput-object p2, p0, Lcom/mimikko/user/function/main/c;->drh:Lcom/mimikko/user/widget/VipCardContainerView;

    .line 133
    sget p2, Lcom/mimikko/user/b$i;->tv_center_vip_top_title:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/mimikko/user/function/main/c;->drj:Landroid/widget/TextView;

    .line 134
    sget p2, Lcom/mimikko/user/b$i;->tv_vip_info_title:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/mimikko/user/function/main/c;->drl:Landroid/widget/TextView;

    .line 135
    sget p2, Lcom/mimikko/user/b$i;->tv_vip_info_sub_title:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    iput-object p2, p0, Lcom/mimikko/user/function/main/c;->drm:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    .line 136
    sget p2, Lcom/mimikko/user/b$i;->layout_extra_info_first:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mimikko/user/widget/UserExtraInfoView;

    iput-object p2, p0, Lcom/mimikko/user/function/main/c;->drn:Lcom/mimikko/user/widget/UserExtraInfoView;

    .line 137
    sget p2, Lcom/mimikko/user/b$i;->layout_extra_info_second:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mimikko/user/widget/UserExtraInfoView;

    iput-object p2, p0, Lcom/mimikko/user/function/main/c;->dro:Lcom/mimikko/user/widget/UserExtraInfoView;

    .line 138
    sget p2, Lcom/mimikko/user/b$i;->layout_extra_info_third:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mimikko/user/widget/UserExtraInfoView;

    iput-object p2, p0, Lcom/mimikko/user/function/main/c;->drp:Lcom/mimikko/user/widget/UserExtraInfoView;

    .line 140
    sget p2, Lcom/mimikko/user/b$i;->layout_vip_privilege:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;

    iput-object p2, p0, Lcom/mimikko/user/function/main/c;->drq:Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;

    .line 141
    sget p2, Lcom/mimikko/user/b$i;->layout_vip_lottery:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mimikko/user/function/main/view/VipLotteryLayout;

    iput-object p2, p0, Lcom/mimikko/user/function/main/c;->drr:Lcom/mimikko/user/function/main/view/VipLotteryLayout;

    .line 142
    sget p2, Lcom/mimikko/user/b$i;->layout_vip_amway_daily:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;

    iput-object p1, p0, Lcom/mimikko/user/function/main/c;->drs:Lcom/mimikko/user/function/main/view/AmwayDailyLayout;

    .line 143
    iget-object p1, p0, Lcom/mimikko/user/function/main/c;->drs:Lcom/mimikko/user/function/main/view/AmwayDailyLayout;

    invoke-virtual {p1, v1}, Lcom/mimikko/user/function/main/view/AmwayDailyLayout;->setVisibility(I)V

    .line 145
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->aBm()V

    .line 148
    iget-object p1, p0, Lcom/mimikko/user/function/main/c;->dru:Ldef/blk;

    if-eqz p1, :cond_1

    .line 149
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->aBr()V

    .line 151
    :cond_1
    invoke-direct {p0}, Lcom/mimikko/user/function/main/c;->ZR()V

    return-void
.end method
