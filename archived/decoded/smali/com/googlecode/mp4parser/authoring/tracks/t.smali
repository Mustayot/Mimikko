.class public Lcom/googlecode/mp4parser/authoring/tracks/t;
.super Ljava/lang/Object;
.source "SilenceTrackImpl.java"

# interfaces
.implements Ldef/abf;


# instance fields
.field aNE:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation
.end field

.field baP:[J

.field bcG:Ldef/abf;

.field name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ldef/abf;J)V
    .locals 6

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/t;->aNE:Ljava/util/List;

    .line 30
    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/t;->bcG:Ldef/abf;

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "ms silence"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/t;->name:Ljava/lang/String;

    const-string v0, "mp4a"

    .line 32
    invoke-interface {p1}, Ldef/abf;->Dk()Ldef/uk;

    move-result-object v1

    invoke-virtual {v1}, Ldef/uk;->Dh()Ldef/we;

    move-result-object v1

    invoke-virtual {v1}, Ldef/we;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 33
    invoke-virtual {p0}, Lcom/googlecode/mp4parser/authoring/tracks/t;->Ka()Ldef/abg;

    move-result-object p1

    invoke-virtual {p1}, Ldef/abg;->CE()J

    move-result-wide v0

    mul-long v0, v0, p2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    const-wide/16 v4, 0x400

    div-long/2addr v0, v4

    invoke-static {v0, v1}, Ldef/agv;->bA(J)I

    move-result p1

    .line 34
    new-array v0, p1, [J

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/t;->baP:[J

    .line 35
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/t;->baP:[J

    invoke-virtual {p0}, Lcom/googlecode/mp4parser/authoring/tracks/t;->Ka()Ldef/abg;

    move-result-object v1

    invoke-virtual {v1}, Ldef/abg;->CE()J

    move-result-wide v4

    mul-long v4, v4, p2

    int-to-long p2, p1

    div-long/2addr v4, p2

    div-long/2addr v4, v2

    invoke-static {v0, v4, v5}, Ljava/util/Arrays;->fill([JJ)V

    :goto_0
    add-int/lit8 p2, p1, -0x1

    if-gtz p1, :cond_0

    return-void

    .line 38
    :cond_0
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/t;->aNE:Ljava/util/List;

    new-instance p3, Ldef/abe;

    const/4 v0, 0x6

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 40
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-direct {p3, v0}, Ldef/abe;-><init>(Ljava/nio/ByteBuffer;)V

    .line 38
    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move p1, p2

    goto :goto_0

    .line 44
    :cond_1
    new-instance p2, Ljava/lang/RuntimeException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Tracks of type "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " are not supported"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p2

    nop

    :array_0
    .array-data 1
        0x21t
        0x10t
        0x4t
        0x60t
        -0x74t
        0x1ct
    .end array-data
.end method


# virtual methods
.method public Dk()Ldef/uk;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/t;->bcG:Ldef/abf;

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

    const/4 v0, 0x0

    return-object v0
.end method

.method public JK()[J
    .locals 1

    const/4 v0, 0x0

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

    const/4 v0, 0x0

    return-object v0
.end method

.method public JM()Ldef/us;
    .locals 1

    const/4 v0, 0x0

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

    const/4 v0, 0x0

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

    .line 106
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/t;->bcG:Ldef/abf;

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

    .line 78
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/t;->aNE:Ljava/util/List;

    return-object v0
.end method

.method public JZ()[J
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/t;->baP:[J

    return-object v0
.end method

.method public Ka()Ldef/abg;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/t;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    return-object v0
.end method

.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public getDuration()J
    .locals 7

    .line 62
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/t;->baP:[J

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

    .line 73
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/t;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/t;->name:Ljava/lang/String;

    return-object v0
.end method
