.class public Ldef/bkn;
.super Ldef/bfv;
.source "ScheduleFragment.java"

# interfaces
.implements Lcom/mimikko/schedule/d$a;


# static fields
.field private static final TAG:Ljava/lang/String; = "ScheduleFragment"


# instance fields
.field public dds:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

.field private ddt:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            ">;"
        }
    .end annotation
.end field

.field private ddu:I

.field private ddv:Lcom/mimikko/schedule/activity/ScheduleActivity;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Ldef/bfv;-><init>()V

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/bkn;->ddt:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public Gc()V
    .locals 1

    .line 100
    iget-object v0, p0, Ldef/bkn;->dds:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    if-eqz v0, :cond_0

    .line 101
    iget-object v0, p0, Ldef/bkn;->dds:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    invoke-virtual {v0}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->Gc()V

    :cond_0
    return-void
.end method

.method public bl(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
            ">;)V"
        }
    .end annotation

    .line 44
    iget-object v0, p0, Ldef/bkn;->dds:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    invoke-virtual {v0, p1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->replaceData(Ljava/util/Collection;)V

    .line 45
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_0

    .line 46
    iget-object p1, p0, Ldef/bkn;->dds:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    invoke-virtual {p1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->auv()V

    :cond_0
    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 67
    sget v0, Lcom/mimikko/schedule/c$l;->fragment_schedule_list:I

    return v0
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 0

    .line 38
    invoke-super {p0, p1}, Ldef/bfv;->onAttach(Landroid/content/Context;)V

    .line 39
    invoke-virtual {p0}, Ldef/bkn;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/mimikko/schedule/activity/ScheduleActivity;

    iput-object p1, p0, Ldef/bkn;->ddv:Lcom/mimikko/schedule/activity/ScheduleActivity;

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 52
    invoke-super {p0, p1}, Ldef/bfv;->onCreate(Landroid/os/Bundle;)V

    .line 53
    invoke-virtual {p0}, Ldef/bkn;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "index"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Ldef/bkn;->ddu:I

    .line 54
    invoke-virtual {p0}, Ldef/bkn;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/mimikko/schedule/activity/ScheduleActivity;

    iget v0, p0, Ldef/bkn;->ddu:I

    invoke-virtual {p1, p0, v0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->a(Lcom/mimikko/schedule/d$a;I)V

    .line 56
    iget p1, p0, Ldef/bkn;->ddu:I

    div-int/lit8 p1, p1, 0x7

    .line 57
    iget v0, p0, Ldef/bkn;->ddu:I

    rem-int/lit8 v0, v0, 0x7

    .line 58
    iget-object v1, p0, Ldef/bkn;->ddv:Lcom/mimikko/schedule/activity/ScheduleActivity;

    invoke-virtual {v1}, Lcom/mimikko/schedule/activity/ScheduleActivity;->awO()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/SparseArray;

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Calendar;

    .line 59
    new-instance v0, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    invoke-virtual {p0}, Ldef/bkn;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ldef/bkn;->dds:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    .line 60
    iget-object v0, p0, Ldef/bkn;->dds:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    iget-object v1, p0, Ldef/bkn;->ddt:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->addAll(Ljava/util/Collection;)V

    .line 61
    iget-object v0, p0, Ldef/bkn;->dds:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->fb(Z)V

    .line 62
    iget-object v0, p0, Ldef/bkn;->dds:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    invoke-virtual {v0, p1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->i(Ljava/util/Calendar;)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 93
    invoke-virtual {p0}, Ldef/bkn;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 94
    invoke-virtual {p0}, Ldef/bkn;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/mimikko/schedule/activity/ScheduleActivity;

    iget v1, p0, Ldef/bkn;->ddu:I

    invoke-virtual {v0, p0, v1}, Lcom/mimikko/schedule/activity/ScheduleActivity;->b(Lcom/mimikko/schedule/d$a;I)V

    .line 96
    :cond_0
    invoke-super {p0}, Ldef/bfv;->onDestroy()V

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

    .line 72
    invoke-super {p0, p1, p2}, Ldef/bfv;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 73
    sget p2, Lcom/mimikko/schedule/c$i;->fragment_schedule_rcv:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/RecyclerView;

    .line 74
    new-instance p2, Ldef/bgm;

    iget-object v0, p0, Ldef/bkn;->mContext:Landroid/content/Context;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    invoke-direct {p2, v0}, Ldef/bgm;-><init>(I)V

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 75
    new-instance p2, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-virtual {p0}, Ldef/bkn;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 76
    iget-object p2, p0, Ldef/bkn;->dds:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 77
    iget-object p1, p0, Ldef/bkn;->dds:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    new-instance p2, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/f;

    invoke-direct {p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/f;-><init>()V

    invoke-virtual {p1, p2}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->b(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;)V

    .line 78
    invoke-virtual {p0}, Ldef/bkn;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/mimikko/schedule/activity/ScheduleActivity;

    invoke-virtual {p1}, Lcom/mimikko/schedule/activity/ScheduleActivity;->aoW()V

    return-void
.end method

.method public setUserVisibleHint(Z)V
    .locals 0

    .line 83
    invoke-super {p0, p1}, Ldef/bfv;->setUserVisibleHint(Z)V

    if-nez p1, :cond_0

    .line 85
    iget-object p1, p0, Ldef/bkn;->dds:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    if-eqz p1, :cond_0

    .line 86
    iget-object p1, p0, Ldef/bkn;->dds:Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    invoke-virtual {p1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->Gc()V

    :cond_0
    return-void
.end method
