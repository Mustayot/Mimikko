.class public Lcom/googlecode/mp4parser/authoring/tracks/u;
.super Ldef/aay;
.source "TextTrackImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/googlecode/mp4parser/authoring/tracks/u$a;
    }
.end annotation


# instance fields
.field baO:Ldef/uk;

.field baT:Ldef/abg;

.field bfV:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/googlecode/mp4parser/authoring/tracks/u$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 5

    const-string v0, "subtiles"

    .line 45
    invoke-direct {p0, v0}, Ldef/aay;-><init>(Ljava/lang/String;)V

    .line 36
    new-instance v0, Ldef/abg;

    invoke-direct {v0}, Ldef/abg;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/u;->baT:Ldef/abg;

    .line 38
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/u;->bfV:Ljava/util/List;

    .line 46
    new-instance v0, Ldef/uk;

    invoke-direct {v0}, Ldef/uk;-><init>()V

    iput-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/u;->baO:Ldef/uk;

    .line 47
    new-instance v0, Ldef/wk;

    const-string v1, "tx3g"

    invoke-direct {v0, v1}, Ldef/wk;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 48
    invoke-virtual {v0, v1}, Ldef/wk;->eh(I)V

    .line 49
    new-instance v2, Ldef/wk$b;

    invoke-direct {v2}, Ldef/wk$b;-><init>()V

    invoke-virtual {v0, v2}, Ldef/wk;->a(Ldef/wk$b;)V

    .line 50
    new-instance v2, Ldef/wk$a;

    invoke-direct {v2}, Ldef/wk$a;-><init>()V

    invoke-virtual {v0, v2}, Ldef/wk;->a(Ldef/wk$a;)V

    .line 51
    iget-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/u;->baO:Ldef/uk;

    invoke-virtual {v2, v0}, Ldef/uk;->b(Ldef/sv;)V

    .line 53
    new-instance v2, Ldef/afz;

    invoke-direct {v2}, Ldef/afz;-><init>()V

    .line 54
    new-instance v3, Ldef/afz$a;

    const-string v4, "Serif"

    invoke-direct {v3, v1, v4}, Ldef/afz$a;-><init>(ILjava/lang/String;)V

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v2, v1}, Ldef/afz;->D(Ljava/util/List;)V

    .line 56
    invoke-virtual {v0, v2}, Ldef/wk;->b(Ldef/sv;)V

    .line 59
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/u;->baT:Ldef/abg;

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ldef/abg;->setCreationTime(Ljava/util/Date;)V

    .line 60
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/u;->baT:Ldef/abg;

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ldef/abg;->b(Ljava/util/Date;)V

    .line 61
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/u;->baT:Ldef/abg;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v1, v2}, Ldef/abg;->ai(J)V

    return-void
.end method


# virtual methods
.method public Dk()Ldef/uk;
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/u;->baO:Ldef/uk;

    return-object v0
.end method

.method public JJ()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/ta$a;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public JK()[J
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public JL()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/uj$a;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public JM()Ldef/us;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public JY()Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation

    .line 71
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 73
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/u;->bfV:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/16 v2, 0x0

    move-wide v4, v2

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_0

    return-object v0

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/googlecode/mp4parser/authoring/tracks/u$a;

    .line 74
    iget-wide v7, v6, Lcom/googlecode/mp4parser/authoring/tracks/u$a;->bfW:J

    sub-long/2addr v7, v4

    cmp-long v4, v7, v2

    if-lez v4, :cond_1

    .line 76
    new-instance v4, Ldef/abe;

    const/4 v5, 0x2

    new-array v5, v5, [B

    invoke-static {v5}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-direct {v4, v5}, Ldef/abe;-><init>(Ljava/nio/ByteBuffer;)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    cmp-long v4, v7, v2

    if-ltz v4, :cond_2

    .line 80
    :goto_1
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 81
    new-instance v5, Ljava/io/DataOutputStream;

    invoke-direct {v5, v4}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 83
    :try_start_0
    iget-object v7, v6, Lcom/googlecode/mp4parser/authoring/tracks/u$a;->text:Ljava/lang/String;

    const-string v8, "UTF-8"

    invoke-virtual {v7, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v7

    array-length v7, v7

    invoke-virtual {v5, v7}, Ljava/io/DataOutputStream;->writeShort(I)V

    .line 84
    iget-object v7, v6, Lcom/googlecode/mp4parser/authoring/tracks/u$a;->text:Ljava/lang/String;

    const-string v8, "UTF-8"

    invoke-virtual {v7, v8}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/io/DataOutputStream;->write([B)V

    .line 85
    invoke-virtual {v5}, Ljava/io/DataOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 89
    new-instance v5, Ldef/abe;

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-direct {v5, v4}, Ldef/abe;-><init>(Ljava/nio/ByteBuffer;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 90
    iget-wide v4, v6, Lcom/googlecode/mp4parser/authoring/tracks/u$a;->bfX:J

    goto :goto_0

    .line 87
    :catch_0
    new-instance v0, Ljava/lang/Error;

    const-string v1, "VM is broken. Does not support UTF-8"

    invoke-direct {v0, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v0

    .line 78
    :cond_2
    new-instance v0, Ljava/lang/Error;

    const-string v1, "Subtitle display times may not intersect"

    invoke-direct {v0, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public JZ()[J
    .locals 9

    .line 100
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 103
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/u;->bfV:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/16 v2, 0x0

    move-wide v4, v2

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_1

    .line 114
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v6, v1, [J

    const/4 v1, 0x0

    .line 116
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    return-object v6

    :cond_0
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    add-int/lit8 v2, v1, 0x1

    .line 117
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    aput-wide v3, v6, v1

    move v1, v2

    goto :goto_1

    .line 103
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/googlecode/mp4parser/authoring/tracks/u$a;

    .line 104
    iget-wide v7, v6, Lcom/googlecode/mp4parser/authoring/tracks/u$a;->bfW:J

    sub-long/2addr v7, v4

    cmp-long v4, v7, v2

    if-lez v4, :cond_2

    .line 107
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    cmp-long v4, v7, v2

    if-ltz v4, :cond_3

    .line 111
    :goto_2
    iget-wide v4, v6, Lcom/googlecode/mp4parser/authoring/tracks/u$a;->bfX:J

    iget-wide v7, v6, Lcom/googlecode/mp4parser/authoring/tracks/u$a;->bfW:J

    sub-long/2addr v4, v7

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 112
    iget-wide v4, v6, Lcom/googlecode/mp4parser/authoring/tracks/u$a;->bfX:J

    goto :goto_0

    .line 109
    :cond_3
    new-instance v0, Ljava/lang/Error;

    const-string v1, "Subtitle display times may not intersect"

    invoke-direct {v0, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public KD()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/googlecode/mp4parser/authoring/tracks/u$a;",
            ">;"
        }
    .end annotation

    .line 41
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/u;->bfV:Ljava/util/List;

    return-object v0
.end method

.method public Ka()Ldef/abg;
    .locals 1

    .line 135
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/u;->baT:Ldef/abg;

    return-object v0
.end method

.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public getHandler()Ljava/lang/String;
    .locals 1

    const-string v0, "sbtl"

    return-object v0
.end method
