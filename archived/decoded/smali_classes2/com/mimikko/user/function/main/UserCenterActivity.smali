.class public Lcom/mimikko/user/function/main/UserCenterActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "UserCenterActivity.java"

# interfaces
.implements Landroid/support/design/widget/BottomNavigationView$OnNavigationItemSelectedListener;
.implements Lcom/mimikko/user/function/main/b$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/user/function/main/UserCenterActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    eV = 0x1
    path = "/user/center"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "UserCenterActivity"

.field public static final cuP:Ljava/lang/String; = "which_tab"

.field public static final dqT:Ljava/lang/String; = "vip"

.field public static final dqU:Ljava/lang/String; = "mine"

.field public static final dqV:Ljava/lang/String; = "task"

.field public static final dqW:I = 0x0

.field public static final dqX:I = 0x1

.field public static final dqY:I = 0x2


# instance fields
.field private bYc:Landroid/support/v4/view/ViewPager;

.field cuS:Landroid/support/design/widget/BottomNavigationView;

.field dmn:Ldef/blo;

.field dqP:Lcom/mimikko/user/beans/UserVipInfo;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field dqZ:Lcom/mimikko/user/function/main/c;

.field dra:Lcom/mimikko/user/function/main/a;

.field drb:Ldef/bfw;

.field drc:Lcom/mimikko/user/beans/UserInformation;

.field drd:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/user/function/main/b$b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 52
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->drd:Ljava/util/List;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/main/UserCenterActivity;I)Landroid/support/v4/app/Fragment;
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/UserCenterActivity;->pa(I)Landroid/support/v4/app/Fragment;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/user/function/main/UserCenterActivity;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/mimikko/user/function/main/UserCenterActivity;->aBe()V

    return-void
.end method

