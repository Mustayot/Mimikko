.class final Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$4;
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
        "Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;
    .locals 0

    .line 69
    invoke-static {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$300(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 66
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$4;->get(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    move-result-object p1

    return-object p1
.end method

.method public set(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;)V
    .locals 0

    .line 74
    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$302(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;)Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 66
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    check-cast p2, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$4;->set(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;)V

    return-void
.end method
