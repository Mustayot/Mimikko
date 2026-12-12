.class public Lcom/mimikko/servant/beans/ServantProductData;
.super Ljava/lang/Object;
.source "ServantProductData.java"


# instance fields
.field private appearance:Lcom/mimikko/servant/beans/ServantAppearance;
    .annotation runtime Ldef/zt;
        value = "ServantAppearance"
    .end annotation
.end field

.field private id:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ServantPackId"
    .end annotation
.end field

.field private motionPackage:Lcom/mimikko/servant/beans/ServantMotionPackage;
    .annotation runtime Ldef/zt;
        value = "ServantMotionPackage"
    .end annotation
.end field

.field private resource:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ResourcePath"
    .end annotation
.end field

.field private servantId:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ServantId"
    .end annotation
.end field

.field private type:I
    .annotation runtime Ldef/zt;
        value = "ServantPackType"
    .end annotation
.end field

.field private voicePackage:Lcom/mimikko/servant/beans/ServantVoicePackage;
    .annotation runtime Ldef/zt;
        value = "ServantVoicePackage"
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
.method public getAppearance()Lcom/mimikko/servant/beans/ServantAppearance;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantProductData;->appearance:Lcom/mimikko/servant/beans/ServantAppearance;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantProductData;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getMotionPackage()Lcom/mimikko/servant/beans/ServantMotionPackage;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantProductData;->motionPackage:Lcom/mimikko/servant/beans/ServantMotionPackage;

    return-object v0
.end method

.method public getResource()Ljava/lang/String;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantProductData;->resource:Ljava/lang/String;

    return-object v0
.end method

.method public getServantId()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantProductData;->servantId:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .line 37
    iget v0, p0, Lcom/mimikko/servant/beans/ServantProductData;->type:I

    return v0
.end method

.method public getVoicePackage()Lcom/mimikko/servant/beans/ServantVoicePackage;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/mimikko/servant/beans/ServantProductData;->voicePackage:Lcom/mimikko/servant/beans/ServantVoicePackage;

    return-object v0
.end method

.method public setAppearance(Lcom/mimikko/servant/beans/ServantAppearance;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantProductData;->appearance:Lcom/mimikko/servant/beans/ServantAppearance;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantProductData;->id:Ljava/lang/String;

    return-void
.end method

.method public setMotionPackage(Lcom/mimikko/servant/beans/ServantMotionPackage;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantProductData;->motionPackage:Lcom/mimikko/servant/beans/ServantMotionPackage;

    return-void
.end method

.method public setResource(Ljava/lang/String;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantProductData;->resource:Ljava/lang/String;

    return-void
.end method

.method public setServantId(Ljava/lang/String;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantProductData;->servantId:Ljava/lang/String;

    return-void
.end method

.method public setType(I)V
    .locals 0

    .line 41
    iput p1, p0, Lcom/mimikko/servant/beans/ServantProductData;->type:I

    return-void
.end method

.method public setVoicePackage(Lcom/mimikko/servant/beans/ServantVoicePackage;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/mimikko/servant/beans/ServantProductData;->voicePackage:Lcom/mimikko/servant/beans/ServantVoicePackage;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ServantProductData{id=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/beans/ServantProductData;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", type="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/servant/beans/ServantProductData;->type:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", servantId=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantProductData;->servantId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", appearance="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantProductData;->appearance:Lcom/mimikko/servant/beans/ServantAppearance;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", motionPackage="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantProductData;->motionPackage:Lcom/mimikko/servant/beans/ServantMotionPackage;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", voicePackage="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantProductData;->voicePackage:Lcom/mimikko/servant/beans/ServantVoicePackage;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", resource=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/ServantProductData;->resource:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
