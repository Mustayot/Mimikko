.class Ldef/wl$1;
.super Ljava/lang/Object;
.source "VisualSampleEntry.java"

# interfaces
.implements Ldef/aap;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/wl;->a(Ldef/aap;Ljava/nio/ByteBuffer;JLdef/si;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aOC:Ldef/wl;

.field private final synthetic aOD:J

.field private final synthetic aOE:Ldef/aap;


# direct methods
.method constructor <init>(Ldef/wl;JLdef/aap;)V
    .locals 0

    .line 1
    iput-object p1, p0, Ldef/wl$1;->aOC:Ldef/wl;

    iput-wide p2, p0, Ldef/wl$1;->aOD:J

    iput-object p4, p0, Ldef/wl$1;->aOE:Ldef/aap;

    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public aO(J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 214
    iget-object v0, p0, Ldef/wl$1;->aOE:Ldef/aap;

    invoke-interface {v0, p1, p2}, Ldef/aap;->aO(J)V

    return-void
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 226
    iget-object v0, p0, Ldef/wl$1;->aOE:Ldef/aap;

    invoke-interface {v0}, Ldef/aap;->close()V

    return-void
.end method

.method public l(JJ)Ljava/nio/ByteBuffer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 222
    iget-object v0, p0, Ldef/wl$1;->aOE:Ldef/aap;

    invoke-interface {v0, p1, p2, p3, p4}, Ldef/aap;->l(JJ)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1
.end method

.method public position()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 210
    iget-object v0, p0, Ldef/wl$1;->aOE:Ldef/aap;

    invoke-interface {v0}, Ldef/aap;->position()J

    move-result-wide v0

    return-wide v0
.end method

.method public read(Ljava/nio/ByteBuffer;)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 193
    iget-wide v0, p0, Ldef/wl$1;->aOD:J

    iget-object v2, p0, Ldef/wl$1;->aOE:Ldef/aap;

    invoke-interface {v2}, Ldef/aap;->position()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 p1, -0x1

    return p1

    .line 195
    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    int-to-long v0, v0

    iget-wide v2, p0, Ldef/wl$1;->aOD:J

    iget-object v4, p0, Ldef/wl$1;->aOE:Ldef/aap;

    invoke-interface {v4}, Ldef/aap;->position()J

    move-result-wide v4

    sub-long/2addr v2, v4

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    .line 196
    iget-wide v0, p0, Ldef/wl$1;->aOD:J

    iget-object v2, p0, Ldef/wl$1;->aOE:Ldef/aap;

    invoke-interface {v2}, Ldef/aap;->position()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ldef/agv;->bA(J)I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 197
    iget-object v1, p0, Ldef/wl$1;->aOE:Ldef/aap;

    invoke-interface {v1, v0}, Ldef/aap;->read(Ljava/nio/ByteBuffer;)I

    .line 198
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 199
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result p1

    return p1

    .line 201
    :cond_1
    iget-object v0, p0, Ldef/wl$1;->aOE:Ldef/aap;

    invoke-interface {v0, p1}, Ldef/aap;->read(Ljava/nio/ByteBuffer;)I

    move-result p1

    return p1
.end method

.method public size()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 206
    iget-wide v0, p0, Ldef/wl$1;->aOD:J

    return-wide v0
.end method

.method public transferTo(JJLjava/nio/channels/WritableByteChannel;)J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 218
    iget-object v0, p0, Ldef/wl$1;->aOE:Ldef/aap;

    move-wide v1, p1

    move-wide v3, p3

    move-object v5, p5

    invoke-interface/range {v0 .. v5}, Ldef/aap;->transferTo(JJLjava/nio/channels/WritableByteChannel;)J

    move-result-wide p1

    return-wide p1
.end method
