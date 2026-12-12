.class public Lcom/mimikko/user/function/register/RegisterActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;
.source "RegisterActivity.java"

# interfaces
.implements Landroid/support/v4/view/ViewPager$OnPageChangeListener;
.implements Lcom/mimikko/user/function/register/a$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity<",
        "Lcom/mimikko/user/function/register/b;",
        ">;",
        "Landroid/support/v4/view/ViewPager$OnPageChangeListener;",
        "Lcom/mimikko/user/function/register/a$a;"
    }
.end annotation

.annotation build Ldef/ff;
    path = "/user/register"
.end annotation


# static fields
.field public static final dsb:I = 0x0

.field public static final dsc:I = 0x1


# instance fields
.field private bYI:Landroid/widget/ImageView;

.field private dsd:I

.field private dse:Landroid/widget/TextView;

.field private dsf:Landroid/widget/TextView;

.field private dsg:Landroid/widget/TextView;

.field private dsh:Landroid/view/View;

.field private dsi:Landroid/view/View;

.field private dsj:Landroid/support/v4/view/ViewPager;

.field private dsk:Lcom/dd/processbutton/iml/ActionProcessButton;

.field private dsl:Ldef/bln;

.field private dsm:Ldef/blm;

.field private mFragments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/support/v4/app/Fragment;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 33
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/MvpActivity;-><init>()V

    const/4 v0, 0x0

    .line 37
    iput v0, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsd:I

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/user/function/register/RegisterActivity;->mFragments:Ljava/util/List;

    return-void
.end method

.method private a(Landroid/widget/TextView;Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 2

    .line 160
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 161
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 162
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->getSkinThemeColor()I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 163
    invoke-virtual {p0}, Lcom/mimikko/user/function/register/RegisterActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/mimikko/user/b$f;->btnColorTint_custom:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 164
    invoke-virtual {p0}, Lcom/mimikko/user/function/register/RegisterActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/mimikko/user/b$f;->btnColorTint_custom:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {p4, p1}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_0

    .line 166
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/user/function/register/RegisterActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/user/b$f;->colorPrimary:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 167
    invoke-virtual {p0}, Lcom/mimikko/user/function/register/RegisterActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/mimikko/user/b$f;->colorPrimary:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 168
    invoke-virtual {p0}, Lcom/mimikko/user/function/register/RegisterActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/mimikko/user/b$f;->btnColorTint:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 169
    invoke-virtual {p0}, Lcom/mimikko/user/function/register/RegisterActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/mimikko/user/b$f;->btnColorTint:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {p4, p1}, Landroid/view/View;->setBackgroundColor(I)V

    :goto_0
    return-void
.end method

.method private acZ()V
    .locals 3

    .line 96
    new-instance v0, Ldef/bln;

    invoke-direct {v0}, Ldef/bln;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsl:Ldef/bln;

    .line 97
    new-instance v0, Ldef/blm;

    invoke-direct {v0}, Ldef/blm;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsm:Ldef/blm;

    .line 98
    iget-object v0, p0, Lcom/mimikko/user/function/register/RegisterActivity;->mFragments:Ljava/util/List;

    iget-object v1, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsl:Ldef/bln;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 99
    iget-object v0, p0, Lcom/mimikko/user/function/register/RegisterActivity;->mFragments:Ljava/util/List;

    iget-object v1, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsm:Ldef/blm;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    new-instance v0, Lcom/mimikko/user/adapter/a;

    invoke-virtual {p0}, Lcom/mimikko/user/function/register/RegisterActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/user/function/register/RegisterActivity;->mFragments:Ljava/util/List;

    invoke-direct {v0, v1, v2}, Lcom/mimikko/user/adapter/a;-><init>(Landroid/support/v4/app/FragmentManager;Ljava/util/List;)V

    .line 101
    iget-object v1, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsj:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1, v0}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 102
    iget-object v0, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsj:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0, p0}, Landroid/support/v4/view/ViewPager;->addOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    return-void
.end method

