.class public Ldef/blk$f;
.super Ljava/lang/Object;
.source "DailySuggestionModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/blk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "f"
.end annotation


# instance fields
.field private bHO:Ljava/lang/String;

.field private drK:Ljava/lang/String;

.field private drL:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 285
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDataSource()Ljava/lang/String;
    .locals 1

    .line 313
    iget-object v0, p0, Ldef/blk$f;->drL:Ljava/lang/String;

    return-object v0
.end method

.method public getEditor()Ljava/lang/String;
    .locals 1

    .line 305
    iget-object v0, p0, Ldef/blk$f;->bHO:Ljava/lang/String;

    return-object v0
.end method

.method public getMusicTitle()Ljava/lang/String;
    .locals 1

    .line 297
    iget-object v0, p0, Ldef/blk$f;->drK:Ljava/lang/String;

    return-object v0
.end method

.method public setDataSource(Ljava/lang/String;)V
    .locals 0

    .line 317
    iput-object p1, p0, Ldef/blk$f;->drL:Ljava/lang/String;

    return-void
.end method

.method public setEditor(Ljava/lang/String;)V
    .locals 0

    .line 309
    iput-object p1, p0, Ldef/blk$f;->bHO:Ljava/lang/String;

    return-void
.end method

.method public setMusicTitle(Ljava/lang/String;)V
    .locals 0

    .line 301
    iput-object p1, p0, Ldef/blk$f;->drK:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 322
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MusicBean{MusicTitle=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/blk$f;->drK:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", Editor=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/blk$f;->bHO:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", DataSource=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/blk$f;->drL:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
