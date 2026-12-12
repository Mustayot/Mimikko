.class public Ldef/ty;
.super Ldef/aam;
.source "MetaBox.java"


# static fields
.field public static final TYPE:Ljava/lang/String; = "meta"


# instance fields
.field private flags:I

.field private version:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "meta"

    .line 74
    invoke-direct {p0, v0}, Ldef/aam;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected final F(Ljava/nio/ByteBuffer;)J
    .locals 2

    .line 63
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/ty;->version:I

    .line 64
    invoke-static {p1}, Ldef/sm;->o(Ljava/nio/ByteBuffer;)I

    move-result p1

    iput p1, p0, Ldef/ty;->flags:I

    const-wide/16 v0, 0x4

    return-wide v0
.end method

.method protected final G(Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 69
    iget v0, p0, Ldef/ty;->version:I

    invoke-static {p1, v0}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 70
    iget v0, p0, Ldef/ty;->flags:I

    invoke-static {p1, v0}, Ldef/so;->c(Ljava/nio/ByteBuffer;I)V

    return-void
.end method

.method public a(Ldef/aap;Ljava/nio/ByteBuffer;JLdef/si;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p2, 0x4

    .line 79
    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    .line 80
    invoke-interface {p1, p2}, Ldef/aap;->read(Ljava/nio/ByteBuffer;)I

    .line 81
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object p2

    check-cast p2, Ljava/nio/ByteBuffer;

    invoke-virtual {p0, p2}, Ldef/ty;->F(Ljava/nio/ByteBuffer;)J

    const-wide/16 v0, 0x4

    sub-long/2addr p3, v0

    .line 82
    invoke-virtual {p0, p1, p3, p4, p5}, Ldef/ty;->a(Ldef/aap;JLdef/si;)V

    return-void
.end method

.method public a(Ljava/nio/channels/WritableByteChannel;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    invoke-virtual {p0}, Ldef/ty;->JD()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    const/4 v0, 0x4

    .line 88
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 89
    invoke-virtual {p0, v0}, Ldef/ty;->G(Ljava/nio/ByteBuffer;)V

    .line 90
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-interface {p1, v0}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 91
    invoke-virtual {p0, p1}, Ldef/ty;->b(Ljava/nio/channels/WritableByteChannel;)V

    return-void
.end method

.method public getFlags()I
    .locals 1

    .line 49
    iget v0, p0, Ldef/ty;->flags:I

    return v0
.end method

.method public getSize()J
    .locals 5

    .line 95
    invoke-virtual {p0}, Ldef/ty;->JE()J

    move-result-wide v0

    const-wide/16 v2, 0x4

    add-long/2addr v0, v2

    .line 97
    iget-boolean v2, p0, Ldef/ty;->aNC:Z

    if-nez v2, :cond_1

    const-wide v2, 0x100000000L

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    goto :goto_0

    :cond_0
    const/16 v2, 0x8

    goto :goto_1

    :cond_1
    :goto_0
    const/16 v2, 0x10

    :goto_1
    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getVersion()I
    .locals 1

    .line 41
    iget v0, p0, Ldef/ty;->version:I

    return v0
.end method

.method public setFlags(I)V
    .locals 0

    .line 53
    iput p1, p0, Ldef/ty;->flags:I

    return-void
.end method

.method public setVersion(I)V
    .locals 0

    .line 45
    iput p1, p0, Ldef/ty;->version:I

    return-void
.end method
