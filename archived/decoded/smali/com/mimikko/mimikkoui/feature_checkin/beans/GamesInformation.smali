.class public Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;
.super Ljava/lang/Object;
.source "GamesInformation.java"


# instance fields
.field private changeDate:Ljava/util/Date;
    .annotation runtime Ldef/zt;
        value = "ChangeDate"
    .end annotation
.end field

.field private creationDate:Ljava/util/Date;
    .annotation runtime Ldef/zt;
        value = "CreationDate"
    .end annotation
.end field

.field private description:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Description"
    .end annotation
.end field

.field private editor:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Editor"
    .end annotation
.end field

.field private gameId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "GameId"
    .end annotation
.end field

.field private gameName:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "GameName"
    .end annotation
.end field

.field private platform:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Platform"
    .end annotation
.end field

.field private saleDate:Ljava/util/Date;
    .annotation runtime Ldef/zt;
        value = "SaleDate"
    .end annotation
.end field

.field private url:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Url"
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
.method public getChangeDate()Ljava/util/Date;
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->changeDate:Ljava/util/Date;

    return-object v0
.end method

.method public getCreationDate()Ljava/util/Date;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->creationDate:Ljava/util/Date;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getEditor()Ljava/lang/String;
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->editor:Ljava/lang/String;

    return-object v0
.end method

.method public getGameId()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->gameId:Ljava/lang/String;

    return-object v0
.end method

.method public getGameName()Ljava/lang/String;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->gameName:Ljava/lang/String;

    return-object v0
.end method

.method public getPlatform()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->platform:Ljava/lang/String;

    return-object v0
.end method

.method public getSaleDate()Ljava/util/Date;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->saleDate:Ljava/util/Date;

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->url:Ljava/lang/String;

    return-object v0
.end method

.method public setChangeDate(Ljava/util/Date;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->changeDate:Ljava/util/Date;

    return-void
.end method

.method public setCreationDate(Ljava/util/Date;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->creationDate:Ljava/util/Date;

    return-void
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->description:Ljava/lang/String;

    return-void
.end method

.method public setEditor(Ljava/lang/String;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->editor:Ljava/lang/String;

    return-void
.end method

.method public setGameId(Ljava/lang/String;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->gameId:Ljava/lang/String;

    return-void
.end method

.method public setGameName(Ljava/lang/String;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->gameName:Ljava/lang/String;

    return-void
.end method

.method public setPlatform(Ljava/lang/String;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->platform:Ljava/lang/String;

    return-void
.end method

.method public setSaleDate(Ljava/util/Date;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->saleDate:Ljava/util/Date;

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->url:Ljava/lang/String;

    return-void
.end method
