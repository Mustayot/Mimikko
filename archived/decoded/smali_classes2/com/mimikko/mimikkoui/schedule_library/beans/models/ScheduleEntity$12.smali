.class final Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$12;
.super Ljava/lang/Object;
.source "ScheduleEntity.java"

# interfaces
.implements Lio/requery/proxy/q;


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
        "Lio/requery/proxy/q<",
        "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/lang/Long;
    .locals 2

    .line 199
    invoke-static {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$1100(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 196
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$12;->get(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public getLong(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)J
    .locals 2

    .line 209
    invoke-static {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$1100(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic getLong(Ljava/lang/Object;)J
    .locals 2

    .line 196
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$12;->getLong(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)J

    move-result-wide v0

    return-wide v0
.end method

.method public set(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Ljava/lang/Long;)V
    .locals 2

    .line 204
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$1102(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;J)J

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 196
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$12;->set(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Ljava/lang/Long;)V

    return-void
.end method

.method public setLong(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;J)V
    .locals 0

    .line 214
    invoke-static {p1, p2, p3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$1102(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;J)J

    return-void
.end method

.method public bridge synthetic setLong(Ljava/lang/Object;J)V
    .locals 0

    .line 196
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$12;->setLong(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;J)V

    return-void
.end method
