.class public final Ldef/ht;
.super Ljava/lang/Object;
.source "LongStream.java"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field private static final aqw:Ldef/ht;

.field private static final aqy:Ldef/kl;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/kl<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final aqo:Ldef/kq;

.field private final aqx:Ldef/kx$c;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 25
    new-instance v0, Ldef/ht;

    new-instance v1, Ldef/ht$1;

    invoke-direct {v1}, Ldef/ht$1;-><init>()V

    invoke-direct {v0, v1}, Ldef/ht;-><init>(Ldef/kx$c;)V

    sput-object v0, Ldef/ht;->aqw:Ldef/ht;

    .line 1098
    new-instance v0, Ldef/ht$5;

    invoke-direct {v0}, Ldef/ht$5;-><init>()V

    sput-object v0, Ldef/ht;->aqy:Ldef/kl;

    return-void
.end method

.method constructor <init>(Ldef/kq;Ldef/kx$c;)V
    .locals 0

    .line 213
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 214
    iput-object p1, p0, Ldef/ht;->aqo:Ldef/kq;

    .line 215
    iput-object p2, p0, Ldef/ht;->aqx:Ldef/kx$c;

    return-void
.end method

.method private constructor <init>(Ldef/kx$c;)V
    .locals 1

    const/4 v0, 0x0

    .line 210
    invoke-direct {p0, v0, p1}, Ldef/ht;-><init>(Ldef/kq;Ldef/kx$c;)V

    return-void
.end method

