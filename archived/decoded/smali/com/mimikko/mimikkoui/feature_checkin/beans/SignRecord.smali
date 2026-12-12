.class public Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;
.super Ljava/lang/Object;
.source "SignRecord.java"


# static fields
.field public static final SIGN_STATUS_FAIL:I = 0x3

.field public static final SIGN_STATUS_NOT:I = 0x1

.field public static final SIGN_STATUS_SUCCESS:I = 0x2


# instance fields
.field private signDate:Ljava/lang/String;

.field private signStatus:I

.field private signTime:Ljava/lang/String;

.field private signTimeLong:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(JI)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->signTimeLong:J

    .line 25
    iput p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->signStatus:I

    return-void
.end method


# virtual methods
.method public getSignDate()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->signDate:Ljava/lang/String;

    return-object v0
.end method

.method public getSignStatus()I
    .locals 1

    .line 54
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->signStatus:I

    return v0
.end method

.method public getSignTime()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->signTime:Ljava/lang/String;

    return-object v0
.end method

.method public getSignTimeLong()J
    .locals 2

    .line 30
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->signTimeLong:J

    return-wide v0
.end method

.method public isNotSignIn()Z
    .locals 2

    .line 62
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->signStatus:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isSignInFail()Z
    .locals 2

    .line 70
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->signStatus:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isSignInSuccess()Z
    .locals 2

    .line 66
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->signStatus:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setSignDate(Ljava/lang/String;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->signDate:Ljava/lang/String;

    return-void
.end method

.method public setSignStatus(I)V
    .locals 0

    .line 58
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->signStatus:I

    return-void
.end method

.method public setSignTime(Ljava/lang/String;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->signTime:Ljava/lang/String;

    return-void
.end method

.method public setSignTimeLong(J)V
    .locals 0

    .line 34
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->signTimeLong:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 77
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SignRecord{signTimeLong="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->signTimeLong:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", signDate=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->signDate:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", signTime=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->signTime:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", signStatus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->signStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
