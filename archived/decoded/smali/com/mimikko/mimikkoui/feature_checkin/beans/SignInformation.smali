.class public Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;
.super Ljava/lang/Object;
.source "SignInformation.java"


# instance fields
.field private coins:I
    .annotation runtime Ldef/zt;
        value = "GetCoin"
    .end annotation
.end field

.field private date:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "date"
    .end annotation
.end field

.field private description:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Description"
    .end annotation
.end field

.field private exp:I
    .annotation runtime Ldef/zt;
        value = "GetExp"
    .end annotation
.end field

.field private name:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Name"
    .end annotation
.end field

.field private pictureUrl:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "PictureUrl"
    .end annotation
.end field

.field private reward:I
    .annotation runtime Ldef/zt;
        value = "Reward"
    .end annotation
.end field

.field private signTime:J
    .annotation runtime Ldef/zt;
        value = "signTime"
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
.method public getCoins()I
    .locals 1

    .line 71
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->coins:I

    return v0
.end method

.method public getDate()Ljava/lang/String;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->date:Ljava/lang/String;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getExp()I
    .locals 1

    .line 79
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->exp:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPictureUrl()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->pictureUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getReward()I
    .locals 1

    .line 31
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->reward:I

    return v0
.end method

.method public getSignTime()J
    .locals 2

    .line 87
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->signTime:J

    return-wide v0
.end method

.method public setCoins(I)V
    .locals 0

    .line 75
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->coins:I

    return-void
.end method

.method public setDate(Ljava/lang/String;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->date:Ljava/lang/String;

    return-void
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->description:Ljava/lang/String;

    return-void
.end method

.method public setExp(I)V
    .locals 0

    .line 83
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->exp:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->name:Ljava/lang/String;

    return-void
.end method

.method public setPictureUrl(Ljava/lang/String;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->pictureUrl:Ljava/lang/String;

    return-void
.end method

.method public setReward(I)V
    .locals 0

    .line 35
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->reward:I

    return-void
.end method

.method public setSignTime(J)V
    .locals 0

    .line 91
    iput-wide p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->signTime:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SignInformation{reward="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->reward:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", description=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->description:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", pictureUrl=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->pictureUrl:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", name=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", date=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->date:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", coins="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->coins:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", exp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->exp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", signTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignInformation;->signTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
