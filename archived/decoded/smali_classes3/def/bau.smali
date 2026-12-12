.class public Ldef/bau;
.super Ljava/lang/Object;
.source "NoteModel.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field public cate:I
    .annotation runtime Ldef/zt;
        value = "cate"
    .end annotation
.end field

.field public childNum:I
    .annotation runtime Ldef/zt;
        value = "childNum"
    .end annotation
.end field

.field public content:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "content"
    .end annotation
.end field

.field public contentId:J
    .annotation runtime Ldef/zt;
        value = "contentId"
    .end annotation
.end field

.field public createTime:J
    .annotation runtime Ldef/zt;
        value = "createTime"
    .end annotation
.end field

.field public deleted:Z
    .annotation runtime Ldef/zt;
        value = "deleted"
    .end annotation
.end field

.field public flag:I
    .annotation runtime Ldef/zt;
        value = "flag"
    .end annotation
.end field

.field public id:J
    .annotation runtime Ldef/zt;
        value = "id"
    .end annotation
.end field

.field public locked:Z
    .annotation runtime Ldef/zt;
        value = "locked"
    .end annotation
.end field

.field public parentId:J
    .annotation runtime Ldef/zt;
        value = "parentId"
    .end annotation
.end field

.field public path:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "path"
    .end annotation
.end field

.field public tag:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "tag"
    .end annotation
.end field

.field public title:Ljava/lang/String;
    .annotation runtime Ldef/zt;
        value = "title"
    .end annotation
.end field

.field public type:I
    .annotation runtime Ldef/zt;
        value = "type"
    .end annotation
.end field

.field public updateTime:J
    .annotation runtime Ldef/zt;
        value = "updateTime"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 13
    iput-object v0, p0, Ldef/bau;->title:Ljava/lang/String;

    const-string v0, ""

    .line 25
    iput-object v0, p0, Ldef/bau;->path:Ljava/lang/String;

    const/4 v0, 0x0

    .line 27
    iput-boolean v0, p0, Ldef/bau;->locked:Z

    .line 29
    iput-boolean v0, p0, Ldef/bau;->deleted:Z

    const-string v1, ""

    .line 34
    iput-object v1, p0, Ldef/bau;->content:Ljava/lang/String;

    .line 37
    iput v0, p0, Ldef/bau;->flag:I

    const-string v0, ""

    .line 39
    iput-object v0, p0, Ldef/bau;->tag:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public aoh()Z
    .locals 2

    .line 47
    iget v0, p0, Ldef/bau;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public aoi()Z
    .locals 1

    .line 59
    iget v0, p0, Ldef/bau;->flag:I

    and-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public aoj()Z
    .locals 1

    .line 63
    iget v0, p0, Ldef/bau;->flag:I

    and-int/lit8 v0, v0, 0x4

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public aok()Z
    .locals 1

    .line 67
    iget v0, p0, Ldef/bau;->flag:I

    and-int/lit8 v0, v0, 0x8

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public aol()Z
    .locals 1

    .line 71
    iget v0, p0, Ldef/bau;->flag:I

    and-int/lit8 v0, v0, 0x10

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public aom()Z
    .locals 1

    .line 75
    invoke-virtual {p0}, Ldef/bau;->aoi()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ldef/bau;->aoj()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ldef/bau;->aok()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ldef/bau;->aol()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public aon()Z
    .locals 5

    .line 79
    iget-wide v0, p0, Ldef/bau;->id:J

    const-wide/16 v2, -0x64

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    iget v0, p0, Ldef/bau;->cate:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public aoo()Z
    .locals 6

    .line 83
    iget-wide v0, p0, Ldef/bau;->id:J

    const/4 v2, 0x1

    const-wide/16 v3, -0x65

    cmp-long v5, v0, v3

    if-nez v5, :cond_0

    iget v0, p0, Ldef/bau;->cate:I

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    return v2
.end method

.method public aop()Z
    .locals 5

    .line 87
    iget-wide v0, p0, Ldef/bau;->id:J

    const-wide/16 v2, -0x66

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    iget v0, p0, Ldef/bau;->cate:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public canWrite()Z
    .locals 2

    .line 55
    iget v0, p0, Ldef/bau;->flag:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public clone()Ljava/lang/Object;
    .locals 1

    .line 93
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 95
    invoke-virtual {v0}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public isFile()Z
    .locals 1

    .line 43
    iget v0, p0, Ldef/bau;->type:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isLocked()Z
    .locals 1

    .line 51
    iget-boolean v0, p0, Ldef/bau;->locked:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "NoteModel{id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/bau;->id:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", parentId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/bau;->parentId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", title=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/bau;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", createTime="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Ldef/bau;->createTime:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", updateTime="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Ldef/bau;->updateTime:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", type="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ldef/bau;->type:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", cate="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ldef/bau;->cate:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", childNum="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ldef/bau;->childNum:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", path=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/bau;->path:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", locked="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Ldef/bau;->locked:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", deleted="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Ldef/bau;->deleted:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", contentId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Ldef/bau;->contentId:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", content=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/bau;->content:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", flag="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ldef/bau;->flag:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", tag=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/bau;->tag:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