.method private synthetic ay(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 109
    iget-object p1, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsj:Landroid/support/v4/view/ViewPager;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    return-void
.end method

.method private synthetic bh(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 113
    invoke-virtual {p0}, Lcom/mimikko/user/function/register/RegisterActivity;->finish()V

    return-void
.end method

.method private synthetic bi(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 111
    iget-object p1, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsj:Landroid/support/v4/view/ViewPager;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    return-void
.end method

.method public static synthetic lambda$6k4367dEDgVVdzgeYVvCwUZeAqo(Lcom/mimikko/user/function/register/RegisterActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/register/RegisterActivity;->bi(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$Uo9SsuJTdhHuqaZ_yTd8Gd0cCks(Lcom/mimikko/user/function/register/RegisterActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/register/RegisterActivity;->bh(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$jmHkJu90YWSWyBB9x4YPgQDCwgc(Lcom/mimikko/user/function/register/RegisterActivity;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/register/RegisterActivity;->ay(Ljava/lang/Object;)V

    return-void
.end method

.method private pe(I)V
    .locals 3

    if-nez p1, :cond_0

    .line 153
    iget-object p1, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dse:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsh:Landroid/view/View;

    iget-object v1, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsf:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsi:Landroid/view/View;

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/mimikko/user/function/register/RegisterActivity;->a(Landroid/widget/TextView;Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;)V

    goto :goto_0

    .line 155
    :cond_0
    iget-object p1, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsf:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsi:Landroid/view/View;

    iget-object v1, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dse:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsh:Landroid/view/View;

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/mimikko/user/function/register/RegisterActivity;->a(Landroid/widget/TextView;Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;)V

    :goto_0
    return-void
.end method


# virtual methods
.method protected aBA()Lcom/mimikko/user/function/register/b;
    .locals 1

    .line 49
    new-instance v0, Lcom/mimikko/user/function/register/b;

    invoke-direct {v0}, Lcom/mimikko/user/function/register/b;-><init>()V

    return-object v0
.end method

.method protected abX()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public abY()V
    .locals 1

    .line 74
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 73
    invoke-static {p0, v0}, Ldef/bhm;->h(Landroid/app/Activity;Z)Z

    .line 76
    sget v0, Lcom/mimikko/user/b$i;->tab_register_phone:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/register/RegisterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dse:Landroid/widget/TextView;

    .line 77
    sget v0, Lcom/mimikko/user/b$i;->tab_register_email:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/register/RegisterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsf:Landroid/widget/TextView;

    .line 78
    sget v0, Lcom/mimikko/user/b$i;->tab_line_phone:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/register/RegisterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsh:Landroid/view/View;

    .line 79
    sget v0, Lcom/mimikko/user/b$i;->tab_line_email:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/register/RegisterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsi:Landroid/view/View;

    .line 80
    sget v0, Lcom/mimikko/user/b$i;->vp_register:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/register/RegisterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/view/ViewPager;

    iput-object v0, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsj:Landroid/support/v4/view/ViewPager;

    .line 81
    sget v0, Lcom/mimikko/user/b$i;->signin_button:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/register/RegisterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/dd/processbutton/iml/ActionProcessButton;

    iput-object v0, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsk:Lcom/dd/processbutton/iml/ActionProcessButton;

    .line 82
    sget v0, Lcom/mimikko/user/b$i;->logo:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/register/RegisterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/user/function/register/RegisterActivity;->bYI:Landroid/widget/ImageView;

    .line 83
    sget v0, Lcom/mimikko/user/b$i;->tv_not_login:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/register/RegisterActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsg:Landroid/widget/TextView;

    return-void
.end method

.method public aca()V
    .locals 1

    .line 89
    invoke-direct {p0}, Lcom/mimikko/user/function/register/RegisterActivity;->acZ()V

    .line 91
    iget v0, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsd:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/register/RegisterActivity;->onPageSelected(I)V

    return-void
.end method

.method public acf()V
    .locals 2

    .line 107
    sget v0, Lcom/mimikko/user/b$i;->signin_button:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/register/RegisterActivity;->oj(I)Z

    .line 109
    sget v0, Lcom/mimikko/user/b$i;->phone_tab:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/register/RegisterActivity;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/register/-$$Lambda$RegisterActivity$jmHkJu90YWSWyBB9x4YPgQDCwgc;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/register/-$$Lambda$RegisterActivity$jmHkJu90YWSWyBB9x4YPgQDCwgc;-><init>(Lcom/mimikko/user/function/register/RegisterActivity;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 111
    sget v0, Lcom/mimikko/user/b$i;->email_tab:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/register/RegisterActivity;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/register/-$$Lambda$RegisterActivity$6k4367dEDgVVdzgeYVvCwUZeAqo;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/register/-$$Lambda$RegisterActivity$6k4367dEDgVVdzgeYVvCwUZeAqo;-><init>(Lcom/mimikko/user/function/register/RegisterActivity;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    .line 113
    sget v0, Lcom/mimikko/user/b$i;->tv_not_login:I

    invoke-virtual {p0, v0}, Lcom/mimikko/user/function/register/RegisterActivity;->kg(I)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/register/-$$Lambda$RegisterActivity$Uo9SsuJTdhHuqaZ_yTd8Gd0cCks;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/register/-$$Lambda$RegisterActivity$Uo9SsuJTdhHuqaZ_yTd8Gd0cCks;-><init>(Lcom/mimikko/user/function/register/RegisterActivity;)V

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method protected synthetic acj()Ldef/bih;
    .locals 1

    .line 32
    invoke-virtual {p0}, Lcom/mimikko/user/function/register/RegisterActivity;->aBA()Lcom/mimikko/user/function/register/b;

    move-result-object v0

    return-object v0
.end method

.method protected getLayoutId()I
    .locals 1

    .line 54
    sget v0, Lcom/mimikko/user/b$l;->activity_register:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 65
    iget-object p2, p0, Lcom/mimikko/user/function/register/RegisterActivity;->bYI:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 66
    iget-object p2, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsg:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/mimikko/user/function/register/RegisterActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p4, Lcom/mimikko/user/b$f;->textColorWhite_custom:I

    invoke-virtual {p3, p4}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 67
    iget-object p2, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsk:Lcom/dd/processbutton/iml/ActionProcessButton;

    invoke-virtual {p2}, Lcom/dd/processbutton/iml/ActionProcessButton;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, p1, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 119
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    .line 120
    sget v0, Lcom/mimikko/user/b$i;->signin_button:I

    if-ne p1, v0, :cond_1

    .line 121
    iget p1, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsd:I

    if-nez p1, :cond_0

    .line 122
    new-instance p1, Landroid/content/Intent;

    const-string v0, "registerByPhone"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 123
    invoke-static {p0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    goto :goto_0

    .line 125
    :cond_0
    new-instance p1, Landroid/content/Intent;

    const-string v0, "registerByEmail"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 126
    invoke-static {p0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public onPageScrollStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    return-void
.end method

.method public onPageSelected(I)V
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 139
    iput p1, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsd:I

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 141
    iput p1, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsd:I

    .line 143
    :goto_0
    iget p1, p0, Lcom/mimikko/user/function/register/RegisterActivity;->dsd:I

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/register/RegisterActivity;->pe(I)V

    return-void
.end method