.method private aBe()V
    .locals 2

    .line 228
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->drd:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/user/function/main/b$b;

    .line 229
    invoke-interface {v1}, Lcom/mimikko/user/function/main/b$b;->aBa()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private aBf()V
    .locals 2

    .line 234
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->drd:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/user/function/main/b$b;

    .line 235
    invoke-interface {v1}, Lcom/mimikko/user/function/main/b$b;->aBb()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private aBh()V
    .locals 2

    .line 297
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->drd:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/user/function/main/b$b;

    .line 298
    invoke-interface {v1}, Lcom/mimikko/user/function/main/b$b;->aBc()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private aBj()Z
    .locals 2

    .line 338
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->drd:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/user/function/main/b$b;

    .line 339
    invoke-interface {v1}, Lcom/mimikko/user/function/main/b$b;->atI()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static synthetic agD()V
    .locals 2

    const-string v0, "UserCenterActivity"

    const-string v1, "UserCenterActivity init "

    .line 93
    invoke-static {v0, v1}, Ldef/bhr;->af(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/user/function/main/UserCenterActivity;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/mimikko/user/function/main/UserCenterActivity;->aBf()V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/user/function/main/UserCenterActivity;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/mimikko/user/function/main/UserCenterActivity;->aBh()V

    return-void
.end method

.method public static synthetic lambda$iqPRlyCIXlOnKfdYWCKE0VYCYPY()V
    .locals 0

    invoke-static {}, Lcom/mimikko/user/function/main/UserCenterActivity;->agD()V

    return-void
.end method

.method private pa(I)Landroid/support/v4/app/Fragment;
    .locals 3

    const-string v0, "UserCenterActivity"

    .line 183
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getFragment position="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    goto :goto_0

    .line 195
    :pswitch_0
    invoke-static {}, Lcom/mimikko/user/function/task/b;->aCe()Lcom/mimikko/user/function/task/b;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->drb:Ldef/bfw;

    goto :goto_0

    .line 191
    :pswitch_1
    invoke-static {}, Lcom/mimikko/user/function/main/a;->aAU()Lcom/mimikko/user/function/main/a;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->dra:Lcom/mimikko/user/function/main/a;

    .line 192
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->drd:Ljava/util/List;

    iget-object v1, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->dra:Lcom/mimikko/user/function/main/a;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 187
    :pswitch_2
    invoke-static {}, Lcom/mimikko/user/function/main/c;->aBl()Lcom/mimikko/user/function/main/c;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->dqZ:Lcom/mimikko/user/function/main/c;

    .line 188
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->drd:Ljava/util/List;

    iget-object v1, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->dqZ:Lcom/mimikko/user/function/main/c;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private s(Landroid/content/Intent;)V
    .locals 4

    .line 136
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/UserCenterActivity;->t(Landroid/content/Intent;)I

    move-result p1

    .line 137
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->bYc:Landroid/support/v4/view/ViewPager;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    .line 139
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->cuS:Landroid/support/design/widget/BottomNavigationView;

    invoke-virtual {v0}, Landroid/support/design/widget/BottomNavigationView;->getMenu()Landroid/view/Menu;

    move-result-object v0

    .line 140
    :goto_0
    invoke-interface {v0}, Landroid/view/Menu;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 141
    invoke-interface {v0, v1}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v2

    if-ne v1, p1, :cond_0

    .line 143
    iget-object v3, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->cuS:Landroid/support/design/widget/BottomNavigationView;

    invoke-interface {v2}, Landroid/view/MenuItem;->getItemId()I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/support/design/widget/BottomNavigationView;->setSelectedItemId(I)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private t(Landroid/content/Intent;)I
    .locals 2

    const-string v0, "which_tab"

    .line 150
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "vip"

    .line 152
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const-string v0, "mine"

    .line 154
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "task"

    .line 156
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 v1, 0x2

    :cond_2
    :goto_0
    return v1
.end method


# virtual methods
.method public aBg()Lcom/mimikko/user/beans/UserVipInfo;
    .locals 3

    # PATCH: 本地伪造高等级会员信息（服务器已死，vipInfo 拉不到）
    new-instance v0, Lcom/mimikko/user/beans/UserVipInfo;

    invoke-direct {v0}, Lcom/mimikko/user/beans/UserVipInfo;-><init>()V

    const/16 v1, 0x8

    iput v1, v0, Lcom/mimikko/user/beans/UserVipInfo;->level:I

    const-wide v1, 0x3bb2cc3d418L

    iput-wide v1, v0, Lcom/mimikko/user/beans/UserVipInfo;->expireTime:J

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/mimikko/user/beans/UserVipInfo;->isCanUpLevel:Z

    const/16 v1, 0x23da

    iput v1, v0, Lcom/mimikko/user/beans/UserVipInfo;->activeDays:I

    return-object v0
.end method

.method public aBi()Lcom/mimikko/user/beans/UserInformation;
    .locals 1

    .line 329
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->drc:Lcom/mimikko/user/beans/UserInformation;

    if-nez v0, :cond_0

    .line 330
    invoke-static {}, Ldef/bma;->aCU()Ldef/bma;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bma;->aCX()Lcom/mimikko/user/beans/UserInformation;

    move-result-object v0

    return-object v0

    .line 332
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->drc:Lcom/mimikko/user/beans/UserInformation;

    return-object v0
.end method

.method public aBk()V
    .locals 4

    .line 349
    invoke-direct {p0}, Lcom/mimikko/user/function/main/UserCenterActivity;->aBj()Z

    move-result v0

    const-string v1, "UserCenterActivity"

    .line 350
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "notifyUserInfoChanged: mHasInitiated="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 352
    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/main/UserCenterActivity;->fy(Z)V

    :cond_0
    return-void
.end method

.method protected abX()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public aca()V
    .locals 2

    .line 164
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/blo;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/blo;

    iput-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->dmn:Ldef/blo;

    return-void
.end method

.method public fx(Z)V
    .locals 1

    .line 241
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->dqP:Lcom/mimikko/user/beans/UserVipInfo;

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    .line 242
    invoke-direct {p0}, Lcom/mimikko/user/function/main/UserCenterActivity;->aBe()V

    .line 243
    invoke-direct {p0}, Lcom/mimikko/user/function/main/UserCenterActivity;->aBf()V

    return-void

    :cond_0
    const-string p1, "requestVipInfo"

    .line 246
    invoke-static {p1}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 247
    iget-object p1, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->dmn:Ldef/blo;

    invoke-interface {p1}, Ldef/blo;->aCJ()Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/user/function/main/UserCenterActivity$1;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/main/UserCenterActivity$1;-><init>(Lcom/mimikko/user/function/main/UserCenterActivity;)V

    invoke-static {p1, v0}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method public fy(Z)V
    .locals 2

    .line 304
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->drc:Lcom/mimikko/user/beans/UserInformation;

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    .line 305
    invoke-direct {p0}, Lcom/mimikko/user/function/main/UserCenterActivity;->aBh()V

    return-void

    :cond_0
    const-string p1, "getUserOwnInformation"

    .line 309
    invoke-static {p1}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 310
    iget-object p1, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->dmn:Ldef/blo;

    invoke-interface {p1}, Ldef/blo;->aCD()Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/user/function/main/UserCenterActivity$2;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/main/UserCenterActivity$2;-><init>(Lcom/mimikko/user/function/main/UserCenterActivity;)V

    .line 324
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/UserCenterActivity;->agL()Ldef/bnu;

    move-result-object v1

    .line 310
    invoke-static {p1, v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 86
    sget v0, Lcom/mimikko/user/b$l;->activity_user_center:I

    return v0
.end method

.method protected o(Landroid/os/Bundle;)V
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "RestrictedApi"
        }
    .end annotation

    .line 99
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(Landroid/os/Bundle;)V

    .line 101
    sget p1, Lcom/mimikko/user/b$i;->navigation:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/main/UserCenterActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/design/widget/BottomNavigationView;

    iput-object p1, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->cuS:Landroid/support/design/widget/BottomNavigationView;

    .line 102
    iget-object p1, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->cuS:Landroid/support/design/widget/BottomNavigationView;

    invoke-virtual {p1, p0}, Landroid/support/design/widget/BottomNavigationView;->setOnNavigationItemSelectedListener(Landroid/support/design/widget/BottomNavigationView$OnNavigationItemSelectedListener;)V

    .line 104
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    .line 106
    invoke-virtual {p1}, Ldef/bja;->avd()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x106000b

    goto :goto_0

    :cond_0
    sget v0, Lcom/mimikko/user/b$f;->textColorGrayDark:I

    :goto_0
    invoke-static {p0, v0}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    .line 108
    sget v1, Lcom/mimikko/user/b$f;->color_user_center_vip_item:I

    invoke-static {p0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    .line 110
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    const v3, 0x10100a0

    .line 109
    invoke-static {v3, v0, v2}, Ldef/bgr;->s(III)Landroid/content/res/ColorStateList;

    move-result-object v2

    .line 111
    invoke-static {v3, v0, v1}, Ldef/bgr;->s(III)Landroid/content/res/ColorStateList;

    move-result-object v0

    .line 113
    iget-object v1, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->cuS:Landroid/support/design/widget/BottomNavigationView;

    invoke-virtual {v1, v2}, Landroid/support/design/widget/BottomNavigationView;->setItemIconTintList(Landroid/content/res/ColorStateList;)V

    .line 114
    iget-object v1, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->cuS:Landroid/support/design/widget/BottomNavigationView;

    invoke-virtual {v1, v2}, Landroid/support/design/widget/BottomNavigationView;->setItemTextColor(Landroid/content/res/ColorStateList;)V

    .line 116
    iget-object v1, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->cuS:Landroid/support/design/widget/BottomNavigationView;

    sget v2, Lcom/mimikko/user/b$i;->navigation_user_center_vip:I

    invoke-virtual {v1, v2}, Landroid/support/design/widget/BottomNavigationView;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/design/internal/BottomNavigationItemView;

    if-eqz v1, :cond_1

    .line 118
    invoke-virtual {v1, v0}, Landroid/support/design/internal/BottomNavigationItemView;->setIconTintList(Landroid/content/res/ColorStateList;)V

    .line 119
    invoke-virtual {v1, v0}, Landroid/support/design/internal/BottomNavigationItemView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 121
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->cuS:Landroid/support/design/widget/BottomNavigationView;

    invoke-virtual {p1}, Ldef/bja;->avd()Z

    move-result p1

    if-nez p1, :cond_2

    sget p1, Lcom/mimikko/user/b$f;->contentBackgroundWhite:I

    goto :goto_1

    :cond_2
    sget p1, Lcom/mimikko/user/b$f;->contentBackgroundCustom:I

    :goto_1
    invoke-static {p0, p1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/support/design/widget/BottomNavigationView;->setBackgroundColor(I)V

    .line 123
    sget p1, Lcom/mimikko/user/b$i;->view_pager:I

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/main/UserCenterActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v4/view/ViewPager;

    iput-object p1, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->bYc:Landroid/support/v4/view/ViewPager;

    .line 124
    iget-object p1, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->bYc:Landroid/support/v4/view/ViewPager;

    new-instance v0, Lcom/mimikko/user/function/main/UserCenterActivity$a;

    invoke-virtual {p0}, Lcom/mimikko/user/function/main/UserCenterActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/user/function/main/UserCenterActivity$a;-><init>(Lcom/mimikko/user/function/main/UserCenterActivity;Landroid/support/v4/app/FragmentManager;)V

    invoke-virtual {p1, v0}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 126
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/UserCenterActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/UserCenterActivity;->s(Landroid/content/Intent;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 206
    invoke-super {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 207
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->dqZ:Lcom/mimikko/user/function/main/c;

    if-eqz v0, :cond_0

    .line 208
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->dqZ:Lcom/mimikko/user/function/main/c;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mimikko/user/function/main/c;->onActivityResult(IILandroid/content/Intent;)V

    .line 210
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->dra:Lcom/mimikko/user/function/main/a;

    if-eqz v0, :cond_1

    .line 211
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->dra:Lcom/mimikko/user/function/main/a;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mimikko/user/function/main/a;->onActivityResult(IILandroid/content/Intent;)V

    .line 213
    :cond_1
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->drb:Ldef/bfw;

    if-eqz v0, :cond_2

    .line 214
    iget-object v0, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->drb:Ldef/bfw;

    invoke-virtual {v0, p1, p2, p3}, Ldef/bfw;->onActivityResult(IILandroid/content/Intent;)V

    :cond_2
    const/16 v0, 0x12c

    if-ne p1, v0, :cond_3

    const/4 p1, -0x1

    if-ne p2, p1, :cond_3

    if-eqz p3, :cond_3

    .line 217
    invoke-direct {p0, p3}, Lcom/mimikko/user/function/main/UserCenterActivity;->s(Landroid/content/Intent;)V

    :cond_3
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const-string v0, "UserCenterActivity"

    .line 91
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 92
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onCreate(Landroid/os/Bundle;)V

    .line 93
    invoke-virtual {p0}, Lcom/mimikko/user/function/main/UserCenterActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    sget-object v0, Lcom/mimikko/user/function/main/-$$Lambda$UserCenterActivity$iqPRlyCIXlOnKfdYWCKE0VYCYPY;->INSTANCE:Lcom/mimikko/user/function/main/-$$Lambda$UserCenterActivity$iqPRlyCIXlOnKfdYWCKE0VYCYPY;

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onNavigationItemSelected(Landroid/view/MenuItem;)Z
    .locals 3
    .param p1    # Landroid/view/MenuItem;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 169
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    .line 170
    sget v0, Lcom/mimikko/user/b$i;->navigation_user_center_vip:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p1, v0, :cond_0

    .line 171
    iget-object p1, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v2, v2}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    goto :goto_0

    .line 172
    :cond_0
    sget v0, Lcom/mimikko/user/b$i;->navigation_user_center_mine:I

    if-ne p1, v0, :cond_1

    .line 173
    iget-object p1, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v1, v2}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    goto :goto_0

    .line 174
    :cond_1
    sget v0, Lcom/mimikko/user/b$i;->navigation_user_center_task:I

    if-ne p1, v0, :cond_2

    .line 175
    iget-object p1, p0, Lcom/mimikko/user/function/main/UserCenterActivity;->bYc:Landroid/support/v4/view/ViewPager;

    const/4 v0, 0x2

    invoke-virtual {p1, v0, v2}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    :goto_0
    return v1

    :cond_2
    return v2
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .line 131
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onNewIntent(Landroid/content/Intent;)V

    .line 132
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/main/UserCenterActivity;->s(Landroid/content/Intent;)V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 224
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onResume()V

    return-void
.end method
