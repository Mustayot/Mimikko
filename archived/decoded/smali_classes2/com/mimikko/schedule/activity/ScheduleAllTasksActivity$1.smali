.class Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity$1;
.super Ljava/lang/Object;
.source "ScheduleAllTasksActivity.java"

# interfaces
.implements Lio/reactivex/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->aer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/Observer<",
        "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dcy:Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity$1;->dcy:Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V
    .locals 1

    .line 115
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 116
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity$1;->dcy:Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;

    invoke-static {v0}, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->a(Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public onComplete()V
    .locals 2

    .line 127
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity$1;->dcy:Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;

    invoke-static {v0}, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->b(Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;)Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity$1;->dcy:Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;

    invoke-static {v1}, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->a(Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->replaceData(Ljava/util/Collection;)V

    .line 128
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity$1;->dcy:Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;

    invoke-static {v0}, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->a(Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 129
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity$1;->dcy:Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;

    invoke-static {v0}, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->b(Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;)Lcom/mimikko/schedule/adapters/ScheduleListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/schedule/adapters/ScheduleListAdapter;->auv()V

    :cond_0
    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 2

    const-string v0, "ScheduleAllTasksActivit"

    const-string v1, " loadData onError "

    .line 122
    invoke-static {v0, v1, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public synthetic onNext(Ljava/lang/Object;)V
    .locals 0

    .line 107
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity$1;->a(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V

    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .locals 0

    .line 110
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity$1;->dcy:Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;

    invoke-static {p1}, Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;->a(Lcom/mimikko/schedule/activity/ScheduleAllTasksActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    return-void
.end method
