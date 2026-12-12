.class public Lcom/mimikko/user/beans/ResignTimesViewInfo;
.super Ljava/lang/Object;
.source "ResignTimesViewInfo.java"


# instance fields
.field private canResignTimes:I
    .annotation runtime Ldef/zt;
        value = "CanResignTimes"
    .end annotation
.end field

.field private expireTime:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ExpireTime"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCanResignTimes()I
    .locals 1

    .line 26
    iget v0, p0, Lcom/mimikko/user/beans/ResignTimesViewInfo;->canResignTimes:I

    return v0
.end method

.method public getExpireTime()Ljava/lang/String;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/mimikko/user/beans/ResignTimesViewInfo;->expireTime:Ljava/lang/String;

    return-object v0
.end method

.method public setCanResignTimes(I)V
    .locals 0

    .line 30
    iput p1, p0, Lcom/mimikko/user/beans/ResignTimesViewInfo;->canResignTimes:I

    return-void
.end method

.method public setExpireTime(Ljava/lang/String;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/mimikko/user/beans/ResignTimesViewInfo;->expireTime:Ljava/lang/String;

    return-void
.end method
