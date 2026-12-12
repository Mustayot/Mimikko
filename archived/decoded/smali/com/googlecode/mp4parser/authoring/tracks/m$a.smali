.class Lcom/googlecode/mp4parser/authoring/tracks/m$a;
.super Ljava/lang/Object;
.source "DTSTrackImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/googlecode/mp4parser/authoring/tracks/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field aFQ:Ljava/nio/ByteBuffer;

.field aND:Ldef/aap;

.field bcq:J

.field bcr:I

.field final synthetic bdt:Lcom/googlecode/mp4parser/authoring/tracks/m;

.field private final bdv:I

.field bdw:J

.field start:J


# direct methods
.method constructor <init>(Lcom/googlecode/mp4parser/authoring/tracks/m;Ldef/aap;JJI)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 854
    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bdt:Lcom/googlecode/mp4parser/authoring/tracks/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 847
    iput p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    .line 855
    iput-object p2, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->aND:Ldef/aap;

    .line 856
    iput-wide p3, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcq:J

    add-long/2addr p5, p3

    .line 857
    iput-wide p5, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bdw:J

    .line 858
    iput p7, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bdv:I

    .line 859
    invoke-direct {p0}, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->Kh()V

    return-void
.end method

.method private Kh()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 882
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "Fill Buffer"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 883
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->aND:Ldef/aap;

    iget-wide v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcq:J

    iget-wide v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bdw:J

    iget-wide v5, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcq:J

    sub-long/2addr v3, v5

    const-wide/32 v5, 0x4000000

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    invoke-interface {v0, v1, v2, v3, v4}, Ldef/aap;->l(JJ)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->aFQ:Ljava/nio/ByteBuffer;

    return-void
.end method

.method private Kk()V
    .locals 1

    .line 937
    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    return-void
.end method

.method private Kq()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x64

    const/16 v1, 0x58

    const/16 v2, 0x20

    const/16 v3, 0x25

    .line 887
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->a(BBBB)Z

    move-result v0

    return v0
.end method

.method private Kr()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x7f

    const/4 v1, -0x2

    const/16 v2, -0x80

    const/4 v3, 0x1

    .line 891
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->a(BBBB)Z

    move-result v0

    return v0
.end method

.method private Ks()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x64

    const/16 v1, 0x58

    const/16 v2, 0x20

    const/16 v3, 0x25

    .line 907
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->b(BBBB)Z

    move-result v0

    return v0
.end method

.method private Kt()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x7f

    const/4 v1, -0x2

    const/16 v2, -0x80

    const/4 v3, 0x1

    .line 912
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->b(BBBB)Z

    move-result v0

    return v0
.end method

.method private Ku()V
    .locals 1

    .line 940
    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    add-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    return-void
.end method

.method private Kv()V
    .locals 4

    .line 945
    iget-wide v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcq:J

    iget v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->start:J

    .line 946
    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    add-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    return-void
.end method

.method private Kw()Ljava/nio/ByteBuffer;
    .locals 7

    .line 950
    iget-wide v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->start:J

    iget-wide v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcq:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    .line 951
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->aFQ:Ljava/nio/ByteBuffer;

    iget-wide v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->start:J

    iget-wide v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcq:J

    sub-long/2addr v1, v3

    long-to-int v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 952
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 953
    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    int-to-long v1, v1

    iget-wide v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->start:J

    iget-wide v5, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcq:J

    sub-long/2addr v3, v5

    sub-long/2addr v1, v3

    long-to-int v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/Buffer;->limit(I)Ljava/nio/Buffer;

    .line 954
    check-cast v0, Ljava/nio/ByteBuffer;

    return-object v0

    .line 956
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "damn! NAL exceeds buffer"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private a(BBBB)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 895
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x4

    if-lt v0, v2, :cond_1

    .line 896
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->aFQ:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    if-ne v0, p1, :cond_0

    .line 897
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->aFQ:Ljava/nio/ByteBuffer;

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    const/4 v2, 0x1

    add-int/2addr v0, v2

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    if-ne p1, p2, :cond_0

    .line 898
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->aFQ:Ljava/nio/ByteBuffer;

    iget p2, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    add-int/lit8 p2, p2, 0x2

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    if-ne p1, p3, :cond_0

    .line 899
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->aFQ:Ljava/nio/ByteBuffer;

    iget p2, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    add-int/lit8 p2, p2, 0x3

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    if-ne p1, p4, :cond_0

    return v2

    :cond_0
    return v1

    .line 901
    :cond_1
    iget-wide p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcq:J

    iget p3, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    int-to-long p3, p3

    add-long/2addr p1, p3

    const-wide/16 p3, 0x4

    add-long/2addr p1, p3

    iget-object p3, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->aND:Ldef/aap;

    invoke-interface {p3}, Ldef/aap;->size()J

    move-result-wide p3

    cmp-long v0, p1, p3

    if-gez v0, :cond_2

    return v1

    .line 902
    :cond_2
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
.end method

