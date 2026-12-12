.class public Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;
.super Landroid/widget/LinearLayout;
.source "VipPrivilegeLayout.java"


# instance fields
.field private cQr:I

.field private drT:Landroid/widget/LinearLayout;

.field private drU:Landroid/widget/TextView;

.field private drV:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

.field private drW:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

.field private drX:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

.field private drY:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

.field private drZ:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

.field private dsa:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 37
    invoke-direct {p0, p1, v0}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 41
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 45
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private cc(II)Ljava/lang/CharSequence;
    .locals 3
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 98
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v2, 0x0

    aput-object p2, v1, v2

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iget p2, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->cQr:I

    invoke-static {p1, p2}, Ldef/bho;->B(Ljava/lang/String;I)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public aBy()V
    .locals 2

    .line 89
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->dsa:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 90
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->dsa:Landroid/widget/TextView;

    sget v1, Lcom/mimikko/user/b$q;->vip_upgrade_text:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method public aBz()V
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->dsa:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method protected onFinishInflate()V
    .locals 3

    .line 51
    invoke-super {p0}, Landroid/widget/LinearLayout;->onFinishInflate()V

    .line 52
    sget v0, Lcom/mimikko/user/b$i;->layout_vip_privilege_parent:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->drT:Landroid/widget/LinearLayout;

    .line 53
    sget v0, Lcom/mimikko/user/b$i;->tv_vip_privilege_title:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->drU:Landroid/widget/TextView;

    .line 54
    sget v0, Lcom/mimikko/user/b$i;->tv_vip_privilege_sub_title:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    iput-object v0, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->drV:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    .line 55
    sget v0, Lcom/mimikko/user/b$i;->tv_vip_item_max_energy:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    iput-object v0, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->drW:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    .line 56
    sget v0, Lcom/mimikko/user/b$i;->tv_vip_item_extra_exp:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    iput-object v0, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->drX:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    .line 57
    sget v0, Lcom/mimikko/user/b$i;->tv_vip_item_hour_energy:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    iput-object v0, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->drY:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    .line 58
    sget v0, Lcom/mimikko/user/b$i;->tv_vip_item_resign_card:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    iput-object v0, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->drZ:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    .line 59
    sget v0, Lcom/mimikko/user/b$i;->tv_open_vip_privilege:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->dsa:Landroid/widget/TextView;

    .line 60
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->dsa:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 61
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->drV:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    invoke-virtual {p0}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/user/b$f;->textColorGrayDark:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setDrawableTint(I)V

    return-void
.end method

.method public pd(I)V
    .locals 4

    .line 65
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Ldef/bmc;->T(Landroid/content/Context;I)Lcom/mimikko/user/beans/VipViewProfile;

    move-result-object v0

    .line 66
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Ldef/bmc;->U(Landroid/content/Context;I)Lcom/mimikko/user/beans/VipPrivilegeItem;

    move-result-object v1

    if-nez p1, :cond_0

    .line 68
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Ldef/bmc;->hr(Landroid/content/Context;)Lcom/mimikko/user/beans/VipPrivilegeItem;

    move-result-object v1

    .line 70
    :cond_0
    iget v2, v0, Lcom/mimikko/user/beans/VipViewProfile;->iconTextTint:I

    iput v2, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->cQr:I

    .line 72
    iget-object v2, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->dsa:Landroid/widget/TextView;

    if-lez p1, :cond_1

    const/16 p1, 0x8

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 73
    iget-object p1, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->dsa:Landroid/widget/TextView;

    sget v2, Lcom/mimikko/user/b$q;->open_vip:I

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 75
    iget-object p1, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->drW:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    sget v2, Lcom/mimikko/user/b$q;->vip_item_msg_max_energy:I

    iget v3, v1, Lcom/mimikko/user/beans/VipPrivilegeItem;->maxEnergy:I

    invoke-direct {p0, v2, v3}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->cc(II)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 76
    iget-object p1, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->drX:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    sget v2, Lcom/mimikko/user/b$q;->vip_item_extra_exp:I

    iget v3, v1, Lcom/mimikko/user/beans/VipPrivilegeItem;->extraExp:I

    invoke-direct {p0, v2, v3}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->cc(II)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 77
    iget-object p1, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->drY:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    sget v2, Lcom/mimikko/user/b$q;->vip_item_hour_energy:I

    iget v3, v1, Lcom/mimikko/user/beans/VipPrivilegeItem;->hourEnergy:I

    invoke-direct {p0, v2, v3}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->cc(II)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 78
    iget-object p1, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->drZ:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    sget v2, Lcom/mimikko/user/b$q;->vip_item_resign_card:I

    iget v1, v1, Lcom/mimikko/user/beans/VipPrivilegeItem;->resignCardCount:I

    invoke-direct {p0, v2, v1}, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->cc(II)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 80
    iget p1, v0, Lcom/mimikko/user/beans/VipViewProfile;->iconColorTint:I

    .line 82
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->drW:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setDrawableTint(I)V

    .line 83
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->drX:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setDrawableTint(I)V

    .line 84
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->drY:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setDrawableTint(I)V

    .line 85
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->drZ:Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/VectorCompatTextView;->setDrawableTint(I)V

    return-void
.end method

.method public setOnClickOpenVipListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->dsa:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setOnClickVipPrivilegeListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/mimikko/user/function/main/view/VipPrivilegeLayout;->drT:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