.method public static I(J)Ldef/ht;
    .locals 4

    .line 81
    new-instance v0, Ldef/ht;

    new-instance v1, Lcom/annimon/stream/operator/aq;

    const/4 v2, 0x1

    new-array v2, v2, [J

    const/4 v3, 0x0

    aput-wide p0, v2, v3

    invoke-direct {v1, v2}, Lcom/annimon/stream/operator/aq;-><init>([J)V

    invoke-direct {v0, v1}, Ldef/ht;-><init>(Ldef/kx$c;)V

    return-object v0
.end method

.method public static a(JLdef/jj;Ldef/jn;)Ldef/ht;
    .locals 0

    .line 179
    invoke-static {p2}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    invoke-static {p0, p1, p3}, Ldef/ht;->a(JLdef/jn;)Ldef/ht;

    move-result-object p0

    invoke-virtual {p0, p2}, Ldef/ht;->c(Ldef/jj;)Ldef/ht;

    move-result-object p0

    return-object p0
.end method

.method public static a(JLdef/jn;)Ldef/ht;
    .locals 2

    .line 154
    invoke-static {p2}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    new-instance v0, Ldef/ht;

    new-instance v1, Lcom/annimon/stream/operator/aw;

    invoke-direct {v1, p0, p1, p2}, Lcom/annimon/stream/operator/aw;-><init>(JLdef/jn;)V

    invoke-direct {v0, v1}, Ldef/ht;-><init>(Ldef/kx$c;)V

    return-object v0
.end method

.method public static a(Ldef/ht;Ldef/ht;)Ldef/ht;
    .locals 4

    .line 199
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    new-instance v0, Ldef/ht;

    new-instance v1, Lcom/annimon/stream/operator/ar;

    iget-object v2, p0, Ldef/ht;->aqx:Ldef/kx$c;

    iget-object v3, p1, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-direct {v1, v2, v3}, Lcom/annimon/stream/operator/ar;-><init>(Ldef/kx$c;Ldef/kx$c;)V

    invoke-direct {v0, v1}, Ldef/ht;-><init>(Ldef/kx$c;)V

    .line 202
    invoke-static {p0, p1}, Ldef/ko;->a(Ljava/io/Closeable;Ljava/io/Closeable;)Ljava/lang/Runnable;

    move-result-object p0

    invoke-virtual {v0, p0}, Ldef/ht;->l(Ljava/lang/Runnable;)Ldef/ht;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/jk;)Ldef/ht;
    .locals 2

    .line 127
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    new-instance v0, Ldef/ht;

    new-instance v1, Lcom/annimon/stream/operator/av;

    invoke-direct {v1, p0}, Lcom/annimon/stream/operator/av;-><init>(Ldef/jk;)V

    invoke-direct {v0, v1}, Ldef/ht;-><init>(Ldef/kx$c;)V

    return-object v0
.end method

.method public static a(Ldef/kx$c;)Ldef/ht;
    .locals 1

    .line 55
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    new-instance v0, Ldef/ht;

    invoke-direct {v0, p0}, Ldef/ht;-><init>(Ldef/kx$c;)V

    return-object v0
.end method

.method public static varargs c([J)Ldef/ht;
    .locals 2

    .line 67
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    array-length v0, p0

    if-nez v0, :cond_0

    .line 69
    invoke-static {}, Ldef/ht;->uA()Ldef/ht;

    move-result-object p0

    return-object p0

    .line 71
    :cond_0
    new-instance v0, Ldef/ht;

    new-instance v1, Lcom/annimon/stream/operator/aq;

    invoke-direct {v1, p0}, Lcom/annimon/stream/operator/aq;-><init>([J)V

    invoke-direct {v0, v1}, Ldef/ht;-><init>(Ldef/kx$c;)V

    return-object v0
.end method

.method public static e(JJ)Ldef/ht;
    .locals 2

    cmp-long v0, p0, p2

    if-ltz v0, :cond_0

    .line 96
    invoke-static {}, Ldef/ht;->uA()Ldef/ht;

    move-result-object p0

    return-object p0

    :cond_0
    const-wide/16 v0, 0x1

    sub-long/2addr p2, v0

    .line 98
    invoke-static {p0, p1, p2, p3}, Ldef/ht;->f(JJ)Ldef/ht;

    move-result-object p0

    return-object p0
.end method

.method public static f(JJ)Ldef/ht;
    .locals 2

    cmp-long v0, p0, p2

    if-lez v0, :cond_0

    .line 113
    invoke-static {}, Ldef/ht;->uA()Ldef/ht;

    move-result-object p0

    return-object p0

    :cond_0
    cmp-long v0, p0, p2

    if-nez v0, :cond_1

    .line 115
    invoke-static {p0, p1}, Ldef/ht;->I(J)Ldef/ht;

    move-result-object p0

    return-object p0

    .line 116
    :cond_1
    new-instance v0, Ldef/ht;

    new-instance v1, Lcom/annimon/stream/operator/bd;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/annimon/stream/operator/bd;-><init>(JJ)V

    invoke-direct {v0, v1}, Ldef/ht;-><init>(Ldef/kx$c;)V

    return-object v0
.end method

.method public static uA()Ldef/ht;
    .locals 1

    .line 44
    sget-object v0, Ldef/ht;->aqw:Ldef/ht;

    return-object v0
.end method


# virtual methods
.method public J(J)Ldef/ht;
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    .line 658
    invoke-static {}, Ldef/ht;->uA()Ldef/ht;

    move-result-object p1

    return-object p1

    .line 659
    :cond_0
    new-instance v0, Ldef/ht;

    iget-object v1, p0, Ldef/ht;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/ax;

    iget-object v3, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-direct {v2, v3, p1, p2}, Lcom/annimon/stream/operator/ax;-><init>(Ldef/kx$c;J)V

    invoke-direct {v0, v1, v2}, Ldef/ht;-><init>(Ldef/kq;Ldef/kx$c;)V

    return-object v0

    .line 657
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "maxSize cannot be negative"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public K(J)Ldef/ht;
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    return-object p0

    .line 687
    :cond_0
    new-instance v0, Ldef/ht;

    iget-object v1, p0, Ldef/ht;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/bh;

    iget-object v3, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-direct {v2, v3, p1, p2}, Lcom/annimon/stream/operator/bh;-><init>(Ldef/kx$c;J)V

    invoke-direct {v0, v1, v2}, Ldef/ht;-><init>(Ldef/kq;Ldef/kx$c;)V

    return-object v0

    .line 685
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "n cannot be negative"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Ldef/jl;)Ldef/hp;
    .locals 4

    .line 409
    new-instance v0, Ldef/hp;

    iget-object v1, p0, Ldef/ht;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/az;

    iget-object v3, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/az;-><init>(Ldef/kx$c;Ldef/jl;)V

    invoke-direct {v0, v1, v2}, Ldef/hp;-><init>(Ldef/kq;Ldef/kx$a;)V

    return-object v0
.end method

.method public a(Ldef/jm;)Ldef/hs;
    .locals 4

    .line 396
    new-instance v0, Ldef/hs;

    iget-object v1, p0, Ldef/ht;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/ba;

    iget-object v3, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/ba;-><init>(Ldef/kx$c;Ldef/jm;)V

    invoke-direct {v0, v1, v2}, Ldef/hs;-><init>(Ldef/kq;Ldef/kx$b;)V

    return-object v0
.end method

.method public a(JLdef/jg;)Ldef/ht;
    .locals 4

    .line 571
    invoke-static {p3}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 572
    new-instance v0, Ldef/ht;

    iget-object v1, p0, Ldef/ht;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/bg;

    iget-object v3, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-direct {v2, v3, p1, p2, p3}, Lcom/annimon/stream/operator/bg;-><init>(Ldef/kx$c;JLdef/jg;)V

    invoke-direct {v0, v1, v2}, Ldef/ht;-><init>(Ldef/kq;Ldef/kx$c;)V

    return-object v0
.end method

.method public a(Ldef/jg;)Ldef/ht;
    .locals 4

    .line 544
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 545
    new-instance v0, Ldef/ht;

    iget-object v1, p0, Ldef/ht;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/bf;

    iget-object v3, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/bf;-><init>(Ldef/kx$c;Ldef/jg;)V

    invoke-direct {v0, v1, v2}, Ldef/ht;-><init>(Ldef/kq;Ldef/kx$c;)V

    return-object v0
.end method

.method public a(Ldef/jh;)Ldef/ht;
    .locals 4

    .line 520
    new-instance v0, Ldef/ht;

    iget-object v1, p0, Ldef/ht;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/bc;

    iget-object v3, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/bc;-><init>(Ldef/kx$c;Ldef/jh;)V

    invoke-direct {v0, v1, v2}, Ldef/ht;-><init>(Ldef/kq;Ldef/kx$c;)V

    return-object v0
.end method

.method public a(Ldef/jj;)Ldef/ht;
    .locals 4

    .line 336
    new-instance v0, Ldef/ht;

    iget-object v1, p0, Ldef/ht;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/at;

    iget-object v3, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/at;-><init>(Ldef/kx$c;Ldef/jj;)V

    invoke-direct {v0, v1, v2}, Ldef/ht;-><init>(Ldef/kq;Ldef/kx$c;)V

    return-object v0
.end method

.method public a(Ldef/jn;)Ldef/ht;
    .locals 4

    .line 369
    new-instance v0, Ldef/ht;

    iget-object v1, p0, Ldef/ht;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/ay;

    iget-object v3, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/ay;-><init>(Ldef/kx$c;Ldef/jn;)V

    invoke-direct {v0, v1, v2}, Ldef/ht;-><init>(Ldef/kq;Ldef/kx$c;)V

    return-object v0
.end method

.method public a(Ldef/ji;)Ldef/ib;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ji<",
            "+TR;>;)",
            "Ldef/ib<",
            "TR;>;"
        }
    .end annotation

    .line 383
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ht;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/bb;

    iget-object v3, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/bb;-><init>(Ldef/kx$c;Ldef/ji;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public a(Ldef/js;Ldef/jq;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/js<",
            "TR;>;",
            "Ldef/jq<",
            "TR;>;)TR;"
        }
    .end annotation

    .line 790
    invoke-interface {p1}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object p1

    .line 791
    :goto_0
    iget-object v0, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 792
    iget-object v0, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->nextLong()J

    move-result-wide v0

    .line 793
    invoke-interface {p2, p1, v0, v1}, Ldef/jq;->accept(Ljava/lang/Object;J)V

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public b(JLdef/jg;)J
    .locals 2

    .line 732
    :goto_0
    iget-object v0, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 733
    iget-object v0, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->nextLong()J

    move-result-wide v0

    .line 734
    invoke-interface {p3, p1, p2, v0, v1}, Ldef/jg;->applyAsLong(JJ)J

    move-result-wide p1

    goto :goto_0

    :cond_0
    return-wide p1
.end method

.method public b(Ldef/ji;)Ldef/ht;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ji<",
            "+",
            "Ldef/ht;",
            ">;)",
            "Ldef/ht;"
        }
    .end annotation

    .line 431
    new-instance v0, Ldef/ht;

    iget-object v1, p0, Ldef/ht;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/au;

    iget-object v3, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/au;-><init>(Ldef/kx$c;Ldef/ji;)V

    invoke-direct {v0, v1, v2}, Ldef/ht;-><init>(Ldef/kq;Ldef/kx$c;)V

    return-object v0
.end method

.method public b(Ldef/jj;)Ldef/ht;
    .locals 0

    .line 348
    invoke-static {p1}, Ldef/jj$a;->k(Ldef/jj;)Ldef/jj;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/ht;->a(Ldef/jj;)Ldef/ht;

    move-result-object p1

    return-object p1
.end method

.method public b(Ldef/jg;)Ldef/hz;
    .locals 5

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    .line 755
    :goto_0
    iget-object v3, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v3}, Ldef/kx$c;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 756
    iget-object v3, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v3}, Ldef/kx$c;->nextLong()J

    move-result-wide v3

    if-nez v0, :cond_0

    const/4 v0, 0x1

    move-wide v1, v3

    goto :goto_0

    .line 761
    :cond_0
    invoke-interface {p1, v1, v2, v3, v4}, Ldef/jg;->applyAsLong(JJ)J

    move-result-wide v1

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    .line 764
    invoke-static {v1, v2}, Ldef/hz;->L(J)Ldef/hz;

    move-result-object p1

    goto :goto_1

    :cond_2
    invoke-static {}, Ldef/hz;->uR()Ldef/hz;

    move-result-object p1

    :goto_1
    return-object p1
