.class public Lcom/mimikko/mimikkoui/task/TaskEvent;
.super Ljava/lang/Object;
.source "TaskEvent.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Ljava/io/Serializable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/mimikkoui/task/TaskEvent;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public awardTask:Z

.field public isAutoGuide:Z

.field public isTiped:Z

.field public max:I

.field public missionId:Ljava/lang/String;

.field public path:Ljava/lang/String;

.field public progress:I

.field public taskId:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 59
    new-instance v0, Lcom/mimikko/mimikkoui/task/TaskEvent$1;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/task/TaskEvent$1;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/task/TaskEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->taskId:I

    .line 50
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->missionId:Ljava/lang/String;

    .line 51
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->progress:I

    .line 52
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->max:I

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->awardTask:Z

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->path:Ljava/lang/String;

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->isTiped:Z

    .line 56
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result p1

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    :cond_2
    iput-boolean v1, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->isAutoGuide:Z

    return-void
.end method

.method public constructor <init>(Lcom/mimikko/mimikkoui/task/TaskType;)V
    .locals 1

    const/4 v0, 0x0

    .line 40
    invoke-direct {p0, v0, p1}, Lcom/mimikko/mimikkoui/task/TaskEvent;-><init>(Ljava/lang/String;Lcom/mimikko/mimikkoui/task/TaskType;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/mimikko/mimikkoui/task/TaskType;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->missionId:Ljava/lang/String;

    .line 34
    iget p1, p2, Lcom/mimikko/mimikkoui/task/TaskType;->taskId:I

    iput p1, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->taskId:I

    .line 35
    iget-object p1, p2, Lcom/mimikko/mimikkoui/task/TaskType;->path:Ljava/lang/String;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->path:Ljava/lang/String;

    .line 36
    iget p1, p2, Lcom/mimikko/mimikkoui/task/TaskType;->maxStep:I

    iput p1, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->max:I

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 109
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 110
    :cond_1
    check-cast p1, Lcom/mimikko/mimikkoui/task/TaskEvent;

    .line 111
    iget v2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->taskId:I

    iget v3, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->taskId:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->progress:I

    iget v3, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->progress:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->max:I

    iget v3, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->max:I

    if-ne v2, v3, :cond_2

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->awardTask:Z

    iget-boolean v3, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->awardTask:Z

    if-ne v2, v3, :cond_2

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->isTiped:Z

    iget-boolean v3, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->isTiped:Z

    if-ne v2, v3, :cond_2

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->isAutoGuide:Z

    iget-boolean v3, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->isAutoGuide:Z

    if-ne v2, v3, :cond_2

    iget-object v2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->missionId:Ljava/lang/String;

    iget-object v3, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->missionId:Ljava/lang/String;

    .line 117
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->path:Ljava/lang/String;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/task/TaskEvent;->path:Ljava/lang/String;

    .line 118
    invoke-static {v2, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method public hashCode()I
    .locals 3

    const/16 v0, 0x8

    .line 123
    new-array v0, v0, [Ljava/lang/Object;

    iget v1, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->taskId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->missionId:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->progress:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget v1, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->max:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->awardTask:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->path:Ljava/lang/String;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->isTiped:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->isAutoGuide:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public isFinished()Z
    .locals 2

    .line 72
    iget v0, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->progress:I

    iget v1, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->max:I

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TaskEvent{taskId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->taskId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", missionId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->missionId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", progress="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->progress:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", max="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->max:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", awardTask="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->awardTask:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", path=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->path:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", isTiped="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->isTiped:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isAutoGuide="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->isAutoGuide:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 82
    iget p2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->taskId:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 83
    iget-object p2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->missionId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 84
    iget p2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->progress:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 85
    iget p2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->max:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 86
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->awardTask:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 87
    iget-object p2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->path:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 88
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->isTiped:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 89
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/task/TaskEvent;->isAutoGuide:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    return-void
.end method
