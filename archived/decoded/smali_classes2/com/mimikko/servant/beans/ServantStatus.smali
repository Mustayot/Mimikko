.class public Lcom/mimikko/servant/beans/ServantStatus;
.super Ljava/lang/Object;
.source "ServantStatus.java"


# instance fields
.field private lastRewardDate:Ljava/util/Date;

.field private lastShareDate:Ljava/util/Date;

.field private lastSignDate:Ljava/util/Date;

.field private level:I

.field private love:J

.field private signCount:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getLastRewardDate()Ljava/util/Date;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantStatus;->lastRewardDate:Ljava/util/Date;

    return-object v0
.end method

.method public getLastShareDate()Ljava/util/Date;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantStatus;->lastShareDate:Ljava/util/Date;

    return-object v0
.end method

.method public getLastSignDate()Ljava/util/Date;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantStatus;->lastSignDate:Ljava/util/Date;

    return-object v0
.end method

.method public getLevel()I
    .locals 1

    .line 30
    iget v0, p0, Lcom/mimikko/servant/beans/ServantStatus;->level:I

    return v0
.end method

.method public getLove()J
    .locals 2

    .line 22
    iget-wide v0, p0, Lcom/mimikko/servant/beans/ServantStatus;->love:J

    return-wide v0
.end method

.method public getSignCount()I
    .locals 1

    .line 62
    iget v0, p0, Lcom/mimikko/servant/beans/ServantStatus;->signCount:I

    return v0
.end method

.method public setLastRewardDate(Ljava/util/Date;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantStatus;->lastRewardDate:Ljava/util/Date;

    return-void
.end method

.method public setLastShareDate(Ljava/util/Date;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantStatus;->lastShareDate:Ljava/util/Date;

    return-void
.end method

.method public setLastSignDate(Ljava/util/Date;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantStatus;->lastSignDate:Ljava/util/Date;

    return-void
.end method

.method public setLevel(I)V
    .locals 0

    .line 34
    iput p1, p0, Lcom/mimikko/servant/beans/ServantStatus;->level:I

    return-void
.end method

.method public setLove(J)V
    .locals 0

    .line 26
    iput-wide p1, p0, Lcom/mimikko/servant/beans/ServantStatus;->love:J

    return-void
.end method

.method public setSignCount(I)V
    .locals 0

    .line 66
    iput p1, p0, Lcom/mimikko/servant/beans/ServantStatus;->signCount:I

    return-void
.end method
