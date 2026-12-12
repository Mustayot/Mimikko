.class Lcom/mimikko/schedule/activity/ScheduleActivity$2;
.super Ljava/lang/Object;
.source "ScheduleActivity.java"

# interfaces
.implements Lio/reactivex/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/schedule/activity/ScheduleActivity;->awL()V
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
.field final synthetic dcv:Lcom/mimikko/schedule/activity/ScheduleActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/schedule/activity/ScheduleActivity;)V
    .locals 0

    .line 221
    iput-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity$2;->dcv:Lcom/mimikko/schedule/activity/ScheduleActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V
    .locals 1

    .line 229
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 230
    iget-object v0, p0, Lcom/mimikko/schedule/activity/ScheduleActivity$2;->dcv:Lcom/mimikko/schedule/activity/ScheduleActivity;

    invoke-static {v0}, Lcom/mimikko/schedule/activity/ScheduleActivity;->b(Lcom/mimikko/schedule/activity/ScheduleActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public onComplete()V
    .locals 0

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 0

    return-void
.end method

.method public synthetic onNext(Ljava/lang/Object;)V
    .locals 0

    .line 221
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/activity/ScheduleActivity$2;->a(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V

    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .locals 0

    .line 224
    iget-object p1, p0, Lcom/mimikko/schedule/activity/ScheduleActivity$2;->dcv:Lcom/mimikko/schedule/activity/ScheduleActivity;

    invoke-static {p1}, Lcom/mimikko/schedule/activity/ScheduleActivity;->b(Lcom/mimikko/schedule/activity/ScheduleActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    return-void
.end method
