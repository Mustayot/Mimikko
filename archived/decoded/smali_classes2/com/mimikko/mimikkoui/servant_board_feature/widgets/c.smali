.class public final Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;
.super Landroid/app/Dialog;
.source "ServantHistoryDialog.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;,
        Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$a;
    }
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xd
    }
    aMB = {
        0x1,
        0x0,
        0x3
    }
    aMC = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0018\u0000 &2\u00020\u0001:\u0002&\'B\u000f\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u0018\u0010\u0019\u001a\u00020\u00082\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u001a\u001a\u00020\u000eH\u0002J\u0018\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u001a\u001a\u00020\u000eH\u0002J\u0018\u0010\u001d\u001a\u00020\u00082\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u001a\u001a\u00020\u000eH\u0002J\u0010\u0010\u001a\u001a\u00020\u000e2\u0006\u0010\u001e\u001a\u00020\u0008H\u0002J\u0008\u0010\u001f\u001a\u00020 H\u0016J\u0012\u0010!\u001a\u00020 2\u0008\u0010\"\u001a\u0004\u0018\u00010#H\u0014J\u0008\u0010$\u001a\u00020 H\u0014J\u0008\u0010%\u001a\u00020 H\u0003R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR\u001a\u0010\r\u001a\u00020\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R\u001a\u0010\u0013\u001a\u00020\u0014X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016\"\u0004\u0008\u0017\u0010\u0018\u00a8\u0006("
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantHistoryDialog;",
        "Landroid/app/Dialog;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "mAdapter",
        "Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantHistoryDialog$RecordHistoryAdapter;",
        "mContentTextColor",
        "",
        "getMContentTextColor",
        "()I",
        "setMContentTextColor",
        "(I)V",
        "mIsDay",
        "",
        "getMIsDay",
        "()Z",
        "setMIsDay",
        "(Z)V",
        "mServantId",
        "",
        "getMServantId",
        "()Ljava/lang/String;",
        "setMServantId",
        "(Ljava/lang/String;)V",
        "getColorByDayOrNight",
        "isDay",
        "getDayOrNightContent",
        "Landroid/view/View;",
        "getTitleByDayOrNight",
        "hour",
        "onBackPressed",
        "",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onStart",
        "requestData",
        "Companion",
        "RecordHistoryAdapter",
        "servant_board_feature_release"
    }
    k = 0x1
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "ServantHistoryDialog"
    .annotation build Ldef/cka;
    .end annotation
.end field

.field public static final cLt:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$a;


# instance fields
.field private cLp:Z

.field private cLq:I

.field public cLr:Ljava/lang/String;
    .annotation build Ldef/cka;
    .end annotation
.end field

.field private cLs:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$a;-><init>(Ldef/bzf;)V

    sput-object v0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->cLt:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$a;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 29
    sget v0, Ldef/bej$n;->ServentHistoryDialogStyle:I

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x1

    .line 31
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->cLp:Z

    const/4 p1, 0x0

    .line 42
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->setCancelable(Z)V

    return-void
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;)Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 29
    iget-object p0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->cLs:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;

    if-nez p0, :cond_0

    const-string v0, "mAdapter"

    invoke-static {v0}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method public static final synthetic a(Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;)V
    .locals 0
    .param p1    # Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    .line 29
    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->cLs:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;

    return-void
.end method

