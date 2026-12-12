.class final Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$22;
.super Ljava/lang/Object;
.source "ScheduleEntity.java"

# interfaces
.implements Ldef/btu;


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
        "Ldef/btu<",
        "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 401
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;
    .locals 1

    .line 404
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;-><init>()V

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 1

    .line 401
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$22;->get()Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    move-result-object v0

    return-object v0
.end method
