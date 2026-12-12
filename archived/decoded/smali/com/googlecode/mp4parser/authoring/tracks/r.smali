.class public Lcom/googlecode/mp4parser/authoring/tracks/r;
.super Ldef/aay;
.source "ReplaceSampleTrack.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/googlecode/mp4parser/authoring/tracks/r$a;
    }
.end annotation


# instance fields
.field private aNE:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation
.end field

.field private aNw:J

.field bcN:Ldef/abf;

.field private bfM:Ldef/abd;


# direct methods
.method public constructor <init>(Ldef/abf;JLjava/nio/ByteBuffer;)V
    .locals 2

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "replace("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ldef/abf;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ldef/aay;-><init>(Ljava/lang/String;)V

    .line 42
    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/r;->bcN:Ldef/abf;

    .line 43
    iput-wide p2, p0, Lcom/googlecode/mp4parser/authoring/tracks/r;->aNw:J

    .line 44
    new-instance p1, Ldef/abe;

    invoke-direct {p1, p4}, Ldef/abe;-><init>(Ljava/nio/ByteBuffer;)V

    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/r;->bfM:Ldef/abd;

    .line 45
    new-instance p1, Lcom/googlecode/mp4parser/authoring/tracks/r$a;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/googlecode/mp4parser/authoring/tracks/r$a;-><init>(Lcom/googlecode/mp4parser/authoring/tracks/r;Lcom/googlecode/mp4parser/authoring/tracks/r$a;)V

    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/r;->aNE:Ljava/util/List;

    return-void
.end method

.method static synthetic a(Lcom/googlecode/mp4parser/authoring/tracks/r;)J
    .locals 2

    .line 36
    iget-wide v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/r;->aNw:J

    return-wide v0
.end method

.method static synthetic b(Lcom/googlecode/mp4parser/authoring/tracks/r;)Ldef/abd;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/googlecode/mp4parser/authoring/tracks/r;->bfM:Ldef/abd;

    return-object p0
.end method


# virtual methods
.method public Dk()Ldef/uk;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/r;->bcN:Ldef/abf;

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

    .line 66
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/r;->bcN:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JJ()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized JK()[J
    .locals 1

    monitor-enter p0

    .line 71
    :try_start_0
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/r;->bcN:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JK()[J

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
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

    .line 75
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/r;->bcN:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JL()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public JM()Ldef/us;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/r;->bcN:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JM()Ldef/us;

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

    .line 54
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/r;->aNE:Ljava/util/List;

    return-object v0
.end method

.method public declared-synchronized JZ()[J
    .locals 1

    monitor-enter p0

    .line 62
    :try_start_0
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/r;->bcN:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JZ()[J

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public Ka()Ldef/abg;
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/r;->bcN:Ldef/abf;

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

    .line 50
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/r;->bcN:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->close()V

    return-void
.end method

.method public getHandler()Ljava/lang/String;
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/r;->bcN:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
