.class Ldef/kr$c$1;
.super Ldef/kx$c;
.source "SpinedBuffer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/kr$c;->uB()Ldef/kx$c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic asl:Ldef/kr$c;

.field index:J


# direct methods
.method constructor <init>(Ldef/kr$c;)V
    .locals 2

    .line 328
    iput-object p1, p0, Ldef/kr$c$1;->asl:Ldef/kr$c;

    invoke-direct {p0}, Ldef/kx$c;-><init>()V

    const-wide/16 v0, 0x0

    .line 330
    iput-wide v0, p0, Ldef/kr$c$1;->index:J

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 5

    .line 339
    iget-wide v0, p0, Ldef/kr$c$1;->index:J

    iget-object v2, p0, Ldef/kr$c$1;->asl:Ldef/kr$c;

    invoke-virtual {v2}, Ldef/kr$c;->count()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public nextLong()J
    .locals 5

    .line 334
    iget-object v0, p0, Ldef/kr$c$1;->asl:Ldef/kr$c;

    iget-wide v1, p0, Ldef/kr$c$1;->index:J

    const-wide/16 v3, 0x1

    add-long/2addr v3, v1

    iput-wide v3, p0, Ldef/kr$c$1;->index:J

    invoke-virtual {v0, v1, v2}, Ldef/kr$c;->U(J)J

    move-result-wide v0

    return-wide v0
.end method
