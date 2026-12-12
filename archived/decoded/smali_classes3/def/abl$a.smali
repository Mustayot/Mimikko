.class Ldef/abl$a;
.super Ljava/lang/Object;
.source "FragmentedMp4Builder.java"

# interfaces
.implements Ldef/sv;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/abl;->a(JJLdef/abf;I)Ldef/sv;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field aKR:Ldef/tb;

.field final synthetic bbg:Ldef/abl;

.field bbj:J

.field private final synthetic bbk:J

.field private final synthetic bbl:J

.field private final synthetic bbm:Ldef/abf;

.field private final synthetic bbn:I


# direct methods
.method constructor <init>(Ldef/abl;JJLdef/abf;I)V
    .locals 0

    .line 184
    iput-object p1, p0, Ldef/abl$a;->bbg:Ldef/abl;

    iput-wide p2, p0, Ldef/abl$a;->bbk:J

    iput-wide p4, p0, Ldef/abl$a;->bbl:J

    iput-object p6, p0, Ldef/abl$a;->bbm:Ldef/abf;

    iput p7, p0, Ldef/abl$a;->bbn:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 p1, -0x1

    .line 186
    iput-wide p1, p0, Ldef/abl$a;->bbj:J

    return-void
.end method


# virtual methods
.method public BV()Ldef/tb;
    .locals 1

    .line 189
    iget-object v0, p0, Ldef/abl$a;->aKR:Ldef/tb;

    return-object v0
.end method

.method public BW()J
    .locals 2

    .line 197
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Doesn\'t have any meaning for programmatically created boxes"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public a(Ldef/aap;Ljava/nio/ByteBuffer;JLdef/si;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public a(Ldef/tb;)V
    .locals 0

    .line 193
    iput-object p1, p0, Ldef/abl$a;->aKR:Ldef/tb;

    return-void
.end method

.method public a(Ljava/nio/channels/WritableByteChannel;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x8

    .line 215
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 216
    invoke-virtual {p0}, Ldef/abl$a;->getSize()J

    move-result-wide v1

    invoke-static {v1, v2}, Ldef/agv;->bA(J)I

    move-result v1

    int-to-long v1, v1

    invoke-static {v0, v1, v2}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    .line 217
    invoke-virtual {p0}, Ldef/abl$a;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldef/sl;->bk(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 218
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 219
    invoke-interface {p1, v0}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 221
    iget-object v2, p0, Ldef/abl$a;->bbg:Ldef/abl;

    iget-wide v3, p0, Ldef/abl$a;->bbk:J

    iget-wide v5, p0, Ldef/abl$a;->bbl:J

    iget-object v7, p0, Ldef/abl$a;->bbm:Ldef/abf;

    iget v8, p0, Ldef/abl$a;->bbn:I

    invoke-virtual/range {v2 .. v8}, Ldef/abl;->b(JJLdef/abf;I)Ljava/util/List;

    move-result-object v0

    .line 222
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/abd;

    .line 223
    invoke-interface {v1, p1}, Ldef/abd;->c(Ljava/nio/channels/WritableByteChannel;)V

    goto :goto_0
.end method

.method public getSize()J
    .locals 9

    .line 201
    iget-wide v0, p0, Ldef/abl$a;->bbj:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    iget-wide v0, p0, Ldef/abl$a;->bbj:J

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x8

    .line 203
    iget-object v2, p0, Ldef/abl$a;->bbg:Ldef/abl;

    iget-wide v3, p0, Ldef/abl$a;->bbk:J

    iget-wide v5, p0, Ldef/abl$a;->bbl:J

    iget-object v7, p0, Ldef/abl$a;->bbm:Ldef/abf;

    iget v8, p0, Ldef/abl$a;->bbn:I

    invoke-virtual/range {v2 .. v8}, Ldef/abl;->b(JJLdef/abf;I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 206
    iput-wide v0, p0, Ldef/abl$a;->bbj:J

    return-wide v0

    .line 203
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/abd;

    .line 204
    invoke-interface {v3}, Ldef/abd;->getSize()J

    move-result-wide v3

    add-long/2addr v0, v3

    goto :goto_0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    const-string v0, "mdat"

    return-object v0
.end method
