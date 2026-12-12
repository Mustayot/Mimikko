.class public Lcom/googlecode/mp4parser/authoring/tracks/c$a;
.super Ljava/lang/Object;
.source "AbstractH26XTrack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/googlecode/mp4parser/authoring/tracks/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field aFQ:Ljava/nio/ByteBuffer;

.field aND:Ldef/aap;

.field bcq:J

.field bcr:I

.field start:J


# direct methods
.method public constructor <init>(Ldef/aap;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 48
    iput-wide v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcq:J

    const/4 v0, 0x0

    .line 49
    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcr:I

    .line 61
    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->aND:Ldef/aap;

    .line 62
    invoke-virtual {p0}, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->Kh()V

    return-void
.end method


# virtual methods
.method public Kh()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->aND:Ldef/aap;

    iget-wide v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcq:J

    iget-object v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->aND:Ldef/aap;

    invoke-interface {v3}, Ldef/aap;->size()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcq:J

    sub-long/2addr v3, v5

    sget v5, Lcom/googlecode/mp4parser/authoring/tracks/c;->bcm:I

    int-to-long v5, v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    invoke-interface {v0, v1, v2, v3, v4}, Ldef/aap;->l(JJ)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->aFQ:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public Ki()Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcr:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-lt v0, v2, :cond_1

    .line 67
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->aFQ:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcr:I

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    if-nez v0, :cond_0

    .line 68
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->aFQ:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcr:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    if-nez v0, :cond_0

    .line 69
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->aFQ:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcr:I

    add-int/lit8 v2, v2, 0x2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    if-ne v0, v3, :cond_0

    return v3

    :cond_0
    return v1

    .line 71
    :cond_1
    iget-wide v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcq:J

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcr:I

    int-to-long v4, v0

    add-long/2addr v2, v4

    const-wide/16 v4, 0x3

    add-long/2addr v2, v4

    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->aND:Ldef/aap;

    invoke-interface {v0}, Ldef/aap;->size()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-gez v0, :cond_2

    return v1

    .line 72
    :cond_2
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public Kj()Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcr:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x3

    if-lt v0, v3, :cond_2

    .line 79
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->aFQ:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcr:I

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    if-nez v0, :cond_1

    .line 80
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->aFQ:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcr:I

    add-int/2addr v3, v2

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    if-nez v0, :cond_1

    .line 81
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->aFQ:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcr:I

    add-int/lit8 v3, v3, 0x2

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->aFQ:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcr:I

    add-int/lit8 v3, v3, 0x2

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    if-ne v0, v2, :cond_1

    :cond_0
    return v2

    :cond_1
    return v1

    .line 83
    :cond_2
    iget-wide v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcq:J

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcr:I

    int-to-long v5, v0

    add-long/2addr v3, v5

    const-wide/16 v5, 0x3

    add-long/2addr v3, v5

    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->aND:Ldef/aap;

    invoke-interface {v0}, Ldef/aap;->size()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-lez v0, :cond_4

    .line 84
    iget-wide v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcq:J

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcr:I

    int-to-long v5, v0

    add-long/2addr v3, v5

    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->aND:Ldef/aap;

    invoke-interface {v0}, Ldef/aap;->size()J

    move-result-wide v5

    cmp-long v0, v3, v5

    if-nez v0, :cond_3

    return v2

    :cond_3
    return v1

    .line 86
    :cond_4
    iget-wide v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->start:J

    iput-wide v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcq:J

    .line 87
    iput v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcr:I

    .line 88
    invoke-virtual {p0}, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->Kh()V

    .line 89
    invoke-virtual {p0}, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->Kj()Z

    move-result v0

    return v0
.end method

.method public Kk()V
    .locals 1

    .line 95
    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcr:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcr:I

    return-void
.end method

.method public Kl()V
    .locals 4

    .line 99
    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcr:I

    add-int/lit8 v0, v0, 0x3

    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcr:I

    .line 100
    iget-wide v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcq:J

    iget v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcr:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->start:J

    return-void
.end method

.method public Km()Ljava/nio/ByteBuffer;
    .locals 7

    .line 104
    iget-wide v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->start:J

    iget-wide v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcq:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    .line 106
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->aFQ:Ljava/nio/ByteBuffer;

    iget-wide v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->start:J

    iget-wide v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcq:J

    sub-long/2addr v1, v3

    long-to-int v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 107
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 108
    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcr:I

    int-to-long v1, v1

    iget-wide v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->start:J

    iget-wide v5, p0, Lcom/googlecode/mp4parser/authoring/tracks/c$a;->bcq:J

    sub-long/2addr v3, v5

    sub-long/2addr v1, v3

    long-to-int v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/Buffer;->limit(I)Ljava/nio/Buffer;

    .line 109
    check-cast v0, Ljava/nio/ByteBuffer;

    return-object v0

    .line 111
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "damn! NAL exceeds buffer"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
