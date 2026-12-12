.class final Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$18;
.super Ljava/lang/Object;
.source "ScheduleEntity.java"

# interfaces
.implements Lio/requery/proxy/a;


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
        "Lio/requery/proxy/a<",
        "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 322
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/lang/Boolean;
    .locals 0

    .line 325
    invoke-static {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$1700(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 322
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$18;->get(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getBoolean(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z
    .locals 0

    .line 335
    invoke-static {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$1700(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic getBoolean(Ljava/lang/Object;)Z
    .locals 0

    .line 322
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$18;->getBoolean(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z

    move-result p1

    return p1
.end method

.method public set(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Ljava/lang/Boolean;)V
    .locals 0

    .line 330
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$1702(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Z)Z

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 322
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$18;->set(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Ljava/lang/Boolean;)V

    return-void
.end method

.method public setBoolean(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Z)V
    .locals 0

    .line 340
    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$1702(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Z)Z

    return-void
.end method

.method public bridge synthetic setBoolean(Ljava/lang/Object;Z)V
    .locals 0

    .line 322
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$18;->setBoolean(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Z)V

    return-void
.end method
