.class public Lcom/mimikko/mimikkoui/feature_checkin/beans/ServantSignStatus;
.super Ljava/lang/Object;
.source "ServantSignStatus.java"


# instance fields
.field private continuousSignDays:I
    .annotation runtime Ldef/zt;
        value = "ContinuousSignDays"
    .end annotation
.end field

.field private isSign:Z
    .annotation runtime Ldef/zt;
        value = "IsSign"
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

    .line 33
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/ServantSignStatus;->continuousSignDays:I

    return v0
.end method

.method public isSign()Z
    .locals 1

    .line 25
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/ServantSignStatus;->isSign:Z

    return v0
.end method

.method public setContinuousSignDays(I)V
    .locals 0

    .line 21
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/ServantSignStatus;->continuousSignDays:I

    return-void
.end method

.method public setSign(Z)V
    .locals 0

    .line 29
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/ServantSignStatus;->isSign:Z

    return-void
.end method
