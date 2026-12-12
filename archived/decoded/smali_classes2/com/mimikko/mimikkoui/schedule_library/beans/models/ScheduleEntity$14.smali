.class final Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$14;
.super Ljava/lang/Object;
.source "ScheduleEntity.java"

# interfaces
.implements Lio/requery/proxy/p;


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
        "Lio/requery/proxy/p<",
        "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 238
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/lang/Integer;
    .locals 0

    .line 241
    invoke-static {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$1300(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 238
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$14;->get(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getInt(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)I
    .locals 0

    .line 251
    invoke-static {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$1300(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic getInt(Ljava/lang/Object;)I
    .locals 0

    .line 238
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$14;->getInt(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)I

    move-result p1

    return p1
.end method

.method public set(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Ljava/lang/Integer;)V
    .locals 0

    .line 246
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$1302(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;I)I

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 238
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$14;->set(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Ljava/lang/Integer;)V

    return-void
.end method

.method public setInt(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;I)V
    .locals 0

    .line 256
    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$1302(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;I)I

    return-void
.end method

.method public bridge synthetic setInt(Ljava/lang/Object;I)V
    .locals 0

    .line 238
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$14;->setInt(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;I)V

    return-void
.end method
