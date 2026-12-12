.class public abstract Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;
.super Lcom/trello/rxlifecycle2/components/support/RxAppCompatActivity;
.source "BaseActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field protected static final bJM:I = 0x1f4


# instance fields
.field protected final cYK:Ljava/lang/String;

.field protected cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Lcom/trello/rxlifecycle2/components/support/RxAppCompatActivity;-><init>()V

    .line 39
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cYK:Ljava/lang/String;

    return-void
.end method

.method private static synthetic a(Landroid/view/View$OnClickListener;Landroid/view/View;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 203
    invoke-interface {p0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method

.method private synthetic c(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 189
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onClick(Landroid/view/View;)V

    return-void
.end method

.method private static synthetic ch(Landroid/view/View;)Lio/reactivex/ObservableSource;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 220
    invoke-static {p0}, Ldef/ahz;->af(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object p0

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1f4

    .line 221
    invoke-virtual {p0, v1, v2, v0}, Lio/reactivex/Observable;->throttleFirst(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic ci(Landroid/view/View;)Lio/reactivex/ObservableSource;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 201
    invoke-static {p0}, Ldef/ahz;->af(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object p0

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1f4

    .line 202
    invoke-virtual {p0, v1, v2, v0}, Lio/reactivex/Observable;->throttleFirst(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method private synthetic cj(Landroid/view/View;)V
    .locals 0

    .line 93
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onBackPressed()V

    return-void
.end method

.method public static synthetic lambda$2xwCX6xl8JoRvrxUT4WDhiiLMGw(Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;Ljava/lang/Integer;)Lio/reactivex/ObservableSource;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->o(Ljava/lang/Integer;)Lio/reactivex/ObservableSource;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$ITzqwhwESg_VMn0oyHJTmcaWqdE(Landroid/view/View$OnClickListener;Landroid/view/View;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->a(Landroid/view/View$OnClickListener;Landroid/view/View;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$dyQNiOaEC4d6r-iU0iummExZPM8(Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cj(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$fzRed5bDmoAOQmxlYiuqXL8xwP0(Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;Landroid/view/View;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->c(Landroid/view/View;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$kPQmMrsQr-2Z17SerXZ34AmdgYI(Landroid/view/View;)Lio/reactivex/ObservableSource;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->ch(Landroid/view/View;)Lio/reactivex/ObservableSource;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$qR29fn00jkmWBKhBweTYkYAZbBY(Landroid/view/View;)Lio/reactivex/ObservableSource;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->ci(Landroid/view/View;)Lio/reactivex/ObservableSource;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$q_inlXM53jH9156zyhLOwgxnwBQ(Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;Ljava/lang/Integer;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->p(Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method private synthetic o(Ljava/lang/Integer;)Lio/reactivex/ObservableSource;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 213
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->kf(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Ldef/ahz;->af(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1f4

    .line 214
    invoke-virtual {p1, v1, v2, v0}, Lio/reactivex/Observable;->throttleFirst(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method private synthetic p(Ljava/lang/Integer;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 212
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->kf(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method protected a(Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 2
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Landroid/view/View$OnClickListener;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    if-eqz p2, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 200
    :cond_0
    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$qR29fn00jkmWBKhBweTYkYAZbBY;->INSTANCE:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$qR29fn00jkmWBKhBweTYkYAZbBY;

    .line 201
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$ITzqwhwESg_VMn0oyHJTmcaWqdE;

    invoke-direct {v1, p2, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$ITzqwhwESg_VMn0oyHJTmcaWqdE;-><init>(Landroid/view/View$OnClickListener;Landroid/view/View;)V

    sget-object p1, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;->INSTANCE:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;

    .line 203
    invoke-virtual {v0, v1, p1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public aX(Landroid/view/View;)Lio/reactivex/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 218
    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$pf0zORs76nEvaOhBIjgWm9MoUFI;->INSTANCE:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$pf0zORs76nEvaOhBIjgWm9MoUFI;

    .line 219
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$kPQmMrsQr-2Z17SerXZ34AmdgYI;->INSTANCE:Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$kPQmMrsQr-2Z17SerXZ34AmdgYI;

    .line 220
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public abT()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected abX()I
    .locals 1
    .annotation build Landroid/support/annotation/LayoutRes;
    .end annotation

    .line 108
    sget v0, Ldef/bic$l;->common_toolbar:I

    return v0
.end method

.method protected anw()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected avr()V
    .locals 4

    .line 68
    sget v0, Ldef/bic$i;->toolbar:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    .line 69
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->abX()I

    move-result v0

    if-eqz v0, :cond_3

    const v0, 0x1020002

    .line 70
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 71
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->abX()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    .line 73
    iget-object v1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    .line 74
    invoke-static {p0}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v2

    .line 75
    invoke-virtual {v1, v3, v2, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 77
    invoke-virtual {v1, v3, v3}, Landroid/view/View;->measure(II)V

    if-eqz v0, :cond_0

    .line 78
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-lez v2, :cond_0

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    .line 79
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->abT()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 80
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->setMainViewPaddingTop(Landroid/view/View;)V

    :cond_1
    if-eqz v2, :cond_2

    .line 82
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->avs()Z

    move-result v3

    if-nez v3, :cond_2

    .line 83
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 84
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    iput v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    :cond_2
    if-eqz v0, :cond_3

    .line 87
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 90
    :cond_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    if-eqz v0, :cond_4

    .line 91
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setTitle(Ljava/lang/CharSequence;)V

    .line 92
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->setSupportActionBar(Landroid/support/v7/widget/Toolbar;)V

    .line 93
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    new-instance v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$dyQNiOaEC4d6r-iU0iummExZPM8;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$dyQNiOaEC4d6r-iU0iummExZPM8;-><init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setNavigationOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_4
    return-void
.end method

.method protected avs()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected avt()V
    .locals 1

    .line 112
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->getSupportActionBar()Landroid/support/v7/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 114
    invoke-virtual {v0}, Landroid/support/v7/app/ActionBar;->hide()V

    :cond_0
    return-void
.end method

.method protected avu()V
    .locals 0

    return-void
.end method

.method public b(ILandroid/view/View$OnClickListener;)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    .line 145
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    if-eqz v0, :cond_0

    .line 146
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setMenuText(I)V

    .line 147
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setMenuOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public c(ILandroid/view/View$OnClickListener;)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 157
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    if-eqz v0, :cond_0

    .line 158
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setMenuIcon(I)V

    .line 159
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setMenuOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public cg(Landroid/view/View;)Z
    .locals 1

    if-eqz p1, :cond_0

    .line 189
    new-instance v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$fzRed5bDmoAOQmxlYiuqXL8xwP0;

    invoke-direct {v0, p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$fzRed5bDmoAOQmxlYiuqXL8xwP0;-><init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;Landroid/view/View;)V

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->a(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public d(ILandroid/view/View$OnClickListener;)V
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 164
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    if-eqz v0, :cond_0

    .line 165
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setNavigationIconVisible(Z)V

    .line 166
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-static {p0, p1}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setNavigationIcon(Landroid/graphics/drawable/Drawable;)V

    .line 167
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setNavigationOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method protected e(ILandroid/view/View$OnClickListener;)V
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/IdRes;
        .end annotation
    .end param
    .param p2    # Landroid/view/View$OnClickListener;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 207
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->a(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public eP(Z)V
    .locals 1

    .line 172
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    if-eqz p1, :cond_0

    .line 173
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setNavigationIconVisible(Z)V

    :cond_0
    return-void
.end method

.method public finish()V
    .locals 2

    .line 226
    invoke-super {p0}, Lcom/trello/rxlifecycle2/components/support/RxAppCompatActivity;->finish()V

    .line 227
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->anw()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 228
    sget v0, Ldef/bic$a;->activity_close_enter_stay:I

    sget v1, Ldef/bic$a;->activity_close_exit:I

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->overridePendingTransition(II)V

    :cond_0
    return-void
.end method

.method protected abstract getLayoutId()I
    .annotation build Landroid/support/annotation/LayoutRes;
    .end annotation
.end method

.method public kf(I)Landroid/view/View;
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/IdRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(I)TT;"
        }
    .end annotation

    .line 180
    invoke-super {p0, p1}, Lcom/trello/rxlifecycle2/components/support/RxAppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public kg(I)Lio/reactivex/Observable;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/IdRes;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 211
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$q_inlXM53jH9156zyhLOwgxnwBQ;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$q_inlXM53jH9156zyhLOwgxnwBQ;-><init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;)V

    .line 212
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$2xwCX6xl8JoRvrxUT4WDhiiLMGw;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/-$$Lambda$BaseActivity$2xwCX6xl8JoRvrxUT4WDhiiLMGw;-><init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;)V

    .line 213
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public oi(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 152
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->b(ILandroid/view/View$OnClickListener;)V

    return-void
.end method

.method public oj(I)Z
    .locals 0
    .param p1    # I
        .annotation build Landroid/support/annotation/IdRes;
        .end annotation
    .end param

    .line 184
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->kf(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cg(Landroid/view/View;)Z

    move-result p1

    return p1
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 52
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->anw()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 53
    sget v0, Ldef/bic$a;->activity_open_enter:I

    sget v1, Ldef/bic$a;->activity_open_exit_stay:I

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->overridePendingTransition(II)V

    .line 55
    :cond_0
    invoke-super {p0, p1}, Lcom/trello/rxlifecycle2/components/support/RxAppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 56
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cYK:Ljava/lang/String;

    const-string v0, "on onCreate..."

    invoke-static {p1, v0}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->getLayoutId()I

    move-result p1

    if-eqz p1, :cond_1

    .line 60
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->setContentView(I)V

    .line 62
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->avr()V

    .line 63
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->avu()V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 120
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cYK:Ljava/lang/String;

    const-string v1, "on onDestroy.."

    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    invoke-super {p0}, Lcom/trello/rxlifecycle2/components/support/RxAppCompatActivity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 241
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cYK:Ljava/lang/String;

    const-string v1, "on pause..."

    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    invoke-super {p0}, Lcom/trello/rxlifecycle2/components/support/RxAppCompatActivity;->onPause()V

    .line 243
    invoke-static {}, Ldef/bfq;->atz()Ldef/bfq;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/bfq;->onPause(Landroid/content/Context;)V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 234
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cYK:Ljava/lang/String;

    const-string v1, "on resume..."

    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    invoke-super {p0}, Lcom/trello/rxlifecycle2/components/support/RxAppCompatActivity;->onResume()V

    .line 236
    invoke-static {}, Ldef/bfq;->atz()Ldef/bfq;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/bfq;->onResume(Landroid/content/Context;)V

    return-void
.end method

.method public setMainViewPaddingTop(Landroid/view/View;)V
    .locals 4

    .line 255
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ldef/bic$g;->item_line_space:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    .line 256
    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    .line 255
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 257
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 258
    check-cast p1, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    :cond_0
    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 1

    .line 133
    invoke-super {p0, p1}, Lcom/trello/rxlifecycle2/components/support/RxAppCompatActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 134
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    if-eqz v0, :cond_0

    .line 135
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setTitle(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
