.class Ldef/wg$1;
.super Ljava/lang/Object;
.source "AudioSampleEntry.java"

# interfaces
.implements Ldef/sv;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/wg;->a(Ldef/aap;Ljava/nio/ByteBuffer;JLdef/si;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aOg:Ldef/wg;

.field private final synthetic aOh:J

.field private final synthetic aOi:Ljava/nio/ByteBuffer;


# direct methods
.method constructor <init>(Ldef/wg;JLjava/nio/ByteBuffer;)V
    .locals 0

    .line 1
    iput-object p1, p0, Ldef/wg$1;->aOg:Ldef/wg;

    iput-wide p2, p0, Ldef/wg$1;->aOh:J

    iput-object p4, p0, Ldef/wg$1;->aOi:Ljava/nio/ByteBuffer;

    .line 248
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public BV()Ldef/tb;
    .locals 1

    .line 250
    iget-object v0, p0, Ldef/wg$1;->aOg:Ldef/wg;

    return-object v0
.end method

.method public BW()J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public a(Ldef/aap;Ljava/nio/ByteBuffer;JLdef/si;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 275
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "NotImplemented"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Ldef/tb;)V
    .locals 1

    .line 254
    sget-boolean v0, Ldef/wg;->$assertionsDisabled:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Ldef/wg$1;->aOg:Ldef/wg;

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/AssertionError;

    const-string v0, "you cannot diswown this special box"

    invoke-direct {p1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    :cond_1
    :goto_0
    return-void
.end method

.method public a(Ljava/nio/channels/WritableByteChannel;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 270
    iget-object v0, p0, Ldef/wg$1;->aOi:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 271
    iget-object v0, p0, Ldef/wg$1;->aOi:Ljava/nio/ByteBuffer;

    invoke-interface {p1, v0}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    return-void
.end method

.method public getSize()J
    .locals 2

    .line 258
    iget-wide v0, p0, Ldef/wg$1;->aOh:J

    return-wide v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    const-string v0, "----"

    return-object v0
.end method
