.class public Lcom/mimikko/user/function/task/b;
.super Ldef/bjq;
.source "TaskCenterFragment.java"

# interfaces
.implements Lcom/mimikko/user/function/task/a$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/user/function/task/b$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "TaskCenterFragment"


# instance fields
.field bYc:Landroid/support/v4/view/ViewPager;

.field private cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

.field private dmn:Ldef/blo;

.field private dqQ:Lcom/mimikko/user/function/main/b$a;

.field dtA:Landroid/widget/LinearLayout;

.field dtB:Lcom/mimikko/user/function/task/c;

.field dtC:Lcom/mimikko/user/function/task/c;

.field dtD:Lcom/mimikko/user/function/task/b$a;

.field dtE:Lcom/mimikko/user/function/task/UserInfoModel;

.field dtx:Lcom/mimikko/user/widget/TaskInfoView;

.field dty:Lcom/mimikko/user/widget/TaskInfoView;

.field dtz:Lcom/mimikko/user/widget/TaskInfoView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ldef/bjq;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/task/b;I)Landroid/support/v4/app/Fragment;
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/task/b;->pa(I)Landroid/support/v4/app/Fragment;

    move-result-object p0

    return-object p0
.end method

.method private a(Lcom/mimikko/user/function/task/UserInfoModel;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 156
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->dtx:Lcom/mimikko/user/widget/TaskInfoView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p1, Lcom/mimikko/user/function/task/UserInfoModel;->dua:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/TaskInfoView;->setTopText(Ljava/lang/String;)V

    .line 157
    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->dtx:Lcom/mimikko/user/widget/TaskInfoView;

    const-string v1, "\u786c\u5e01"

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/TaskInfoView;->setCenterText(Ljava/lang/String;)V

    .line 158
    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->dtx:Lcom/mimikko/user/widget/TaskInfoView;

    const-string v1, "\u7528\u4e8e\u5151\u6362\u7279\u6b8a\u5956\u52b1"

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/TaskInfoView;->setBottomText(Ljava/lang/String;)V

    .line 160
    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->dty:Lcom/mimikko/user/widget/TaskInfoView;

    const-string v1, "Lv.%d"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    iget v4, p1, Lcom/mimikko/user/function/task/UserInfoModel;->userLevel:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/TaskInfoView;->setTopText(Ljava/lang/String;)V

    .line 161
    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->dty:Lcom/mimikko/user/widget/TaskInfoView;

    const-string v1, "\u7b49\u7ea7"

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/TaskInfoView;->setCenterText(Ljava/lang/String;)V

    .line 163
    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->dty:Lcom/mimikko/user/widget/TaskInfoView;

    const-string v1, "\u611f\u8c22\u9601\u4e0b\u7684\u652f\u6301(*\u00b4\u2200\uff40)"

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/TaskInfoView;->setBottomText(Ljava/lang/String;)V

    .line 165
    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->dtz:Lcom/mimikko/user/widget/TaskInfoView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p1, Lcom/mimikko/user/function/task/UserInfoModel;->exp:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/TaskInfoView;->setTopText(Ljava/lang/String;)V

    .line 166
    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->dtz:Lcom/mimikko/user/widget/TaskInfoView;

    const-string v1, "\u7ecf\u9a8c"

    invoke-virtual {v0, v1}, Lcom/mimikko/user/widget/TaskInfoView;->setCenterText(Ljava/lang/String;)V

    .line 167
    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->dtz:Lcom/mimikko/user/widget/TaskInfoView;

    const-string v1, "\u8fd8\u5dee%d\u5206\u5347\u7ea7"

    new-array v2, v2, [Ljava/lang/Object;

    iget v3, p1, Lcom/mimikko/user/function/task/UserInfoModel;->maxExp:I

    iget p1, p1, Lcom/mimikko/user/function/task/UserInfoModel;->exp:I

    sub-int/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v5

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mimikko/user/widget/TaskInfoView;->setBottomText(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/task/b;Lcom/mimikko/user/function/task/UserInfoModel;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/task/b;->a(Lcom/mimikko/user/function/task/UserInfoModel;)V

    return-void
.end method

.method public static aCe()Lcom/mimikko/user/function/task/b;
    .locals 1

    .line 43
    new-instance v0, Lcom/mimikko/user/function/task/b;

    invoke-direct {v0}, Lcom/mimikko/user/function/task/b;-><init>()V

    return-object v0
.end method

.method private aCf()V
    .locals 3

    .line 135
    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->dmn:Ldef/blo;

    invoke-interface {v0}, Ldef/blo;->aCG()Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/task/b$1;

    iget-object v2, p0, Lcom/mimikko/user/function/task/b;->mContext:Landroid/content/Context;

    invoke-direct {v1, p0, v2}, Lcom/mimikko/user/function/task/b$1;-><init>(Lcom/mimikko/user/function/task/b;Landroid/content/Context;)V

    sget-object v2, Lcom/trello/rxlifecycle2/android/FragmentEvent;->DESTROY:Lcom/trello/rxlifecycle2/android/FragmentEvent;

    .line 148
    invoke-virtual {p0, v2}, Lcom/mimikko/user/function/task/b;->a(Lcom/trello/rxlifecycle2/android/FragmentEvent;)Ldef/bnu;

    move-result-object v2

    .line 135
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private abZ()V
    .locals 5

    .line 211
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 215
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/user/function/task/b;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    .line 216
    iget-object v1, p0, Lcom/mimikko/user/function/task/b;->dtA:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/mimikko/user/function/task/b;->dtA:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getPaddingLeft()I

    move-result v2

    iget-object v3, p0, Lcom/mimikko/user/function/task/b;->dtA:Landroid/widget/LinearLayout;

    .line 217
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getPaddingTop()I

    move-result v3

    iget-object v4, p0, Lcom/mimikko/user/function/task/b;->dtA:Landroid/widget/LinearLayout;

    .line 218
    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getPaddingRight()I

    move-result v4

    .line 216
    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 220
    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->dtA:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 222
    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 223
    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 224
    iget-object v1, p0, Lcom/mimikko/user/function/task/b;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1, v0}, Landroid/support/v4/view/ViewPager;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private synthetic bx(Landroid/view/View;)V
    .locals 1

    .line 102
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/user/my_award"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->mContext:Landroid/content/Context;

    invoke-virtual {p1, v0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic lambda$0ZFqCdnJDkyncvCx0MxxQypwzNE(Lcom/mimikko/user/function/task/b;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/task/b;->bx(Landroid/view/View;)V

    return-void
.end method

.method private pa(I)Landroid/support/v4/app/Fragment;
    .locals 0

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    goto :goto_0

    .line 117
    :pswitch_0
    sget-object p1, Lcom/mimikko/user/function/task/c;->dtK:Ljava/lang/String;

    invoke-static {p1}, Lcom/mimikko/user/function/task/c;->la(Ljava/lang/String;)Lcom/mimikko/user/function/task/c;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/task/b;->dtC:Lcom/mimikko/user/function/task/c;

    goto :goto_0

    :pswitch_1
    const-string p1, "6d0ae58a-e803-11e8-8998-00163e005af0"

    .line 115
    invoke-static {p1}, Lcom/mimikko/user/function/task/c;->la(Ljava/lang/String;)Lcom/mimikko/user/function/task/c;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/task/b;->dtB:Lcom/mimikko/user/function/task/c;

    :goto_0
    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public a(Lcom/mimikko/user/function/task/d;)V
    .locals 1

    .line 199
    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->dtC:Lcom/mimikko/user/function/task/c;

    if-eqz v0, :cond_0

    .line 200
    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->dtC:Lcom/mimikko/user/function/task/c;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/function/task/c;->e(Lcom/mimikko/user/function/task/d;)V

    :cond_0
    return-void
.end method

.method public aCd()V
    .locals 1

    .line 193
    invoke-direct {p0}, Lcom/mimikko/user/function/task/b;->aCf()V

    .line 194
    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->dqQ:Lcom/mimikko/user/function/main/b$a;

    invoke-interface {v0}, Lcom/mimikko/user/function/main/b$a;->aBk()V

    return-void
.end method

.method public ahz()V
    .locals 3

    const-string v0, "TaskCenterFragment"

    .line 125
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fetchData..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mimikko/user/function/task/b;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    new-instance v0, Lcom/mimikko/user/function/task/b$a;

    invoke-virtual {p0}, Lcom/mimikko/user/function/task/b;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/user/function/task/b$a;-><init>(Lcom/mimikko/user/function/task/b;Landroid/support/v4/app/FragmentManager;)V

    iput-object v0, p0, Lcom/mimikko/user/function/task/b;->dtD:Lcom/mimikko/user/function/task/b$a;

    .line 127
    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getAdapter()Landroid/support/v4/view/PagerAdapter;

    move-result-object v0

    if-nez v0, :cond_0

    .line 128
    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->bYc:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lcom/mimikko/user/function/task/b;->dtD:Lcom/mimikko/user/function/task/b$a;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 130
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/user/function/task/b;->aCf()V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 48
    sget v0, Lcom/mimikko/user/b$l;->fragment_task_center:I

    return v0
.end method

.method public kZ(Ljava/lang/String;)V
    .locals 3

    const-string v0, "6d0ae58a-e803-11e8-8998-00163e005af0"

    .line 173
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const-string v0, "7dfc795e-ec88-11e8-8998-00163e005af0"

    .line 175
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    .line 177
    :cond_1
    sget-object v0, Lcom/mimikko/user/function/task/c;->dtK:Ljava/lang/String;

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x2

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    :goto_0
    if-ne p1, v2, :cond_3

    return-void

    .line 185
    :cond_3
    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    if-ne p1, v0, :cond_4

    return-void

    .line 188
    :cond_4
    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0, p1, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    return-void
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 0

    .line 66
    invoke-super {p0, p1}, Ldef/bjq;->onAttach(Landroid/content/Context;)V

    .line 67
    iget-object p1, p0, Lcom/mimikko/user/function/task/b;->mContext:Landroid/content/Context;

    instance-of p1, p1, Lcom/mimikko/user/function/main/b$a;

    if-eqz p1, :cond_0

    .line 68
    iget-object p1, p0, Lcom/mimikko/user/function/task/b;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/mimikko/user/function/main/b$a;

    iput-object p1, p0, Lcom/mimikko/user/function/task/b;->dqQ:Lcom/mimikko/user/function/main/b$a;

    :cond_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 74
    invoke-super {p0, p1}, Ldef/bjq;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    const-string v0, "TaskCenterFragment"

    const-string v1, "onDestroy: "

    .line 206
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    invoke-super {p0}, Ldef/bjq;->onDestroy()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 2
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const-string v0, "TaskCenterFragment"

    const-string v1, "onViewCreated: "

    .line 79
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    invoke-super {p0, p1, p2}, Ldef/bjq;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 81
    sget p2, Lcom/mimikko/user/b$i;->toolbar:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    iput-object p2, p0, Lcom/mimikko/user/function/task/b;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    .line 82
    iget-object p2, p0, Lcom/mimikko/user/function/task/b;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    iget-object v0, p0, Lcom/mimikko/user/function/task/b;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p2, v1, v0, v1, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setPadding(IIII)V

    .line 83
    iget-object p2, p0, Lcom/mimikko/user/function/task/b;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    sget v0, Lcom/mimikko/user/b$q;->user_center_title_task_center:I

    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setTitle(I)V

    .line 84
    iget-object p2, p0, Lcom/mimikko/user/function/task/b;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {p2, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setFitsSystemWindows(Z)V

    .line 86
    sget p2, Lcom/mimikko/user/b$i;->layout_task_center_coin:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mimikko/user/widget/TaskInfoView;

    iput-object p2, p0, Lcom/mimikko/user/function/task/b;->dtx:Lcom/mimikko/user/widget/TaskInfoView;

    .line 87
    sget p2, Lcom/mimikko/user/b$i;->layout_task_center_level:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mimikko/user/widget/TaskInfoView;

    iput-object p2, p0, Lcom/mimikko/user/function/task/b;->dty:Lcom/mimikko/user/widget/TaskInfoView;

    .line 88
    sget p2, Lcom/mimikko/user/b$i;->layout_task_center_exp:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mimikko/user/widget/TaskInfoView;

    iput-object p2, p0, Lcom/mimikko/user/function/task/b;->dtz:Lcom/mimikko/user/widget/TaskInfoView;

    .line 89
    sget p2, Lcom/mimikko/user/b$i;->vp_task_center:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/support/v4/view/ViewPager;

    iput-object p2, p0, Lcom/mimikko/user/function/task/b;->bYc:Landroid/support/v4/view/ViewPager;

    .line 90
    sget p2, Lcom/mimikko/user/b$i;->layout_task_list_header:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/mimikko/user/function/task/b;->dtA:Landroid/widget/LinearLayout;

    .line 92
    iget-object p1, p0, Lcom/mimikko/user/function/task/b;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p0}, Lcom/mimikko/user/function/task/b;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v0, Lcom/mimikko/user/b$g;->common_padding:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/support/v4/view/ViewPager;->setPageMargin(I)V

    .line 94
    iget-object p1, p0, Lcom/mimikko/user/function/task/b;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p1

    const-class p2, Ldef/blo;

    invoke-virtual {p1, p2}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/blo;

    iput-object p1, p0, Lcom/mimikko/user/function/task/b;->dmn:Ldef/blo;

    .line 95
    iget-object p1, p0, Lcom/mimikko/user/function/task/b;->dtD:Lcom/mimikko/user/function/task/b$a;

    if-eqz p1, :cond_0

    .line 96
    iget-object p1, p0, Lcom/mimikko/user/function/task/b;->bYc:Landroid/support/v4/view/ViewPager;

    iget-object p2, p0, Lcom/mimikko/user/function/task/b;->dtD:Lcom/mimikko/user/function/task/b$a;

    invoke-virtual {p1, p2}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 98
    :cond_0
    iget-object p1, p0, Lcom/mimikko/user/function/task/b;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    .line 100
    iget-object p1, p0, Lcom/mimikko/user/function/task/b;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    sget p2, Lcom/mimikko/user/b$q;->task_center_menu_exchangeable:I

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setMenuText(I)V

    .line 101
    iget-object p1, p0, Lcom/mimikko/user/function/task/b;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    new-instance p2, Lcom/mimikko/user/function/task/-$$Lambda$b$0ZFqCdnJDkyncvCx0MxxQypwzNE;

    invoke-direct {p2, p0}, Lcom/mimikko/user/function/task/-$$Lambda$b$0ZFqCdnJDkyncvCx0MxxQypwzNE;-><init>(Lcom/mimikko/user/function/task/b;)V

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setMenuOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    iget-object p1, p0, Lcom/mimikko/user/function/task/b;->dtE:Lcom/mimikko/user/function/task/UserInfoModel;

    if-eqz p1, :cond_1

    .line 106
    iget-object p1, p0, Lcom/mimikko/user/function/task/b;->dtE:Lcom/mimikko/user/function/task/UserInfoModel;

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/task/b;->a(Lcom/mimikko/user/function/task/UserInfoModel;)V

    .line 109
    :cond_1
    invoke-direct {p0}, Lcom/mimikko/user/function/task/b;->abZ()V

    return-void
.end method
