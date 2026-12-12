.class public Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;
.super Ljava/lang/Object;
.source "RelenishDataBean.java"


# instance fields
.field private isReplenishDate:Z
    .annotation runtime Ldef/zt;
        value = "isReplenishDate"
    .end annotation
.end field

.field private isSign:Z
    .annotation runtime Ldef/zt;
        value = "isSign"
    .end annotation
.end field

.field private signDate:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "signDate"
    .end annotation
.end field

.field private signDay:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "signDay"
    .end annotation
.end field

.field private signWeek:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "signWeek"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->isSign:Z

    .line 19
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->isReplenishDate:Z

    return-void
.end method


# virtual methods
.method public getSignDate()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->signDate:Ljava/lang/String;

    return-object v0
.end method

.method public getSignDay()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->signDay:Ljava/lang/String;

    return-object v0
.end method

.method public getSignWeek()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->signWeek:Ljava/lang/String;

    return-object v0
.end method

.method public isReplenishDate()Z
    .locals 1

    .line 47
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->isReplenishDate:Z

    return v0
.end method

.method public isSign()Z
    .locals 1

    .line 39
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->isSign:Z

    return v0
.end method

.method public setReplenishDate(Z)V
    .locals 0

    .line 51
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->isReplenishDate:Z

    return-void
.end method

.method public setSign(Z)V
    .locals 0

    .line 43
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->isSign:Z

    return-void
.end method

.method public setSignDate(Ljava/lang/String;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->signDate:Ljava/lang/String;

    return-void
.end method

.method public setSignDay(Ljava/lang/String;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->signDay:Ljava/lang/String;

    return-void
.end method

.method public setSignWeek(Ljava/lang/String;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->signWeek:Ljava/lang/String;

    return-void
.end method