.end method

.method public b(Ldef/jh;)V
    .locals 2

    .line 698
    :goto_0
    iget-object v0, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 699
    iget-object v0, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->nextLong()J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Ldef/jh;->accept(J)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bR(I)Ldef/ht;
    .locals 4

    if-lez p1, :cond_1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    return-object p0

    .line 508
    :cond_0
    new-instance v0, Ldef/ht;

    iget-object v1, p0, Ldef/ht;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/be;

    iget-object v3, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/be;-><init>(Ldef/kx$c;I)V

    invoke-direct {v0, v1, v2}, Ldef/ht;-><init>(Ldef/kq;Ldef/kx$c;)V

    return-object v0

    .line 506
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "stepWidth cannot be zero or negative"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public c(Ldef/jj;)Ldef/ht;
    .locals 4

    .line 591
    new-instance v0, Ldef/ht;

    iget-object v1, p0, Ldef/ht;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/bk;

    iget-object v3, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/bk;-><init>(Ldef/kx$c;Ldef/jj;)V

    invoke-direct {v0, v1, v2}, Ldef/ht;-><init>(Ldef/kq;Ldef/kx$c;)V

    return-object v0
.end method

.method public close()V
    .locals 2

    .line 1091
    iget-object v0, p0, Ldef/ht;->aqo:Ldef/kq;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/ht;->aqo:Ldef/kq;

    iget-object v0, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 1092
    iget-object v0, p0, Ldef/ht;->aqo:Ldef/kq;

    iget-object v0, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1093
    iget-object v0, p0, Ldef/ht;->aqo:Ldef/kq;

    const/4 v1, 0x0

    iput-object v1, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method public count()J
    .locals 4

    const-wide/16 v0, 0x0

    .line 854
    :goto_0
    iget-object v2, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v2}, Ldef/kx$c;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 855
    iget-object v2, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v2}, Ldef/kx$c;->nextLong()J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method public d(Ldef/jj;)Ldef/ht;
    .locals 4

    .line 613
    new-instance v0, Ldef/ht;

    iget-object v1, p0, Ldef/ht;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/bj;

    iget-object v3, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/bj;-><init>(Ldef/kx$c;Ldef/jj;)V

    invoke-direct {v0, v1, v2}, Ldef/ht;-><init>(Ldef/kq;Ldef/kx$c;)V

    return-object v0
