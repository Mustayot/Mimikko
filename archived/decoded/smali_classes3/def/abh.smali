.class public Ldef/abh;
.super Ljava/lang/Object;
.source "WrappingTrack.java"

# interfaces
.implements Ldef/abf;


# instance fields
.field baX:Ldef/abf;


# direct methods
.method public constructor <init>(Ldef/abf;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Ldef/abh;->baX:Ldef/abf;

    return-void
.end method


# virtual methods
.method public Dk()Ldef/uk;
    .locals 1

    .line 25
    iget-object v0, p0, Ldef/abh;->baX:Ldef/abf;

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

    .line 37
    iget-object v0, p0, Ldef/abh;->baX:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JJ()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public JK()[J
    .locals 1

    .line 41
    iget-object v0, p0, Ldef/abh;->baX:Ldef/abf;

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

    .line 45
    iget-object v0, p0, Ldef/abh;->baX:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JL()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public JM()Ldef/us;
    .locals 1

    .line 61
    iget-object v0, p0, Ldef/abh;->baX:Ldef/abf;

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

    .line 69
    iget-object v0, p0, Ldef/abh;->baX:Ldef/abf;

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

    .line 77
    iget-object v0, p0, Ldef/abh;->baX:Ldef/abf;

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

    .line 57
    iget-object v0, p0, Ldef/abh;->baX:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JY()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public JZ()[J
    .locals 1

    .line 29
    iget-object v0, p0, Ldef/abh;->baX:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JZ()[J

    move-result-object v0

    return-object v0
.end method

.method public Ka()Ldef/abg;
    .locals 1

    .line 49
    iget-object v0, p0, Ldef/abh;->baX:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    return-object v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    iget-object v0, p0, Ldef/abh;->baX:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->close()V

    return-void
.end method

.method public getDuration()J
    .locals 2

    .line 33
    iget-object v0, p0, Ldef/abh;->baX:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->getDuration()J

    move-result-wide v0

    return-wide v0
.end method

.method public getHandler()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Ldef/abh;->baX:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 2

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/abh;->baX:Ldef/abf;

    invoke-interface {v1}, Ldef/abf;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
