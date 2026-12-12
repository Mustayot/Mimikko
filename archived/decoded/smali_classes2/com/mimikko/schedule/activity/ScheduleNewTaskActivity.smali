.class public Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "ScheduleNewTaskActivity.java"


# annotations
.annotation build Ldef/ff;
    path = "/schedule/newtask"
.end annotation


# static fields
.field private static final ddf:I = 0x8b9


# instance fields
.field private czc:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;",
            ">;"
        }
    .end annotation
.end field

.field private dde:Lcom/mimikko/schedule/adapters/ScheduleNewTaskListAdapter;

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    return-void
.end method

.method private synthetic acc()V
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-static {p0, v0}, Ldef/bkq;->b(Landroid/app/Activity;Landroid/view/View;)Z

    return-void
.end method

.method private synthetic j(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 2

    .line 82
    sget v0, Lcom/mimikko/schedule/c$i;->new_task_image:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    .line 83
    sget v0, Lcom/mimikko/schedule/c$a;->zoom_out:I

    invoke-static {p0, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    .line 84
    sget v1, Lcom/mimikko/schedule/c$i;->new_task_image:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    .line 85
    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->produceSchedule(Landroid/content/Context;Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;)Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    move-result-object p1

    .line 86
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p2

    const-string p3, "/schedule/edit"

    invoke-virtual {p2, p3}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string p3, "schedule"

    .line 87
    invoke-virtual {p2, p3, p1}, Ldef/att;->c(Ljava/lang/String;Landroid/os/Parcelable;)Ldef/att;

    move-result-object p1

    const-string p2, "initSchedule"

    const/4 p3, 0x1

    .line 88
    invoke-virtual {p1, p2, p3}, Ldef/att;->g(Ljava/lang/String;Z)Ldef/att;

    move-result-object p1

    const/16 p2, 0x8b9

    .line 89
    invoke-virtual {p1, p0, p2}, Ldef/att;->o(Landroid/content/Context;I)V

    return-void
.end method

.method public static synthetic lambda$N8wwlNQBJZNGr68gbkokxCg41cI(Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->j(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$VH44zup9kYp1VDL9PWp3GYdhby0(Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->acc()V

    return-void
.end method


# virtual methods
.method public abY()V
    .locals 0

    .line 75
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->abY()V

    return-void
.end method

.method public aca()V
    .locals 2

    .line 62
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->aca()V

    .line 63
    invoke-static {}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->values()[Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v0

    const/16 v1, 0xc

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 64
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->czc:Ljava/util/List;

    .line 65
    new-instance v0, Lcom/mimikko/schedule/adapters/ScheduleNewTaskListAdapter;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->czc:Ljava/util/List;

    invoke-direct {v0, v1}, Lcom/mimikko/schedule/adapters/ScheduleNewTaskListAdapter;-><init>(Ljava/util/List;)V

    iput-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->dde:Lcom/mimikko/schedule/adapters/ScheduleNewTaskListAdapter;

    .line 66
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->dde:Lcom/mimikko/schedule/adapters/ScheduleNewTaskListAdapter;

    new-instance v1, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/f;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/f;-><init>()V

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/adapters/ScheduleNewTaskListAdapter;->b(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;)V

    .line 67
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->dde:Lcom/mimikko/schedule/adapters/ScheduleNewTaskListAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 68
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 69
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    const v1, 0x106000d

    invoke-static {p0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setBackgroundColor(I)V

    :cond_0
    return-void
.end method

.method public acf()V
    .locals 2

    .line 80
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->acf()V

    .line 81
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->dde:Lcom/mimikko/schedule/adapters/ScheduleNewTaskListAdapter;

    new-instance v1, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleNewTaskActivity$N8wwlNQBJZNGr68gbkokxCg41cI;

    invoke-direct {v1, p0}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleNewTaskActivity$N8wwlNQBJZNGr68gbkokxCg41cI;-><init>(Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/adapters/ScheduleNewTaskListAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;)V

    return-void
.end method

.method public aeq()V
    .locals 0

    .line 101
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->aeq()V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 106
    sget v0, Lcom/mimikko/schedule/c$l;->activity_schedule_new_task:I

    return v0
.end method

.method protected o(IIII)V
    .locals 0

    .line 95
    invoke-super {p0, p1, p2, p3, p4}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(IIII)V

    .line 96
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    sget p2, Lcom/mimikko/schedule/c$f;->toolbarBackgroundCustom:I

    invoke-static {p0, p2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->setBackgroundColor(I)V

    return-void
.end method

.method protected o(Landroid/os/Bundle;)V
    .locals 2

    .line 43
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 44
    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->eP(Z)V

    .line 45
    sget p1, Lcom/mimikko/schedule/c$i;->schedule_new_task_rcv:I

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/RecyclerView;

    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 46
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v0, Lcom/mimikko/schedule/b;

    invoke-direct {v0}, Lcom/mimikko/schedule/b;-><init>()V

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 47
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v0, Landroid/support/v7/widget/GridLayoutManager;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Landroid/support/v7/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 49
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance v0, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleNewTaskActivity$VH44zup9kYp1VDL9PWp3GYdhby0;

    invoke-direct {v0, p0}, Lcom/mimikko/schedule/activity/-$$Lambda$ScheduleNewTaskActivity$VH44zup9kYp1VDL9PWp3GYdhby0;-><init>(Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;)V

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 118
    invoke-super {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 p3, 0x8b9

    if-ne p1, p3, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 120
    invoke-virtual {p0}, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->finish()V

    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 54
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/task/b;->fJ(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 57
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onBackPressed()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 112
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onResume()V

    .line 113
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->dde:Lcom/mimikko/schedule/adapters/ScheduleNewTaskListAdapter;

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleNewTaskActivity;->czc:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/adapters/ScheduleNewTaskListAdapter;->replaceData(Ljava/util/Collection;)V

    return-void
.end method
