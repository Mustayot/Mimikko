.class public Lcom/mimikko/servant/beans/VerifyAppearanceResponse;
.super Ljava/lang/Object;
.source "VerifyAppearanceResponse.java"


# instance fields
.field md5Value:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "md5"
    .end annotation
.end field

.field path:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "path"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getMd5Value()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/mimikko/servant/beans/VerifyAppearanceResponse;->md5Value:Ljava/lang/String;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/mimikko/servant/beans/VerifyAppearanceResponse;->path:Ljava/lang/String;

    return-object v0
.end method

.method public setMd5Value(Ljava/lang/String;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/mimikko/servant/beans/VerifyAppearanceResponse;->md5Value:Ljava/lang/String;

    return-void
.end method

.method public setPath(Ljava/lang/String;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mimikko/servant/beans/VerifyAppearanceResponse;->path:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "VerifyAppearanceResponse{path=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/servant/beans/VerifyAppearanceResponse;->path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", md5Value=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/servant/beans/VerifyAppearanceResponse;->md5Value:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