.end method

.method public e(Ldef/jj;)Ldef/ht;
    .locals 4

    .line 632
    new-instance v0, Ldef/ht;

    iget-object v1, p0, Ldef/ht;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/as;

    iget-object v3, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/as;-><init>(Ldef/kx$c;Ldef/jj;)V

    invoke-direct {v0, v1, v2}, Ldef/ht;-><init>(Ldef/kq;Ldef/kx$c;)V

    return-object v0
.end method

.method public f(Ldef/is;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "Ldef/ht;",
            "TR;>;)TR;"
        }
    .end annotation

    .line 303
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 304
    invoke-interface {p1, p0}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public f(Ldef/jj;)Z
    .locals 2

    .line 885
    :cond_0
    iget-object v0, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 886
    iget-object v0, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->nextLong()J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Ldef/jj;->test(J)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public g(Ldef/jj;)Z
    .locals 2

    .line 916
    :cond_0
    iget-object v0, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 917
    iget-object v0, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->nextLong()J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Ldef/jj;->test(J)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public h(Ljava/util/Comparator;)Ldef/ht;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "Ljava/lang/Long;",
            ">;)",
            "Ldef/ht;"
        }
    .end annotation

    .line 485
    invoke-virtual {p0}, Ldef/ht;->ud()Ldef/ib;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/ib;->i(Ljava/util/Comparator;)Ldef/ib;

    move-result-object p1

    sget-object v0, Ldef/ht;->aqy:Ldef/kl;

    invoke-virtual {p1, v0}, Ldef/ib;->f(Ldef/kl;)Ldef/ht;

    move-result-object p1

    return-object p1
