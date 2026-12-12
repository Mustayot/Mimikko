.class public Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;
.super Ljava/lang/Object;
.source "WeekSignStatus.java"


# instance fields
.field private continuousSignDays:I
    .annotation runtime Ldef/zt;
        value = "continuousSignDays"
    .end annotation
.end field

.field private guidid:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "guidid"
    .end annotation
.end field

.field private reward:I
    .annotation runtime Ldef/zt;
        value = "reward"
    .end annotation
.end field

.field private signDate:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "signDate"
    .end annotation
.end field

.field private userid:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "userid"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getContinuousSignDays()I
    .locals 1

    .line 40
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;->continuousSignDays:I

    return v0
.end method

.method public getGuidid()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;->guidid:Ljava/lang/String;

    return-object v0
.end method

.method public getReward()I
    .locals 1

    .line 56
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;->reward:I

    return v0
.end method

.method public getSignDate()Ljava/lang/String;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;->signDate:Ljava/lang/String;

    return-object v0
.end method

.method public getUserid()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;->userid:Ljava/lang/String;

    return-object v0
.end method

.method public setContinuousSignDays(I)V
    .locals 0

    .line 44
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;->continuousSignDays:I

    return-void
.end method

.method public setGuidid(Ljava/lang/String;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;->guidid:Ljava/lang/String;

    return-void
.end method

.method public setReward(I)V
    .locals 0

    .line 60
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;->reward:I

    return-void
.end method

.method public setSignDate(Ljava/lang/String;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;->signDate:Ljava/lang/String;

    return-void
.end method

.method public setUserid(Ljava/lang/String;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;->userid:Ljava/lang/String;

    return-void
.end method
