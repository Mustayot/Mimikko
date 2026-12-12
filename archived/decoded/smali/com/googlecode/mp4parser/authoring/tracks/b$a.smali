.class Lcom/googlecode/mp4parser/authoring/tracks/b$a;
.super Ljava/lang/Object;
.source "AC3TrackImpl.java"

# interfaces
.implements Ldef/abd;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/googlecode/mp4parser/authoring/tracks/b;->Kg()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field private final aND:Ldef/aap;

.field final synthetic bcl:Lcom/googlecode/mp4parser/authoring/tracks/b;

.field private final size:J

.field private final start:J


# direct methods
.method public constructor <init>(Lcom/googlecode/mp4parser/authoring/tracks/b;JJLdef/aap;)V
    .locals 0

    .line 231
    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/b$a;->bcl:Lcom/googlecode/mp4parser/authoring/tracks/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 233
    iput-wide p2, p0, Lcom/googlecode/mp4parser/authoring/tracks/b$a;->start:J

    .line 234
    iput-wide p4, p0, Lcom/googlecode/mp4parser/authoring/tracks/b$a;->size:J

    .line 235
    iput-object p6, p0, Lcom/googlecode/mp4parser/authoring/tracks/b$a;->aND:Ldef/aap;

    return-void
.end method


# virtual methods
.method public asByteBuffer()Ljava/nio/ByteBuffer;
    .locals 5

    .line 247
    :try_start_0
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/b$a;->aND:Ldef/aap;

    iget-wide v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/b$a;->start:J

    iget-wide v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/b$a;->size:J

    invoke-interface {v0, v1, v2, v3, v4}, Ldef/aap;->l(JJ)Ljava/nio/ByteBuffer;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 249
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public c(Ljava/nio/channels/WritableByteChannel;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 238
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/b$a;->aND:Ldef/aap;

    iget-wide v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/b$a;->start:J

    iget-wide v3, p0, Lcom/googlecode/mp4parser/authoring/tracks/b$a;->size:J

    move-object v5, p1

    invoke-interface/range {v0 .. v5}, Ldef/aap;->transferTo(JJLjava/nio/channels/WritableByteChannel;)J

    return-void
.end method

.method public getSize()J
    .locals 2

    .line 242
    iget-wide v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/b$a;->size:J

    return-wide v0
.end method
