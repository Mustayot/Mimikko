.class final Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$20;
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
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 364
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 364
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$20;->get(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public get(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/lang/String;
    .locals 0

    .line 367
    invoke-static {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$1900(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public set(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Ljava/lang/String;)V
    .locals 0

    .line 372
    invoke-static {p1, p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$1902(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public bridge synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 364
    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$20;->set(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;Ljava/lang/String;)V

    return-void
.end method
