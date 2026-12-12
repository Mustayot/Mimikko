.class public Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;
.super Ljava/lang/Object;
.source "AlarmBundle.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field customAudio:Ljava/lang/String;

.field doc:Ljava/lang/String;

.field private isVibrate:Z

.field mRingType:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

.field scheduleId:J

.field type:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 45
    new-instance v0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle$1;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle$1;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->scheduleId:J

    .line 38
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->valueOf(Ljava/lang/String;)Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->type:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 39
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->doc:Ljava/lang/String;

    .line 40
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->valueOf(Ljava/lang/String;)Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->mRingType:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    .line 41
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->customAudio:Ljava/lang/String;

    .line 42
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->isVibrate:Z

    return-void
.end method

.method public constructor <init>(Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)V
    .locals 2

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getId()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->scheduleId:J

    .line 28
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->type:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 29
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getDoc()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->doc:Ljava/lang/String;

    .line 30
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getRingType()Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->mRingType:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    .line 31
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->getCustomAudio()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->customAudio:Ljava/lang/String;

    .line 32
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->isVibrate()Z

    move-result p1

    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->isVibrate:Z

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getCustomAudio()Ljava/lang/String;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->customAudio:Ljava/lang/String;

    return-object v0
.end method

.method public getDoc()Ljava/lang/String;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->doc:Ljava/lang/String;

    return-object v0
.end method

.method public getRingType()Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->mRingType:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    return-object v0
.end method

.method public getScheduleId()J
    .locals 2

    .line 58
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->scheduleId:J

    return-wide v0
.end method

.method public getType()Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->type:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    return-object v0
.end method

.method public isVibrate()Z
    .locals 1

    .line 113
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->isVibrate:Z

    return v0
.end method

.method public setCustomAudio(Ljava/lang/String;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->customAudio:Ljava/lang/String;

    return-void
.end method

.method public setDoc(Ljava/lang/String;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->doc:Ljava/lang/String;

    return-void
.end method

.method public setRingType(Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->mRingType:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    return-void
.end method

.method public setScheduleId(Ljava/lang/Long;)V
    .locals 2

    .line 62
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->scheduleId:J

    return-void
.end method

.method public setType(Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->type:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    return-void
.end method

.method public setVibrate(Z)V
    .locals 0

    .line 117
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->isVibrate:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AlarmBundle{scheduleId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->scheduleId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->type:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", doc=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->doc:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", mRingType="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->mRingType:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", customAudio=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->customAudio:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", isVibrate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->isVibrate:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 104
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->scheduleId:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 105
    iget-object p2, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->type:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->name()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 106
    iget-object p2, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->doc:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 107
    iget-object p2, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->mRingType:Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/schedule_library/enums/RingType;->name()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 108
    iget-object p2, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->customAudio:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 109
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/schedule_library/strucs/AlarmBundle;->isVibrate:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    return-void
.end method
