.class public Ldef/bmc;
.super Ljava/lang/Object;
.source "VipProfileUtils.java"


# static fields
.field public static dvN:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/user/beans/VipViewProfile;",
            ">;"
        }
    .end annotation
.end field

.field public static dvO:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/user/beans/VipPrivilegeItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static T(Landroid/content/Context;I)Lcom/mimikko/user/beans/VipViewProfile;
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 58
    invoke-static {p0}, Ldef/bmc;->hp(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 59
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/user/beans/VipViewProfile;

    .line 60
    iget v2, v1, Lcom/mimikko/user/beans/VipViewProfile;->level:I

    if-ne v2, p1, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    .line 64
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/mimikko/user/beans/VipViewProfile;

    return-object p0
.end method

.method public static U(Landroid/content/Context;I)Lcom/mimikko/user/beans/VipPrivilegeItem;
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 139
    invoke-static {p0}, Ldef/bmc;->hq(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 140
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/user/beans/VipPrivilegeItem;

    .line 141
    iget v2, v1, Lcom/mimikko/user/beans/VipPrivilegeItem;->level:I

    if-ne v2, p1, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    .line 145
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/mimikko/user/beans/VipPrivilegeItem;

    return-object p0
.end method

.method private static aDd()Lcom/mimikko/user/beans/VipRuleBean;
    .locals 4

    .line 86
    new-instance v0, Lcom/mimikko/user/beans/VipRuleBean;

    invoke-direct {v0}, Lcom/mimikko/user/beans/VipRuleBean;-><init>()V

    const/4 v1, 0x0

    .line 87
    iput v1, v0, Lcom/mimikko/user/beans/VipRuleBean;->level:I

    const/16 v2, 0x64

    .line 88
    iput v2, v0, Lcom/mimikko/user/beans/VipRuleBean;->energys:I

    const/4 v2, 0x2

    .line 89
    iput v2, v0, Lcom/mimikko/user/beans/VipRuleBean;->hourEnergys:I

    const/16 v3, 0x32

    .line 90
    iput v3, v0, Lcom/mimikko/user/beans/VipRuleBean;->exp:I

    .line 91
    iput v1, v0, Lcom/mimikko/user/beans/VipRuleBean;->repairSigns:I

    .line 92
    iput v2, v0, Lcom/mimikko/user/beans/VipRuleBean;->coin:I

    return-object v0
.end method

.method public static bH(Ljava/util/List;)Ljava/util/List;
    .locals 8
    .param p0    # Ljava/util/List;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/user/beans/VipRuleBean;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/mimikko/user/beans/VipPrivilegeItem;",
            ">;"
        }
    .end annotation

    .line 97
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_4

    .line 98
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v1, 0x0

    .line 101
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/user/beans/VipRuleBean;

    .line 102
    iget v3, v2, Lcom/mimikko/user/beans/VipRuleBean;->level:I

    if-lez v3, :cond_1

    .line 103
    invoke-static {}, Ldef/bmc;->aDd()Lcom/mimikko/user/beans/VipRuleBean;

    move-result-object v2

    .line 105
    :cond_1
    new-instance v3, Lcom/mimikko/user/beans/VipPrivilegeItem;

    invoke-direct {v3}, Lcom/mimikko/user/beans/VipPrivilegeItem;-><init>()V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x1

    .line 106
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_3

    .line 107
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimikko/user/beans/VipRuleBean;

    .line 108
    new-instance v5, Lcom/mimikko/user/beans/VipPrivilegeItem;

    invoke-direct {v5}, Lcom/mimikko/user/beans/VipPrivilegeItem;-><init>()V

    .line 109
    iget v6, v4, Lcom/mimikko/user/beans/VipRuleBean;->level:I

    iput v6, v5, Lcom/mimikko/user/beans/VipPrivilegeItem;->level:I

    .line 110
    iget-object v6, v4, Lcom/mimikko/user/beans/VipRuleBean;->upRules:Ljava/util/List;

    if-eqz v6, :cond_2

    iget-object v6, v4, Lcom/mimikko/user/beans/VipRuleBean;->upRules:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    iget-object v6, v4, Lcom/mimikko/user/beans/VipRuleBean;->upRules:Ljava/util/List;

    .line 111
    invoke-interface {v6, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mimikko/user/beans/VipRuleBean$VipUpRule;

    iget v6, v6, Lcom/mimikko/user/beans/VipRuleBean$VipUpRule;->maxProcess:I

    goto :goto_1

    :cond_2
    const/4 v6, 0x0

    :goto_1
    iput v6, v5, Lcom/mimikko/user/beans/VipPrivilegeItem;->remarkDays:I

    .line 112
    iget v6, v4, Lcom/mimikko/user/beans/VipRuleBean;->energys:I

    iget v7, v2, Lcom/mimikko/user/beans/VipRuleBean;->energys:I

    sub-int/2addr v6, v7

    iput v6, v5, Lcom/mimikko/user/beans/VipPrivilegeItem;->maxEnergy:I

    .line 113
    iget v6, v4, Lcom/mimikko/user/beans/VipRuleBean;->hourEnergys:I

    iget v7, v2, Lcom/mimikko/user/beans/VipRuleBean;->hourEnergys:I

    sub-int/2addr v6, v7

    iput v6, v5, Lcom/mimikko/user/beans/VipPrivilegeItem;->hourEnergy:I

    .line 114
    iget v6, v4, Lcom/mimikko/user/beans/VipRuleBean;->exp:I

    iget v7, v2, Lcom/mimikko/user/beans/VipRuleBean;->exp:I

    sub-int/2addr v6, v7

    iput v6, v5, Lcom/mimikko/user/beans/VipPrivilegeItem;->extraExp:I

    .line 115
    iget v6, v4, Lcom/mimikko/user/beans/VipRuleBean;->repairSigns:I

    iget v7, v2, Lcom/mimikko/user/beans/VipRuleBean;->repairSigns:I

    sub-int/2addr v6, v7

    iput v6, v5, Lcom/mimikko/user/beans/VipPrivilegeItem;->resignCardCount:I

    .line 116
    iget v4, v4, Lcom/mimikko/user/beans/VipRuleBean;->coin:I

    iget v6, v2, Lcom/mimikko/user/beans/VipRuleBean;->coin:I

    sub-int/2addr v4, v6

    iput v4, v5, Lcom/mimikko/user/beans/VipPrivilegeItem;->extraCoins:I

    .line 117
    iget v4, v5, Lcom/mimikko/user/beans/VipPrivilegeItem;->extraCoins:I

    mul-int/lit8 v4, v4, 0x64

    iget v6, v2, Lcom/mimikko/user/beans/VipRuleBean;->coin:I

    div-int/2addr v4, v6

    iput v4, v5, Lcom/mimikko/user/beans/VipPrivilegeItem;->coinPercent:I

    .line 118
    iget v4, v5, Lcom/mimikko/user/beans/VipPrivilegeItem;->hourEnergy:I

    mul-int/lit8 v4, v4, 0x64

    iget v6, v2, Lcom/mimikko/user/beans/VipRuleBean;->hourEnergys:I

    div-int/2addr v4, v6

    iput v4, v5, Lcom/mimikko/user/beans/VipPrivilegeItem;->lovePercent:I

    .line 119
    iget v4, v5, Lcom/mimikko/user/beans/VipPrivilegeItem;->extraExp:I

    mul-int/lit8 v4, v4, 0x64

    iget v6, v2, Lcom/mimikko/user/beans/VipRuleBean;->exp:I

    div-int/2addr v4, v6

    iput v4, v5, Lcom/mimikko/user/beans/VipPrivilegeItem;->expPercent:I

    .line 120
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-object v0

    :cond_4
    :goto_2
    return-object v0
.end method

.method public static hp(Landroid/content/Context;)Ljava/util/List;
    .locals 15
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/user/beans/VipViewProfile;",
            ">;"
        }
    .end annotation

    .line 34
    sget-object v0, Ldef/bmc;->dvN:Ljava/util/List;

    if-nez v0, :cond_1

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 36
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v1, Lcom/mimikko/user/b$c;->vip_view_profiles:I

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object p0

    .line 37
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->length()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 39
    invoke-virtual {p0, v3, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v5

    add-int/lit8 v4, v3, 0x1

    .line 40
    invoke-virtual {p0, v4, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v6

    add-int/lit8 v4, v3, 0x2

    .line 41
    invoke-virtual {p0, v4, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v7

    add-int/lit8 v4, v3, 0x3

    .line 42
    invoke-virtual {p0, v4, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v8

    add-int/lit8 v4, v3, 0x4

    .line 43
    invoke-virtual {p0, v4, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v9

    add-int/lit8 v4, v3, 0x5

    .line 44
    invoke-virtual {p0, v4, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v10

    add-int/lit8 v4, v3, 0x6

    .line 45
    invoke-virtual {p0, v4, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v11

    add-int/lit8 v4, v3, 0x7

    .line 46
    invoke-virtual {p0, v4, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v12

    add-int/lit8 v4, v3, 0x8

    const/4 v13, 0x1

    .line 47
    invoke-virtual {p0, v4, v13}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v13

    .line 48
    new-instance v14, Lcom/mimikko/user/beans/VipViewProfile;

    move-object v4, v14

    invoke-direct/range {v4 .. v13}, Lcom/mimikko/user/beans/VipViewProfile;-><init>(IIIIIIIIZ)V

    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x9

    goto :goto_0

    .line 51
    :cond_0
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    .line 52
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    sput-object p0, Ldef/bmc;->dvN:Ljava/util/List;

    .line 54
    :cond_1
    sget-object p0, Ldef/bmc;->dvN:Ljava/util/List;

    return-object p0
.end method

.method public static hq(Landroid/content/Context;)Ljava/util/List;
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/user/beans/VipPrivilegeItem;",
            ">;"
        }
    .end annotation

    .line 73
    sget-object v0, Ldef/bmc;->dvO:Ljava/util/List;

    if-nez v0, :cond_2

    .line 74
    invoke-static {p0}, Ldef/bjv;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "key_vip_privileges"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 76
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-class v1, Lcom/mimikko/user/beans/VipPrivilegeItem;

    .line 77
    invoke-static {v0, v1}, Lcom/mimikko/common/utils/g;->k(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_1

    .line 78
    :cond_0
    sget v0, Lcom/mimikko/user/b$p;->default_vip_privilege:I

    const-class v1, Lcom/mimikko/user/beans/VipPrivilegeItem;

    invoke-static {p0, v0, v1}, Lcom/mimikko/common/utils/g;->b(Landroid/content/Context;ILjava/lang/Class;)Ljava/util/List;

    move-result-object v0

    .line 80
    :cond_1
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    sput-object p0, Ldef/bmc;->dvO:Ljava/util/List;

    .line 82
    :cond_2
    sget-object p0, Ldef/bmc;->dvO:Ljava/util/List;

    return-object p0
.end method

.method public static hr(Landroid/content/Context;)Lcom/mimikko/user/beans/VipPrivilegeItem;
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 149
    invoke-static {p0}, Ldef/bmc;->hq(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 150
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/mimikko/user/beans/VipPrivilegeItem;

    return-object p0
.end method

.method public static i(Landroid/content/Context;Ljava/util/List;)Z
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/mimikko/user/beans/VipRuleBean;",
            ">;)Z"
        }
    .end annotation

    .line 127
    invoke-static {p1}, Ldef/bmc;->bH(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 128
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Ldef/bmc;->hq(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 129
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Ldef/bmc;->dvO:Ljava/util/List;

    .line 130
    invoke-static {p0}, Ldef/bjv;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 131
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "key_vip_privileges"

    invoke-static {p1}, Lcom/mimikko/common/utils/g;->W(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 132
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
