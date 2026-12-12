.class public Lcom/mimikko/common/bean/a;
.super Ljava/lang/Object;
.source "BanInfo.java"


# instance fields
.field private bHG:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "source"
    .end annotation
.end field

.field private bHH:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "playtime"
    .end annotation
.end field

.field private bHI:Z
    .annotation runtime Ldef/zt;
        value = "isSubscribable"
    .end annotation
.end field

.field private bHJ:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "episode"
    .end annotation
.end field

.field private bHK:Z

.field private bHL:Z

.field private cover:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "cover"
    .end annotation
.end field

.field private description:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "description"
    .end annotation
.end field

.field private id:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "id"
    .end annotation
.end field

.field private status:I
    .annotation runtime Ldef/zt;
        value = "status"
    .end annotation
.end field

.field private title:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "title"
    .end annotation
.end field

.field private url:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "url"
    .end annotation
.end field

.field private weekday:I
    .annotation runtime Ldef/zt;
        value = "weekday"
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/mimikko/common/bean/a;->description:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public Xs()I
    .locals 1

    .line 65
    iget v0, p0, Lcom/mimikko/common/bean/a;->weekday:I

    return v0
.end method

.method public Xt()Ljava/lang/String;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/mimikko/common/bean/a;->bHH:Ljava/lang/String;

    return-object v0
.end method

.method public Xu()Z
    .locals 1

    .line 98
    iget-boolean v0, p0, Lcom/mimikko/common/bean/a;->bHI:Z

    return v0
.end method

.method public Xv()Ljava/lang/String;
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/mimikko/common/bean/a;->bHJ:Ljava/lang/String;

    return-object v0
.end method

.method public Xw()Z
    .locals 1

    .line 122
    iget-boolean v0, p0, Lcom/mimikko/common/bean/a;->bHK:Z

    return v0
.end method

.method public Xx()Z
    .locals 1

    .line 156
    iget-boolean v0, p0, Lcom/mimikko/common/bean/a;->bHL:Z

    return v0
.end method

.method public cB(Z)V
    .locals 0

    .line 102
    iput-boolean p1, p0, Lcom/mimikko/common/bean/a;->bHI:Z

    return-void
.end method

.method public cC(Z)V
    .locals 0

    .line 126
    iput-boolean p1, p0, Lcom/mimikko/common/bean/a;->bHK:Z

    return-void
.end method

.method public cD(Z)V
    .locals 0

    .line 160
    iput-boolean p1, p0, Lcom/mimikko/common/bean/a;->bHL:Z

    return-void
.end method

.method public eq(Ljava/lang/String;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/mimikko/common/bean/a;->bHG:Ljava/lang/String;

    return-void
.end method

.method public er(Ljava/lang/String;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/mimikko/common/bean/a;->bHH:Ljava/lang/String;

    return-void
.end method

.method public es(Ljava/lang/String;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/mimikko/common/bean/a;->bHJ:Ljava/lang/String;

    return-void
.end method

.method public getCover()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/mimikko/common/bean/a;->cover:Ljava/lang/String;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/mimikko/common/bean/a;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/mimikko/common/bean/a;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getSource()Ljava/lang/String;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/mimikko/common/bean/a;->bHG:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()I
    .locals 1

    .line 114
    iget v0, p0, Lcom/mimikko/common/bean/a;->status:I

    return v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/mimikko/common/bean/a;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/mimikko/common/bean/a;->url:Ljava/lang/String;

    return-object v0
.end method

.method public jg(I)V
    .locals 0

    .line 69
    iput p1, p0, Lcom/mimikko/common/bean/a;->weekday:I

    return-void
.end method

.method public setCover(Ljava/lang/String;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/mimikko/common/bean/a;->cover:Ljava/lang/String;

    return-void
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0

    .line 152
    iput-object p1, p0, Lcom/mimikko/common/bean/a;->description:Ljava/lang/String;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/mimikko/common/bean/a;->id:Ljava/lang/String;

    return-void
.end method

.method public setStatus(I)V
    .locals 0

    .line 118
    iput p1, p0, Lcom/mimikko/common/bean/a;->status:I

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/mimikko/common/bean/a;->title:Ljava/lang/String;

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/mimikko/common/bean/a;->url:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Ban{id=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/common/bean/a;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", title=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/common/bean/a;->title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", cover=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/common/bean/a;->cover:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", description=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/common/bean/a;->description:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", source=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/common/bean/a;->bHG:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", url=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/common/bean/a;->url:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", weekday="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mimikko/common/bean/a;->weekday:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", playtime=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/common/bean/a;->bHH:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", isSubscribable="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/mimikko/common/bean/a;->bHI:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", episode=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/common/bean/a;->bHJ:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mimikko/common/bean/a;->status:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
