.class public Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;
.super Ljava/lang/Object;
.source "SignRecordWrapper.java"


# instance fields
.field private endTime:J
    .annotation runtime Ldef/zt;
        value = "endTime"
    .end annotation
.end field

.field private reigstTime:J
    .annotation runtime Ldef/zt;
        value = "registrationDate"
    .end annotation
.end field

.field private signRecords:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordBean;",
            ">;"
        }
    .end annotation

    .annotation runtime Ldef/zt;
        value = "signLogs"
    .end annotation
.end field

.field private startTime:J
    .annotation runtime Ldef/zt;
        value = "startTime"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getEndTime()J
    .locals 2

    .line 34
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->endTime:J

    return-wide v0
.end method

.method public getReigstTime()J
    .locals 2

    .line 50
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->reigstTime:J

    return-wide v0
.end method

.method public getSignRecords()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordBean;",
            ">;"
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->signRecords:Ljava/util/List;

    return-object v0
.end method

.method public getStartTime()J
    .locals 2

    .line 26
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->startTime:J

    return-wide v0
.end method

.method public setEndTime(J)V
    .locals 0

    .line 38
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->endTime:J

    return-void
.end method

.method public setReigstTime(J)V
    .locals 0

    .line 54
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->reigstTime:J

    return-void
.end method

.method public setSignRecords(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordBean;",
            ">;)V"
        }
    .end annotation

    .line 46
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->signRecords:Ljava/util/List;

    return-void
.end method

.method public setStartTime(J)V
    .locals 0

    .line 30
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->startTime:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SignRecordWrapper{startTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->startTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", endTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->endTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", signRecords="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->signRecords:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
