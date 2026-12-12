.class public Lcom/mimikko/servant/models/DumpAction;
.super Ljava/lang/Object;
.source "DumpAction.java"


# instance fields
.field public actionName:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "actionName"
    .end annotation
.end field

.field public categoryId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "categoryId"
    .end annotation
.end field

.field public doc:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "doc"
    .end annotation
.end field

.field public durMsec:I
    .annotation runtime Ldef/zt;
        value = "durMsec"
    .end annotation
.end field

.field public fadeInMsec:I
    .annotation runtime Ldef/zt;
        value = "fadeInMsec"
    .end annotation
.end field

.field public fadeOutMsec:I
    .annotation runtime Ldef/zt;
        value = "fadeOutMsec"
    .end annotation
.end field

.field public id:J
    .annotation runtime Ldef/zt;
        value = "id"
    .end annotation
.end field

.field public language:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "language"
    .end annotation
.end field

.field public level:I
    .annotation runtime Ldef/zt;
        value = "level"
    .end annotation
.end field

.field public lipsExist:Z
    .annotation runtime Ldef/zt;
        value = "lipsExist"
    .end annotation
.end field

.field public motionExist:Z
    .annotation runtime Ldef/zt;
        value = "motionExist"
    .end annotation
.end field

.field public motionPath:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "motionPath"
    .end annotation
.end field

.field public servantId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "servantId"
    .end annotation
.end field

.field public soundExist:Z
    .annotation runtime Ldef/zt;
        value = "soundExist"
    .end annotation
.end field

.field public soundPath:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "soundPath"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/mimikko/servant/models/ServantAction;)V
    .locals 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    invoke-virtual {p1}, Lcom/mimikko/servant/models/ServantAction;->getId()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/servant/models/DumpAction;->id:J

    .line 49
    invoke-virtual {p1}, Lcom/mimikko/servant/models/ServantAction;->getServantId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/models/DumpAction;->servantId:Ljava/lang/String;

    .line 50
    invoke-virtual {p1}, Lcom/mimikko/servant/models/ServantAction;->getCategoryId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/models/DumpAction;->categoryId:Ljava/lang/String;

    .line 51
    invoke-virtual {p1}, Lcom/mimikko/servant/models/ServantAction;->getDoc()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/models/DumpAction;->doc:Ljava/lang/String;

    .line 52
    invoke-virtual {p1}, Lcom/mimikko/servant/models/ServantAction;->getLanguage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/models/DumpAction;->language:Ljava/lang/String;

    .line 53
    invoke-virtual {p1}, Lcom/mimikko/servant/models/ServantAction;->getLevel()I

    move-result v0

    iput v0, p0, Lcom/mimikko/servant/models/DumpAction;->level:I

    .line 54
    invoke-virtual {p1}, Lcom/mimikko/servant/models/ServantAction;->getFadeInMsec()I

    move-result v0

    iput v0, p0, Lcom/mimikko/servant/models/DumpAction;->fadeInMsec:I

    .line 55
    invoke-virtual {p1}, Lcom/mimikko/servant/models/ServantAction;->getFadeOutMsec()I

    move-result v0

    iput v0, p0, Lcom/mimikko/servant/models/DumpAction;->fadeOutMsec:I

    .line 56
    invoke-virtual {p1}, Lcom/mimikko/servant/models/ServantAction;->getDurMsec()I

    move-result v0

    iput v0, p0, Lcom/mimikko/servant/models/DumpAction;->durMsec:I

    .line 57
    invoke-virtual {p1}, Lcom/mimikko/servant/models/ServantAction;->getSoundPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/models/DumpAction;->soundPath:Ljava/lang/String;

    .line 58
    invoke-virtual {p1}, Lcom/mimikko/servant/models/ServantAction;->getMotionPath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/models/DumpAction;->motionPath:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ServantAction{id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/mimikko/servant/models/DumpAction;->id:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", servantId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/models/DumpAction;->servantId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", categoryId=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/models/DumpAction;->categoryId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", actionName=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/models/DumpAction;->actionName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", doc=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/models/DumpAction;->doc:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", language=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/models/DumpAction;->language:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", level="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/servant/models/DumpAction;->level:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", fadeInMsec="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/servant/models/DumpAction;->fadeInMsec:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", fadeOutMsec="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/servant/models/DumpAction;->fadeOutMsec:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", durMsec="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/servant/models/DumpAction;->durMsec:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", soundPath=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/models/DumpAction;->soundPath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", motionPath=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/models/DumpAction;->motionPath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", soundExist="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/mimikko/servant/models/DumpAction;->soundExist:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", lipsExist="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/mimikko/servant/models/DumpAction;->lipsExist:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", motionExist="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/mimikko/servant/models/DumpAction;->motionExist:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
