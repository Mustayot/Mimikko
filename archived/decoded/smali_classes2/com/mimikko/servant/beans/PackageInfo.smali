.class public Lcom/mimikko/servant/beans/PackageInfo;
.super Ljava/lang/Object;
.source "PackageInfo.java"


# instance fields
.field private id:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "ServantPackId"
    .end annotation
.end field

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

.field private verify:Lcom/mimikko/servant/beans/PackageVerify;
    .annotation runtime Ldef/zt;
        value = "FileNameAndMD5"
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
.method public getId()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/mimikko/servant/beans/PackageInfo;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getLanguage()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/mimikko/servant/beans/PackageInfo;->language:Ljava/lang/String;

    return-object v0
.end method

.method public getLevel()I
    .locals 1

    .line 39
    iget v0, p0, Lcom/mimikko/servant/beans/PackageInfo;->level:I

    return v0
.end method

.method public getVerify()Lcom/mimikko/servant/beans/PackageVerify;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/mimikko/servant/beans/PackageInfo;->verify:Lcom/mimikko/servant/beans/PackageVerify;

    return-object v0
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/mimikko/servant/beans/PackageInfo;->id:Ljava/lang/String;

    return-void
.end method

.method public setLanguage(Ljava/lang/String;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/mimikko/servant/beans/PackageInfo;->language:Ljava/lang/String;

    return-void
.end method

.method public setLevel(I)V
    .locals 0

    .line 43
    iput p1, p0, Lcom/mimikko/servant/beans/PackageInfo;->level:I

    return-void
.end method

.method public setVerify(Lcom/mimikko/servant/beans/PackageVerify;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/mimikko/servant/beans/PackageInfo;->verify:Lcom/mimikko/servant/beans/PackageVerify;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PackageInfo{id=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/beans/PackageInfo;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", language=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/PackageInfo;->language:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", level="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/servant/beans/PackageInfo;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", verify="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/beans/PackageInfo;->verify:Lcom/mimikko/servant/beans/PackageVerify;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
