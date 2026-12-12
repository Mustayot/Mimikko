.class Ldef/abr$1;
.super Ljava/lang/Object;
.source "DefaultMp4SampleList.java"

# interfaces
.implements Ldef/abd;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/abr;->eg(I)Ldef/abd;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bbB:Ldef/abr;

.field private final synthetic bbC:J

.field private final synthetic bbD:Ljava/nio/ByteBuffer;

.field private final synthetic bbE:J


# direct methods
.method constructor <init>(Ldef/abr;JLjava/nio/ByteBuffer;J)V
    .locals 0

    .line 1
    iput-object p1, p0, Ldef/abr$1;->bbB:Ldef/abr;

    iput-wide p2, p0, Ldef/abr$1;->bbC:J

    iput-object p4, p0, Ldef/abr$1;->bbD:Ljava/nio/ByteBuffer;

    iput-wide p5, p0, Ldef/abr$1;->bbE:J

    .line 205
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asByteBuffer()Ljava/nio/ByteBuffer;
    .locals 3

    .line 216
    iget-object v0, p0, Ldef/abr$1;->bbD:Ljava/nio/ByteBuffer;

    iget-wide v1, p0, Ldef/abr$1;->bbE:J

    invoke-static {v1, v2}, Ldef/agv;->bA(J)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-wide v1, p0, Ldef/abr$1;->bbC:J

    invoke-static {v1, v2}, Ldef/agv;->bA(J)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public c(Ljava/nio/channels/WritableByteChannel;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 208
    invoke-virtual {p0}, Ldef/abr$1;->asByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    return-void
.end method

.method public getSize()J
    .locals 2

    .line 212
    iget-wide v0, p0, Ldef/abr$1;->bbC:J

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DefaultMp4Sample(size:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Ldef/abr$1;->bbC:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