.method private final asy()V
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    const-string v0, "ServantHistoryDialog#requestData"

    .line 68
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    const-string v0, ""

    .line 69
    invoke-static {v0}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v0

    .line 70
    new-instance v1, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$d;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$d;-><init>(Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;)V

    check-cast v1, Lio/reactivex/functions/Function;

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    .line 83
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 84
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 85
    new-instance v1, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$e;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$e;-><init>(Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;)V

    check-cast v1, Lio/reactivex/functions/Consumer;

    .line 88
    sget-object v2, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$f;->cLw:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$f;

    check-cast v2, Lio/reactivex/functions/Consumer;

    .line 85
    invoke-virtual {v0, v1, v2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private final l(Landroid/content/Context;Z)Landroid/view/View;
    .locals 4

    .line 107
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 108
    sget v1, Ldef/bej$l;->servant_history_dialog_content:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 107
    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 111
    sget v1, Ldef/bej$i;->dialog_title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz p2, :cond_0

    .line 113
    sget v2, Ldef/bej$f;->servant_board_theme_color:I

    goto :goto_0

    :cond_0
    sget v2, Ldef/bej$f;->servant_board_theme_color_night:I

    .line 112
    :goto_0
    invoke-static {p1, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    .line 115
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 117
    sget v1, Ldef/bej$i;->dialog_cancel_icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 118
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/support/v4/widget/ImageViewCompat;->setImageTintList(Landroid/widget/ImageView;Landroid/content/res/ColorStateList;)V

    if-eqz p2, :cond_1

    .line 121
    sget p1, Ldef/bej$h;->bg_servant_board_upper_day:I

    goto :goto_1

    .line 123
    :cond_1
    sget p1, Ldef/bej$h;->bg_servant_board_upper_night:I

    .line 125
    :goto_1
    sget v1, Ldef/bej$i;->title_container:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 126
    invoke-virtual {v1, p1}, Landroid/view/View;->setBackgroundResource(I)V

    if-eqz p2, :cond_2

    .line 129
    sget p1, Ldef/bej$h;->bg_servant_board_day:I

    goto :goto_2

    .line 131
    :cond_2
    sget p1, Ldef/bej$h;->bg_servant_board_night:I

    .line 133
    :goto_2
    sget p2, Ldef/bej$i;->dialog_container:I

    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 134
    invoke-virtual {p2, p1}, Landroid/view/View;->setBackgroundResource(I)V

    const-string p1, "content"

    .line 135
    invoke-static {v0, p1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method private final m(Landroid/content/Context;Z)I
    .locals 0

    if-eqz p2, :cond_0

    .line 140
    sget p2, Ldef/bej$f;->day_servant_board_content_text_color:I

    goto :goto_0

    .line 142
    :cond_0
    sget p2, Ldef/bej$f;->night_servant_board_content_text_color:I

    .line 144
    :goto_0
    invoke-static {p1, p2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    return p1
.end method

.method private final n(Landroid/content/Context;Z)I
    .locals 0

    if-eqz p2, :cond_0

    .line 149
    sget p2, Ldef/bej$f;->day_servant_name_color:I

    goto :goto_0

    .line 151
    :cond_0
    sget p2, Ldef/bej$f;->night_servant_name_color:I

    .line 153
    :goto_0
    invoke-static {p1, p2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    return p1
.end method

.method private final nr(I)Z
    .locals 1

    const/4 v0, 0x6

    if-le v0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x16

    if-lt v0, p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    :goto_1
    return p1
.end method


# virtual methods
.method public final asv()Z
    .locals 1

    .line 31
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->cLp:Z

    return v0
.end method

.method public final asw()I
    .locals 1

    .line 32
    iget v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->cLq:I

    return v0
.end method

.method public final asx()Ljava/lang/String;
    .locals 2
    .annotation build Ldef/cka;
    .end annotation

    .line 33
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->cLr:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v1, "mServantId"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method public final ey(Z)V
    .locals 0

    .line 31
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->cLp:Z

    return-void
.end method

.method public final hL(Ljava/lang/String;)V
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->cLr:Ljava/lang/String;

    return-void
.end method

.method public final ns(I)V
    .locals 0

    .line 32
    iput p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->cLq:I

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 93
    invoke-super {p0}, Landroid/app/Dialog;->onBackPressed()V

    .line 94
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->dismiss()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 48
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    .line 49
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    const/16 v0, 0xb

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    move-result p1

    .line 50
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->nr(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->cLp:Z

    .line 51
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "context"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->cLp:Z

    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->l(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->setContentView(Landroid/view/View;)V

    .line 53
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "ServantHelper.getServantId(context)"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->cLr:Ljava/lang/String;

    .line 54
    sget p1, Ldef/bej$i;->dialog_cancel_icon:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$c;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$c;-><init>(Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;)V

    check-cast v0, Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 57
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "context"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->cLp:Z

    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->m(Landroid/content/Context;Z)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->cLq:I

    .line 58
    sget p1, Ldef/bej$i;->recycler_view:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/RecyclerView;

    .line 59
    new-instance v0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->cLs:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;

    .line 60
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->cLs:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;

    if-nez v0, :cond_0

    const-string v1, "mAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_0
    iget v1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->cLq:I

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;->setTextColor(I)V

    const-string v0, "recyclerView"

    .line 61
    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->cLs:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;

    if-nez v0, :cond_1

    const-string v1, "mAdapter"

    invoke-static {v1}, Ldef/bzs;->nd(Ljava/lang/String;)V

    :cond_1
    check-cast v0, Landroid/support/v7/widget/RecyclerView$Adapter;

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 63
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->asy()V

    return-void
.end method

.method protected onStart()V
    .locals 3

    .line 98
    invoke-super {p0}, Landroid/app/Dialog;->onStart()V

    .line 99
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->getWindow()Landroid/view/Window;

    move-result-object v0

    const-string v1, "window"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 100
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x7

    div-int/lit8 v1, v1, 0x8

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 101
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x7

    div-int/lit8 v1, v1, 0x8

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 102
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->getWindow()Landroid/view/Window;

    move-result-object v1

    const-string v2, "window"

    invoke-static {v1, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method