.end method

.method public h(Ldef/jj;)Z
    .locals 2

    .line 947
    :cond_0
    iget-object v0, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 948
    iget-object v0, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->nextLong()J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Ldef/jj;->test(J)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public l(Ljava/lang/Runnable;)Ldef/ht;
    .locals 2

    .line 1069
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1071
    iget-object v0, p0, Ldef/ht;->aqo:Ldef/kq;

    if-nez v0, :cond_0

    .line 1072
    new-instance v0, Ldef/kq;

    invoke-direct {v0}, Ldef/kq;-><init>()V

    .line 1073
    iput-object p1, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    goto :goto_0

    .line 1075
    :cond_0
    iget-object v0, p0, Ldef/ht;->aqo:Ldef/kq;

    .line 1076
    iget-object v1, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    .line 1077
    invoke-static {v1, p1}, Ldef/ko;->a(Ljava/lang/Runnable;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object p1

    iput-object p1, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    .line 1079
    :goto_0
    new-instance p1, Ldef/ht;

    iget-object v1, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-direct {p1, v0, v1}, Ldef/ht;-><init>(Ldef/kq;Ldef/kx$c;)V

    return-object p1
.end method

.method public sum()J
    .locals 4

    const-wide/16 v0, 0x0

    .line 805
    :goto_0
    iget-object v2, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v2}, Ldef/kx$c;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 806
    iget-object v2, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v2}, Ldef/kx$c;->nextLong()J

    move-result-wide v2

    add-long/2addr v0, v2

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method public toArray()[J
    .locals 1

    .line 775
    iget-object v0, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-static {v0}, Ldef/kp;->b(Ldef/kx$c;)[J

    move-result-object v0

    return-object v0
.end method

.method public uB()Ldef/kx$c;
    .locals 1

    .line 224
    iget-object v0, p0, Ldef/ht;->aqx:Ldef/kx$c;

    return-object v0
.end method

.method public uC()Ldef/ht;
    .locals 2

    .line 448
    invoke-virtual {p0}, Ldef/ht;->ud()Ldef/ib;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ib;->vc()Ldef/ib;

    move-result-object v0

    sget-object v1, Ldef/ht;->aqy:Ldef/kl;

    invoke-virtual {v0, v1}, Ldef/ib;->f(Ldef/kl;)Ldef/ht;

    move-result-object v0

    return-object v0
.end method

.method public uD()Ldef/ht;
    .locals 4

    .line 465
    new-instance v0, Ldef/ht;

    iget-object v1, p0, Ldef/ht;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/bi;

    iget-object v3, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-direct {v2, v3}, Lcom/annimon/stream/operator/bi;-><init>(Ldef/kx$c;)V

    invoke-direct {v0, v1, v2}, Ldef/ht;-><init>(Ldef/kq;Ldef/kx$c;)V

    return-object v0
.end method

.method public uE()Ldef/hz;
    .locals 1

    .line 820
    new-instance v0, Ldef/ht$2;

    invoke-direct {v0, p0}, Ldef/ht$2;-><init>(Ldef/ht;)V

    invoke-virtual {p0, v0}, Ldef/ht;->b(Ldef/jg;)Ldef/hz;

    move-result-object v0

    return-object v0
.end method

.method public uF()Ldef/hz;
    .locals 1

    .line 837
    new-instance v0, Ldef/ht$3;

    invoke-direct {v0, p0}, Ldef/ht$3;-><init>(Ldef/ht;)V

    invoke-virtual {p0, v0}, Ldef/ht;->b(Ldef/jg;)Ldef/hz;

    move-result-object v0

    return-object v0
.end method

.method public uG()Ldef/hz;
    .locals 2

    .line 964
    iget-object v0, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 965
    iget-object v0, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->nextLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ldef/hz;->L(J)Ldef/hz;

    move-result-object v0

    return-object v0

    .line 967
    :cond_0
    invoke-static {}, Ldef/hz;->uR()Ldef/hz;

    move-result-object v0

    return-object v0
.end method

.method public uH()Ldef/hz;
    .locals 1

    .line 981
    new-instance v0, Ldef/ht$4;

    invoke-direct {v0, p0}, Ldef/ht$4;-><init>(Ldef/ht;)V

    invoke-virtual {p0, v0}, Ldef/ht;->b(Ldef/jg;)Ldef/hz;

    move-result-object v0

    return-object v0
.end method

.method public uI()J
    .locals 3

    .line 1013
    iget-object v0, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1017
    iget-object v0, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->nextLong()J

    move-result-wide v0

    .line 1018
    iget-object v2, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v2}, Ldef/kx$c;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    return-wide v0

    .line 1019
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "LongStream contains more than one element"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1014
    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "LongStream contains no element"

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public uJ()Ldef/hz;
    .locals 3

    .line 1048
    iget-object v0, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1049
    invoke-static {}, Ldef/hz;->uR()Ldef/hz;

    move-result-object v0

    return-object v0

    .line 1052
    :cond_0
    iget-object v0, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v0}, Ldef/kx$c;->nextLong()J

    move-result-wide v0

    .line 1053
    iget-object v2, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-virtual {v2}, Ldef/kx$c;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1056
    invoke-static {v0, v1}, Ldef/hz;->L(J)Ldef/hz;

    move-result-object v0

    return-object v0

    .line 1054
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "LongStream contains more than one element"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public ud()Ldef/ib;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/ib<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 317
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/ht;->aqo:Ldef/kq;

    iget-object v2, p0, Ldef/ht;->aqx:Ldef/kx$c;

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method
