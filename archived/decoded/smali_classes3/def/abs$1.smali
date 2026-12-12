.class Ldef/abs$1;
.super Ljava/lang/Object;
.source "FragmentedMp4SampleList.java"

# interfaces
.implements Ldef/abd;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/abs;->eg(I)Ldef/abd;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic bbC:J

.field final synthetic bbL:Ldef/abs;

.field private final synthetic bbM:Ljava/nio/ByteBuffer;

.field private final synthetic bbN:I


# direct methods
.method constructor <init>(Ldef/abs;JLjava/nio/ByteBuffer;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Ldef/abs$1;->bbL:Ldef/abs;

    iput-wide p2, p0, Ldef/abs$1;->bbC:J

    iput-object p4, p0, Ldef/abs$1;->bbM:Ljava/nio/ByteBuffer;

    iput p5, p0, Ldef/abs$1;->bbN:I

    .line 200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asByteBuffer()Ljava/nio/ByteBuffer;
    .locals 3

    .line 211
    iget-object v0, p0, Ldef/abs$1;->bbM:Ljava/nio/ByteBuffer;

    iget v1, p0, Ldef/abs$1;->bbN:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-wide v1, p0, Ldef/abs$1;->bbC:J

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

    .line 203
    invoke-virtual {p0}, Ldef/abs$1;->asByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    return-void
.end method

.method public getSize()J
    .locals 2

    .line 207
    iget-wide v0, p0, Ldef/abs$1;->bbC:J

    return-wide v0
.end method
