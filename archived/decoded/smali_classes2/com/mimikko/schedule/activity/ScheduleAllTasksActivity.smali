.class public Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "ScheduleAllTasksActivity.java"

# interfaces
.implements Lcom/mimikko/schedule/adapters/ScheduleListAdapter$a;


# annotations
.annotation build Ldef/ff;
    path = "/schedule/alltasks"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ScheduleAllTasksActivit"


# instance fields
.field private dbt:Ldef/bra;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;"
        }
    .end annotation
.end field

.field private dcj:Landroid/support/design/widget/FloatingActionButton;

.field private dcw:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

.field private dcx:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            ">;"
        }
    .end annotation
.end field

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->dcx:Ljava/util/List;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;)Ljava/util/List;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->dcx:Ljava/util/List;

    return-object p0
.end method

.method private synthetic aL(Landroid/view/View;)V
    .locals 1

    .line 85
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->dcw:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    invoke-virtual {p1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->Gc()V

    .line 86
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/schedule/main"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic aU(Landroid/view/View;)V
    .locals 1

    .line 90
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->dcw:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    invoke-virtual {p1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->Gc()V

    .line 91
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v0, "/schedule/newtask"

    invoke-virtual {p1, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 92
    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic acc()V
    .locals 0

    .line 63
    invoke-static {p0}, Ldef/bkq;->ak(Landroid/app/Activity;)Z

    return-void
.end method

.method private aer()V
    .locals 3

    .line 105
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->dbt:Ldef/bra;

    const-class v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    const/4 v2, 0x0

    new-array v2, v2, [Lio/requery/meta/n;

    invoke-virtual {v0, v1, v2}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/query/aq;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/brc;

    invoke-virtual {v0}, Ldef/brc;->aJl()Lio/reactivex/Observable;

    move-result-object v0

    .line 106
    invoke-static {}, Ldef/bkr;->axh()Ljava/util/Comparator;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->sorted(Ljava/util/Comparator;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity$1;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity$1;-><init>(Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;)V

    .line 107
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/Observer;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;)Lcom/mimikko/schedule/adapters/ScheduleListAdapter;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->dcw:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    return-object p0
.end method

.method public static synthetic lambda$2BpdMJ2B5mGwzLujXlJjIHOdU8U(Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->acc()V

    return-void
.end method

.method public static synthetic lambda$M3OSTzygSZul33k-Gq_VMEevsLs(Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->aL(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$rusZzaOpwAfijawRBAMedcWegBk(Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->aU(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public abY()V
    .locals 2

    .line 59
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->abY()V

    .line 60
    sget v0, Lcom/mimikko/schedule/c$i;->schedule_all_tasks_rcv:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 61
    sget v0, Lcom/mimikko/schedule/c$i;->fab_new_schedule_task:I

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/design/widget/FloatingActionButton;

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->dcj:Landroid/support/design/widget/FloatingActionButton;

    const/4 v0, 0x1

    .line 62
    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->eP(Z)V

    .line 63
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleAllTasksActivity$2BpdMJ2B5mGwzLujXlJjIHOdU8U;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleAllTasksActivity$2BpdMJ2B5mGwzLujXlJjIHOdU8U;-><init>(Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public aca()V
    .locals 3

    .line 68
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->aca()V

    .line 69
    new-instance v0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    invoke-direct {v0, p0}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->dcw:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    .line 70
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->dcw:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->dcx:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->addAll(Ljava/util/Collection;)V

    .line 71
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->dcw:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->fb(Z)V

    .line 72
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->dcw:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    invoke-virtual {v0, p0}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->a(Lcom/mimikko/schedule/adapters/ScheduleListAdapter$a;)V

    .line 73
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->dcw:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    new-instance v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/f;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/f;-><init>()V

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->b(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;)V

    .line 74
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-direct {v1, p0}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 75
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Ldef/bgm;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v1, v2}, Ldef/bgm;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 76
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->dcw:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 78
    invoke-static {p0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getScheduleDataStore(Landroid/content/Context;)Ldef/bra;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->dbt:Ldef/bra;

    return-void
.end method

.method public acf()V
    .locals 2

    .line 83
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->acf()V

    .line 84
    sget v0, Lcom/mimikko/schedule/c$m;->schedule_calendar:I

    new-instance v1, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleAllTasksActivity$M3OSTzygSZul33k-Gq_VMEevsLs;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleAllTasksActivity$M3OSTzygSZul33k-Gq_VMEevsLs;-><init>(Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;)V

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->b(ILandroid/view/View$OnClickListener;)V

    .line 89
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->dcj:Landroid/support/design/widget/FloatingActionButton;

    new-instance v1, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleAllTasksActivity$rusZzaOpwAfijawRBAMedcWegBk;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleAllTasksActivity$rusZzaOpwAfijawRBAMedcWegBk;-><init>(Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;)V

    invoke-virtual {v0, v1}, Landroid/support/design/widget/FloatingActionButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public awG()V
    .locals 0

    .line 146
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->aer()V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 54
    sget v0, Lcom/mimikko/schedule/c$l;->activity_schedule_all_tasks:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 48
    invoke-super {p0, p1, p2, p3, p4}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(IIII)V

    .line 49
    iget-object p2, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->dcj:Landroid/support/design/widget/FloatingActionButton;

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/support/design/widget/FloatingActionButton;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 98
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/b;->fJ(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 101
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onBackPressed()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 138
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onResume()V

    .line 140
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->dcw:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->axe()V

    .line 141
    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->aer()V

    return-void
.end method
