.class public Lcom/mimikko/servant/models/DumpServant;
.super Ljava/lang/Object;
.source "DumpServant.java"


# instance fields
.field public cover:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "cover"
    .end annotation
.end field

.field public id:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "id"
    .end annotation
.end field

.field public language:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "language"
    .end annotation
.end field

.field public maxLevel:I
    .annotation runtime Ldef/zt;
        value = "maxLevel"
    .end annotation
.end field

.field public name:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "name"
    .end annotation
.end field

.field public viewMatrix:Lcom/mimikko/servant/beans/ViewMatrix;
    .annotation runtime Ldef/zt;
        value = "viewMatrix"
    .end annotation
.end field

.field public viewMatrix1:Lcom/mimikko/servant/beans/ViewMatrix;
    .annotation runtime Ldef/zt;
        value = "viewMatrix1"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/mimikko/servant/models/Servant;)V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    invoke-interface {p1}, Lcom/mimikko/servant/models/Servant;->getId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/models/DumpServant;->id:Ljava/lang/String;

    .line 33
    invoke-interface {p1}, Lcom/mimikko/servant/models/Servant;->getCover()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/models/DumpServant;->cover:Ljava/lang/String;

    .line 34
    invoke-interface {p1}, Lcom/mimikko/servant/models/Servant;->getMaxLevel()I

    move-result v0

    iput v0, p0, Lcom/mimikko/servant/models/DumpServant;->maxLevel:I

    .line 35
    invoke-interface {p1}, Lcom/mimikko/servant/models/Servant;->getLanguage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/models/DumpServant;->language:Ljava/lang/String;

    .line 36
    invoke-interface {p1}, Lcom/mimikko/servant/models/Servant;->getViewMatrix()Lcom/mimikko/servant/beans/ViewMatrix;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/models/DumpServant;->viewMatrix:Lcom/mimikko/servant/beans/ViewMatrix;

    .line 37
    invoke-interface {p1}, Lcom/mimikko/servant/models/Servant;->getViewMatrix1()Lcom/mimikko/servant/beans/ViewMatrix;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/models/DumpServant;->viewMatrix1:Lcom/mimikko/servant/beans/ViewMatrix;

    return-void
.end method
