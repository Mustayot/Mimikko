.class public Ldef/ts$a;
.super Ljava/lang/Object;
.source "ItemLocationBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ts;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public aLh:J

.field public aLi:J

.field public aLj:J

.field final synthetic aLk:Ldef/ts;


# direct methods
.method public constructor <init>(Ldef/ts;JJJ)V
    .locals 0

    .line 299
    iput-object p1, p0, Ldef/ts$a;->aLk:Ldef/ts;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 300
    iput-wide p2, p0, Ldef/ts$a;->aLh:J

    .line 301
    iput-wide p4, p0, Ldef/ts$a;->aLi:J

    .line 302
    iput-wide p6, p0, Ldef/ts$a;->aLj:J

    return-void
.end method

.method public constructor <init>(Ldef/ts;Ljava/nio/ByteBuffer;)V
    .locals 2

    .line 306
    iput-object p1, p0, Ldef/ts$a;->aLk:Ldef/ts;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 307
    invoke-virtual {p1}, Ldef/ts;->getVersion()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget v0, p1, Ldef/ts;->aLe:I

    if-lez v0, :cond_0

    .line 308
    iget v0, p1, Ldef/ts;->aLe:I

    invoke-static {p2, v0}, Ldef/sn;->b(Ljava/nio/ByteBuffer;I)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/ts$a;->aLj:J

    .line 310
    :cond_0
    iget v0, p1, Ldef/ts;->aLb:I

    invoke-static {p2, v0}, Ldef/sn;->b(Ljava/nio/ByteBuffer;I)J

    move-result-wide v0

    iput-wide v0, p0, Ldef/ts$a;->aLh:J

    .line 311
    iget p1, p1, Ldef/ts;->aLc:I

    invoke-static {p2, p1}, Ldef/sn;->b(Ljava/nio/ByteBuffer;I)J

    move-result-wide p1

    iput-wide p1, p0, Ldef/ts$a;->aLi:J

    return-void
.end method


# virtual methods
.method public B(Ljava/nio/ByteBuffer;)V
    .locals 3

    .line 315
    iget-object v0, p0, Ldef/ts$a;->aLk:Ldef/ts;

    invoke-virtual {v0}, Ldef/ts;->getVersion()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Ldef/ts$a;->aLk:Ldef/ts;

    iget v0, v0, Ldef/ts;->aLe:I

    if-lez v0, :cond_0

    .line 316
    iget-wide v0, p0, Ldef/ts$a;->aLj:J

    iget-object v2, p0, Ldef/ts$a;->aLk:Ldef/ts;

    iget v2, v2, Ldef/ts;->aLe:I

    invoke-static {v0, v1, p1, v2}, Ldef/sp;->a(JLjava/nio/ByteBuffer;I)V

    .line 318
    :cond_0
    iget-wide v0, p0, Ldef/ts$a;->aLh:J

    iget-object v2, p0, Ldef/ts$a;->aLk:Ldef/ts;

    iget v2, v2, Ldef/ts;->aLb:I

    invoke-static {v0, v1, p1, v2}, Ldef/sp;->a(JLjava/nio/ByteBuffer;I)V

    .line 319
    iget-wide v0, p0, Ldef/ts$a;->aLi:J

    iget-object v2, p0, Ldef/ts$a;->aLk:Ldef/ts;

    iget v2, v2, Ldef/ts;->aLc:I

    invoke-static {v0, v1, p1, v2}, Ldef/sp;->a(JLjava/nio/ByteBuffer;I)V

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_5

    .line 330
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 332
    :cond_1
    check-cast p1, Ldef/ts$a;

    .line 334
    iget-wide v2, p0, Ldef/ts$a;->aLj:J

    iget-wide v4, p1, Ldef/ts$a;->aLj:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_2

    return v1

    .line 335
    :cond_2
    iget-wide v2, p0, Ldef/ts$a;->aLi:J

    iget-wide v4, p1, Ldef/ts$a;->aLi:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_3

    return v1

    .line 336
    :cond_3
    iget-wide v2, p0, Ldef/ts$a;->aLh:J

    iget-wide v4, p1, Ldef/ts$a;->aLh:J

    cmp-long p1, v2, v4

    if-eqz p1, :cond_4

    return v1

    :cond_4
    return v0

    :cond_5
    :goto_0
    return v1
.end method

.method public getSize()I
    .locals 2

    .line 323
    iget-object v0, p0, Ldef/ts$a;->aLk:Ldef/ts;

    iget v0, v0, Ldef/ts;->aLe:I

    if-lez v0, :cond_0

    iget-object v0, p0, Ldef/ts$a;->aLk:Ldef/ts;

    iget v0, v0, Ldef/ts;->aLe:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Ldef/ts$a;->aLk:Ldef/ts;

    iget v1, v1, Ldef/ts;->aLb:I

    add-int/2addr v0, v1

    iget-object v1, p0, Ldef/ts$a;->aLk:Ldef/ts;

    iget v1, v1, Ldef/ts;->aLc:I

    add-int/2addr v0, v1

    return v0
.end method

.method public hashCode()I
    .locals 7

    .line 343
    iget-wide v0, p0, Ldef/ts$a;->aLh:J

    iget-wide v2, p0, Ldef/ts$a;->aLh:J

    const/16 v4, 0x20

    ushr-long/2addr v2, v4

    xor-long/2addr v0, v2

    long-to-int v0, v0

    mul-int/lit8 v0, v0, 0x1f

    .line 344
    iget-wide v1, p0, Ldef/ts$a;->aLi:J

    iget-wide v5, p0, Ldef/ts$a;->aLi:J

    ushr-long/2addr v5, v4

    xor-long/2addr v1, v5

    long-to-int v1, v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 345
    iget-wide v1, p0, Ldef/ts$a;->aLj:J

    iget-wide v5, p0, Ldef/ts$a;->aLj:J

    ushr-long v3, v5, v4

    xor-long/2addr v1, v3

    long-to-int v1, v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 351
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Extent"

    .line 352
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "{extentOffset="

    .line 353
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/ts$a;->aLh:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", extentLength="

    .line 354
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/ts$a;->aLi:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", extentIndex="

    .line 355
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/ts$a;->aLj:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 356
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 357
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
