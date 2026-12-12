.class public Lcom/mimikko/mimikkoui/information_feature/beans/NewsType;
.super Ljava/lang/Object;
.source "NewsType.java"


# instance fields
.field private creationDate:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "CreationDate"
    .end annotation
.end field

.field private newsTypeId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "NewsTypeId"
    .end annotation
.end field

.field private newsTypeName:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "NewsTypeName"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCreationDate()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsType;->creationDate:Ljava/lang/String;

    return-object v0
.end method

.method public getNewsTypeId()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsType;->newsTypeId:Ljava/lang/String;

    return-object v0
.end method

.method public getNewsTypeName()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsType;->newsTypeName:Ljava/lang/String;

    return-object v0
.end method

.method public setCreationDate(Ljava/lang/String;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsType;->creationDate:Ljava/lang/String;

    return-void
.end method

.method public setNewsTypeId(Ljava/lang/String;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsType;->newsTypeId:Ljava/lang/String;

    return-void
.end method

.method public setNewsTypeName(Ljava/lang/String;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/beans/NewsType;->newsTypeName:Ljava/lang/String;

    return-void
.end method
