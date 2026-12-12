.class Ldef/abj$a;
.super Ljava/lang/Object;
.source "DefaultMp4Builder.java"

# interfaces
.implements Ldef/sv;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/abj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field aKR:Ldef/tb;

.field baL:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/abf;",
            ">;"
        }
    .end annotation
.end field

.field bbd:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;>;"
        }
    .end annotation
.end field

.field bbe:J

.field final synthetic bbf:Ldef/abj;


# direct methods
.method private constructor <init>(Ldef/abj;Ldef/abb;Ljava/util/Map;J)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/abb;",
            "Ljava/util/Map<",
            "Ldef/abf;",
            "[I>;J)V"
        }
    .end annotation

    .line 622
    iput-object p1, p0, Ldef/abj$a;->bbf:Ldef/abj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 617
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/abj$a;->bbd:Ljava/util/List;

    .line 623
    iput-wide p4, p0, Ldef/abj$a;->bbe:J

    .line 624
    invoke-virtual {p2}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Ldef/abj$a;->baL:Ljava/util/List;

    const/4 p2, 0x0

    const/4 p4, 0x0

    .line 626
    :goto_0
    invoke-interface {p3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p5

    invoke-interface {p5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p5

    invoke-interface {p5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, [I

    array-length p5, p5

    if-lt p4, p5, :cond_0

    return-void

    .line 627
    :cond_0
    iget-object p5, p0, Ldef/abj$a;->baL:Ljava/util/List;

    invoke-interface {p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p5

    :goto_1
    invoke-interface {p5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_1
    invoke-interface {p5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/abf;

    .line 629
    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    const-wide/16 v2, 0x0

    move-wide v3, v2

    const/4 v2, 0x0

    :goto_2
    if-lt v2, p4, :cond_2

    .line 634
    iget-object v2, p1, Ldef/abj;->bba:Ljava/util/HashMap;

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-static {v3, v4}, Ldef/agv;->bA(J)I

    move-result v2

    aget v1, v1, p4

    int-to-long v5, v1

    add-long/2addr v3, v5

    invoke-static {v3, v4}, Ldef/agv;->bA(J)I

    move-result v1

    invoke-interface {v0, v2, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    .line 635
    iget-object v1, p0, Ldef/abj$a;->bbd:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 632
    :cond_2
    aget v5, v1, v2

    int-to-long v5, v5

    add-long/2addr v3, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_2
.end method

.method synthetic constructor <init>(Ldef/abj;Ldef/abb;Ljava/util/Map;JLdef/abj$a;)V
    .locals 0

    .line 622
    invoke-direct/range {p0 .. p5}, Ldef/abj$a;-><init>(Ldef/abj;Ldef/abb;Ljava/util/Map;J)V

    return-void
.end method

.method private bi(J)Z
    .locals 3

    const-wide/16 v0, 0x8

    add-long/2addr p1, v0

    const-wide v0, 0x100000000L

    cmp-long v2, p1, v0

    if-gez v2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public BV()Ldef/tb;
    .locals 1

    .line 643
    iget-object v0, p0, Ldef/abj$a;->aKR:Ldef/tb;

    return-object v0
.end method

.method public BW()J
    .locals 2

    .line 651
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Doesn\'t have any meaning for programmatically created boxes"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public Kc()J
    .locals 7

    const-wide/16 v0, 0x10

    move-wide v1, v0

    move-object v0, p0

    .line 660
    :goto_0
    instance-of v3, v0, Ldef/sv;

    if-nez v3, :cond_0

    return-wide v1

    .line 661
    :cond_0
    move-object v3, v0

    check-cast v3, Ldef/sv;

    invoke-interface {v3}, Ldef/sv;->BV()Ldef/tb;

    move-result-object v4

    invoke-interface {v4}, Ldef/tb;->Ch()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_2

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldef/sv;

    if-ne v0, v5, :cond_2

    .line 667
    :goto_2
    invoke-interface {v3}, Ldef/sv;->BV()Ldef/tb;

    move-result-object v0

    goto :goto_0

    .line 665
    :cond_2
    invoke-interface {v5}, Ldef/sv;->getSize()J

    move-result-wide v5

    add-long/2addr v1, v5

    goto :goto_1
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

    .line 647
    iput-object p1, p0, Ldef/abj$a;->aKR:Ldef/tb;

    return-void
.end method

.method public a(Ljava/nio/channels/WritableByteChannel;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x10

    .line 687
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 688
    invoke-virtual {p0}, Ldef/abj$a;->getSize()J

    move-result-wide v1

    .line 689
    invoke-direct {p0, v1, v2}, Ldef/abj$a;->bi(J)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 690
    invoke-static {v0, v1, v2}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    goto :goto_0

    :cond_0
    const-wide/16 v3, 0x1

    .line 692
    invoke-static {v0, v3, v4}, Ldef/so;->b(Ljava/nio/ByteBuffer;J)V

    :goto_0
    const-string v3, "mdat"

    .line 694
    invoke-static {v3}, Ldef/sl;->bk(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 695
    invoke-direct {p0, v1, v2}, Ldef/abj$a;->bi(J)Z

    move-result v3

    if-eqz v3, :cond_1

    const/16 v1, 0x8

    .line 696
    new-array v1, v1, [B

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    goto :goto_1

    .line 698
    :cond_1
    invoke-static {v0, v1, v2}, Ldef/so;->a(Ljava/nio/ByteBuffer;J)V

    .line 700
    :goto_1
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 701
    invoke-interface {p1, v0}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 702
    iget-object v0, p0, Ldef/abj$a;->bbd:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 703
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_2

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/abd;

    .line 704
    invoke-interface {v2, p1}, Ldef/abd;->c(Ljava/nio/channels/WritableByteChannel;)V

    goto :goto_3
.end method

.method public getSize()J
    .locals 4

    .line 678
    iget-wide v0, p0, Ldef/abj$a;->bbe:J

    const-wide/16 v2, 0x10

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    const-string v0, "mdat"

    return-object v0
.end method
