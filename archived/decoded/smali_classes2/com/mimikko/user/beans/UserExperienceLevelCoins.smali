.class public Lcom/mimikko/user/beans/UserExperienceLevelCoins;
.super Ljava/lang/Object;
.source "UserExperienceLevelCoins.java"


# instance fields
.field private userCoins:I
    .annotation runtime Ldef/zt;
        value = "coins"
    .end annotation
.end field

.field private userExperience:I
    .annotation runtime Ldef/zt;
        value = "experience"
    .end annotation
.end field

.field private userLevel:I
    .annotation runtime Ldef/zt;
        value = "levels"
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
.method public getUserCoins()I
    .locals 1

    .line 26
    iget v0, p0, Lcom/mimikko/user/beans/UserExperienceLevelCoins;->userCoins:I

    return v0
.end method

.method public getUserExperience()I
    .locals 1

    .line 18
    iget v0, p0, Lcom/mimikko/user/beans/UserExperienceLevelCoins;->userExperience:I

    return v0
.end method

.method public getUserLevel()I
    .locals 1

    .line 22
    iget v0, p0, Lcom/mimikko/user/beans/UserExperienceLevelCoins;->userLevel:I

    return v0
.end method
