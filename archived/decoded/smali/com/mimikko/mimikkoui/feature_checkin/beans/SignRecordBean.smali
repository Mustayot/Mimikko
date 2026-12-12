.class public Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordBean;
.super Ljava/lang/Object;
.source "SignRecordBean.java"


# instance fields
.field private signTime:J
    .annotation runtime Ldef/zt;
        value = "signDate"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getSignTime()J
    .locals 2

    .line 15
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordBean;->signTime:J

    return-wide v0
.end method

.method public setSignTime(J)V
    .locals 0

    .line 19
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordBean;->signTime:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SignRecordBean{signTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordBean;->signTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
