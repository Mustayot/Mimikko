.class public Lcom/mimikko/servant/beans/ServantVoicePackageItem;
.super Ljava/lang/Object;
.source "ServantVoicePackageItem.java"


# instance fields
.field private language:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Language"
    .end annotation
.end field

.field private level:I
    .annotation runtime Ldef/zt;
        value = "Level"
    .end annotation
.end field

.field private salutation:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "Salutation"
    .end annotation
.end field

.field private servantVoicePackageId:Ljava/lang/Object;
    .annotation runtime Ldef/zt;
        value = "ServantVoicePackageId"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getLanguage()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantVoicePackageItem;->language:Ljava/lang/String;

    return-object v0
.end method

.method public getLevel()I
    .locals 1

    .line 35
    iget v0, p0, Lcom/mimikko/servant/beans/ServantVoicePackageItem;->level:I

    return v0
.end method

.method public getSalutation()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantVoicePackageItem;->salutation:Ljava/lang/String;

    return-object v0
.end method

.method public getServantVoicePackageId()Ljava/lang/Object;
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantVoicePackageItem;->servantVoicePackageId:Ljava/lang/Object;

    return-object v0
.end method

.method public setLanguage(Ljava/lang/String;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantVoicePackageItem;->language:Ljava/lang/String;

    return-void
.end method

.method public setLevel(I)V
    .locals 0

    .line 39
    iput p1, p0, Lcom/mimikko/servant/beans/ServantVoicePackageItem;->level:I

    return-void
.end method

.method public setSalutation(Ljava/lang/String;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantVoicePackageItem;->salutation:Ljava/lang/String;

    return-void
.end method

.method public setServantVoicePackageId(Ljava/lang/Object;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantVoicePackageItem;->servantVoicePackageId:Ljava/lang/Object;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 52
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ServantVoicePackageItem{servantVoicePackageId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/beans/ServantVoicePackageItem;->servantVoicePackageId:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", language=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/beans/ServantVoicePackageItem;->language:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", level="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/servant/beans/ServantVoicePackageItem;->level:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", salutation=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantVoicePackageItem;->salutation:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
