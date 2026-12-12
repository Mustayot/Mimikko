.class final Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$17;
.super Ljava/lang/Object;
.source "ScheduleEntity.java"

# interfaces
.implements Lio/requery/proxy/y;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/proxy/y<",
        "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
        "Lio/requery/proxy/PropertyState;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 344
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 347
    invoke-static {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$1600(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lio/requery/proxy/PropertyState;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 344
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$17;->get(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lio/requery/proxy/PropertyState;

    move-result-object p1

    return-object p1
.end method

.method public set(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lio/requery/proxy/PropertyState;)V
    .locals 0

    .line 352
    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$1602(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 344
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    check-cast p2, Lio/requery/proxy/PropertyState;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$17;->set(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lio/requery/proxy/PropertyState;)V

    return-void
.end method