.method private b(BBBB)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 915
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    iget v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    sub-int/2addr v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x4

    if-lt v0, v3, :cond_2

    .line 916
    iget-wide v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcq:J

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    int-to-long v5, v0

    add-long/2addr v3, v5

    const-wide/32 v5, 0x100000

    rem-long/2addr v3, v5

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-nez v0, :cond_0

    .line 917
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v4, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcq:J

    iget v6, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    int-to-long v6, v6

    add-long/2addr v4, v6

    const-wide/16 v6, 0x400

    div-long/2addr v4, v6

    div-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 919
    :cond_0
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->aFQ:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    if-ne v0, p1, :cond_1

    .line 920
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->aFQ:Ljava/nio/ByteBuffer;

    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    if-ne p1, p2, :cond_1

    .line 921
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->aFQ:Ljava/nio/ByteBuffer;

    iget p2, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    add-int/lit8 p2, p2, 0x2

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    if-ne p1, p3, :cond_1

    .line 922
    iget-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->aFQ:Ljava/nio/ByteBuffer;

    iget p2, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    add-int/lit8 p2, p2, 0x3

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p1

    if-ne p1, p4, :cond_1

    return v1

    :cond_1
    return v2

    .line 924
    :cond_2
    iget-wide p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcq:J

    iget p3, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    int-to-long p3, p3

    add-long/2addr p1, p3

    const-wide/16 p3, 0x4

    add-long/2addr p1, p3

    iget-wide p3, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bdw:J

    cmp-long v0, p1, p3

    if-lez v0, :cond_4

    .line 925
    iget-wide p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcq:J

    iget p3, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    int-to-long p3, p3

    add-long/2addr p1, p3

    iget-wide p3, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bdw:J

    cmp-long v0, p1, p3

    if-nez v0, :cond_3

    return v1

    :cond_3
    return v2

    .line 927
    :cond_4
    iget-wide p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->start:J

    iput-wide p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcq:J

    .line 928
    iput v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bcr:I

    .line 929
    invoke-direct {p0}, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->Kh()V

    .line 930
    invoke-direct {p0}, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->Kr()Z

    move-result p1

    return p1
.end method


# virtual methods
.method public Kp()Ljava/nio/ByteBuffer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 866
    :goto_0
    :try_start_0
    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bdv:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->Kr()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_0
    invoke-direct {p0}, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->Kq()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 869
    :goto_1
    invoke-direct {p0}, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->Kv()V

    .line 871
    :goto_2
    iget v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->bdv:I

    if-ne v0, v1, :cond_1

    invoke-direct {p0}, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->Kt()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_3

    :cond_1
    invoke-direct {p0}, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->Ks()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 874
    :goto_3
    invoke-direct {p0}, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->Kw()Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0

    .line 872
    :cond_2
    invoke-direct {p0}, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->Ku()V

    goto :goto_2

    .line 867
    :cond_3
    invoke-direct {p0}, Lcom/googlecode/mp4parser/authoring/tracks/m$a;->Kk()V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method
