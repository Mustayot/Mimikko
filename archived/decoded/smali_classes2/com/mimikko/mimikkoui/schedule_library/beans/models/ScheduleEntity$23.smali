.class final Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$23;
.super Ljava/lang/Object;
.source "ScheduleEntity.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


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
        "Landroid/os/Parcelable$Creator<",
        "Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 425
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;
    .locals 1

    .line 428
    invoke-static {}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->access$2100()Ldef/bor;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bor;->M(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    return-object p1
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 425
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$23;->createFromParcel(Landroid/os/Parcel;)Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;
    .locals 0

    .line 433
    new-array p1, p1, [Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 425
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity$23;->newArray(I)[Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    move-result-object p1

    return-object p1
.end method
