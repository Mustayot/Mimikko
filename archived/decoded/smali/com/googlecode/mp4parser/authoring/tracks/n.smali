.class public Lcom/googlecode/mp4parser/authoring/tracks/n;
.super Ljava/lang/Object;
.source "DivideTimeScaleTrack.java"

# interfaces
.implements Ldef/abf;


# instance fields
.field bcG:Ldef/abf;

.field private bdx:I


# direct methods
.method public constructor <init>(Ldef/abf;I)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bcG:Ldef/abf;

    .line 42
    iput p2, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bdx:I

    return-void
.end method


# virtual methods
.method public Dk()Ldef/uk;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->Dk()Ldef/uk;

    move-result-object v0

    return-object v0
.end method

.method public JJ()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/ta$a;",
            ">;"
        }
    .end annotation

    .line 64
    invoke-virtual {p0}, Lcom/googlecode/mp4parser/authoring/tracks/n;->Kx()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public JK()[J
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JK()[J

    move-result-object v0

    return-object v0
.end method

.method public JL()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/uj$a;",
            ">;"
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JL()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public JM()Ldef/us;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JM()Ldef/us;

    move-result-object v0

    return-object v0
.end method

.method public JN()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/aba;",
            ">;"
        }
    .end annotation

    .line 128
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JN()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public JO()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ldef/afk;",
            "[J>;"
        }
    .end annotation

    .line 132
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JO()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public JY()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation

    .line 87
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JY()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public JZ()[J
    .locals 7

    .line 54
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JZ()[J

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [J

    const/4 v1, 0x0

    .line 57
    :goto_0
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bcG:Ldef/abf;

    invoke-interface {v2}, Ldef/abf;->JZ()[J

    move-result-object v2

    array-length v2, v2

    if-lt v1, v2, :cond_0

    return-object v0

    .line 58
    :cond_0
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bcG:Ldef/abf;

    invoke-interface {v2}, Ldef/abf;->JZ()[J

    move-result-object v2

    aget-wide v3, v2, v1

    iget v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bdx:I

    int-to-long v5, v2

    div-long/2addr v3, v5

    aput-wide v3, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public Ka()Ldef/abg;
    .locals 5

    .line 76
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    invoke-virtual {v0}, Ldef/abg;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/abg;

    .line 77
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bcG:Ldef/abf;

    invoke-interface {v1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v1

    invoke-virtual {v1}, Ldef/abg;->CE()J

    move-result-wide v1

    iget v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bdx:I

    int-to-long v3, v3

    div-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ldef/abg;->ai(J)V

    return-object v0
.end method

.method Kx()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/ta$a;",
            ">;"
        }
    .end annotation

    .line 92
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JJ()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 94
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 95
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    return-object v1

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/ta$a;

    .line 96
    new-instance v3, Ldef/ta$a;

    invoke-virtual {v2}, Ldef/ta$a;->getCount()I

    move-result v4

    invoke-virtual {v2}, Ldef/ta$a;->getOffset()I

    move-result v2

    iget v5, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bdx:I

    div-int/2addr v2, v5

    invoke-direct {v3, v4, v2}, Ldef/ta$a;-><init>(II)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->close()V

    return-void
.end method

.method public getDuration()J
    .locals 7

    .line 110
    invoke-virtual {p0}, Lcom/googlecode/mp4parser/authoring/tracks/n;->JZ()[J

    move-result-object v0

    array-length v1, v0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    :goto_0
    if-lt v4, v1, :cond_0

    return-wide v2

    :cond_0
    aget-wide v5, v0, v4

    add-long/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0
.end method

.method public getHandler()Ljava/lang/String;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 2

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "timscale("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bcG:Ldef/abf;

    invoke-interface {v1}, Ldef/abf;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MultiplyTimeScaleTrack{source="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 119
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/n;->bcG:Ldef/abf;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 120
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 118
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
