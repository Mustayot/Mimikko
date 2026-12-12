.class final Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$6;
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
        "Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;
    .locals 0

    .line 102
    invoke-static {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$500(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 99
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$6;->get(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object p1

    return-object p1
.end method

.method public set(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;)V
    .locals 0

    .line 107
    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$502(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;)Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 99
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    check-cast p2, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$6;->set(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;)V

    return-void
.end method
