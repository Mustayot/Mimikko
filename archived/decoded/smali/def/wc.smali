.class public final Ldef/wc;
.super Ljava/lang/Object;
.source "MediaDataBox.java"

# interfaces
.implements Ldef/sv;


# static fields
.field public static final TYPE:Ljava/lang/String; = "mdat"

.field private static aKc:Ljava/util/logging/Logger;


# instance fields
.field aKR:Ldef/tb;

.field aNC:Z

.field private aND:Ldef/aap;

.field private offset:J

.field private size:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 44
    const-class v0, Ldef/wc;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Ldef/wc;->aKc:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput-boolean v0, p0, Ldef/wc;->aNC:Z

    return-void
.end method

.method private static a(Ldef/aap;JJLjava/nio/channels/WritableByteChannel;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    :goto_0
    cmp-long v2, v0, p3

    if-ltz v2, :cond_0

    return-void

    :cond_0
    const/4 v2, 0x0

    add-long v4, p1, v0

    sub-long v2, p3, v0

    const-wide/32 v6, 0x3ff8000    # 3.31399947E-316

    .line 76
    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    move-object v3, p0

    move-object v8, p5

    invoke-interface/range {v3 .. v8}, Ldef/aap;->transferTo(JJLjava/nio/channels/WritableByteChannel;)J

    move-result-wide v2

    add-long/2addr v0, v2

    goto :goto_0
.end method


# virtual methods
.method public BV()Ldef/tb;
    .locals 1

    .line 58
    iget-object v0, p0, Ldef/wc;->aKR:Ldef/tb;

    return-object v0
.end method

.method public BW()J
    .locals 2

    .line 90
    iget-wide v0, p0, Ldef/wc;->offset:J

    return-wide v0
.end method

.method public a(Ldef/aap;Ljava/nio/ByteBuffer;JLdef/si;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    invoke-interface {p1}, Ldef/aap;->position()J

    move-result-wide v0

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p5

    int-to-long v2, p5

    sub-long/2addr v0, v2

    iput-wide v0, p0, Ldef/wc;->offset:J

    .line 95
    iput-object p1, p0, Ldef/wc;->aND:Ldef/aap;

    .line 96
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p2

    int-to-long v0, p2

    add-long/2addr v0, p3

    iput-wide v0, p0, Ldef/wc;->size:J

    .line 97
    invoke-interface {p1}, Ldef/aap;->position()J

    move-result-wide v0

    add-long/2addr v0, p3

    invoke-interface {p1, v0, v1}, Ldef/aap;->aO(J)V

    return-void
.end method

.method public a(Ldef/tb;)V
    .locals 0

    .line 62
    iput-object p1, p0, Ldef/wc;->aKR:Ldef/tb;

    return-void
.end method

.method public a(Ljava/nio/channels/WritableByteChannel;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    iget-object v0, p0, Ldef/wc;->aND:Ldef/aap;

    iget-wide v1, p0, Ldef/wc;->offset:J

    iget-wide v3, p0, Ldef/wc;->size:J

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Ldef/wc;->a(Ldef/aap;JJLjava/nio/channels/WritableByteChannel;)V

    return-void
.end method

.method public getSize()J
    .locals 2

    .line 86
    iget-wide v0, p0, Ldef/wc;->size:J

    return-wide v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    const-string v0, "mdat"

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MediaDataBox{size="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 105
    iget-wide v1, p0, Ldef/wc;->size:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 106
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 104
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
