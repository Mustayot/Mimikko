.class public final Ldef/hp;
.super Ljava/lang/Object;
.source "DoubleStream.java"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field private static final aqm:Ldef/hp;

.field private static final aqp:Ldef/kj;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/kj<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final aqn:Ldef/kx$a;

.field private final aqo:Ldef/kq;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 25
    new-instance v0, Ldef/hp;

    new-instance v1, Ldef/hp$1;

    invoke-direct {v1}, Ldef/hp$1;-><init>()V

    invoke-direct {v0, v1}, Ldef/hp;-><init>(Ldef/kx$a;)V

    sput-object v0, Ldef/hp;->aqm:Ldef/hp;

    .line 1082
    new-instance v0, Ldef/hp$5;

    invoke-direct {v0}, Ldef/hp$5;-><init>()V

    sput-object v0, Ldef/hp;->aqp:Ldef/kj;

    return-void
.end method

.method constructor <init>(Ldef/kq;Ldef/kx$a;)V
    .locals 0

    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 179
    iput-object p1, p0, Ldef/hp;->aqo:Ldef/kq;

    .line 180
    iput-object p2, p0, Ldef/hp;->aqn:Ldef/kx$a;

    return-void
.end method

.method private constructor <init>(Ldef/kx$a;)V
    .locals 1

    const/4 v0, 0x0

    .line 175
    invoke-direct {p0, v0, p1}, Ldef/hp;-><init>(Ldef/kq;Ldef/kx$a;)V

    return-void
.end method

.method public static a(DLdef/in;Ldef/ir;)Ldef/hp;
    .locals 0

    .line 144
    invoke-static {p2}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    invoke-static {p0, p1, p3}, Ldef/hp;->a(DLdef/ir;)Ldef/hp;

    move-result-object p0

    invoke-virtual {p0, p2}, Ldef/hp;->c(Ldef/in;)Ldef/hp;

    move-result-object p0

    return-object p0
.end method

.method public static a(DLdef/ir;)Ldef/hp;
    .locals 2

    .line 119
    invoke-static {p2}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    new-instance v0, Ldef/hp;

    new-instance v1, Lcom/annimon/stream/operator/g;

    invoke-direct {v1, p0, p1, p2}, Lcom/annimon/stream/operator/g;-><init>(DLdef/ir;)V

    invoke-direct {v0, v1}, Ldef/hp;-><init>(Ldef/kx$a;)V

    return-object v0
.end method

.method public static a(Ldef/hp;Ldef/hp;)Ldef/hp;
    .locals 4

    .line 164
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    new-instance v0, Ldef/hp;

    new-instance v1, Lcom/annimon/stream/operator/b;

    iget-object v2, p0, Ldef/hp;->aqn:Ldef/kx$a;

    iget-object v3, p1, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-direct {v1, v2, v3}, Lcom/annimon/stream/operator/b;-><init>(Ldef/kx$a;Ldef/kx$a;)V

    invoke-direct {v0, v1}, Ldef/hp;-><init>(Ldef/kx$a;)V

    .line 167
    invoke-static {p0, p1}, Ldef/ko;->a(Ljava/io/Closeable;Ljava/io/Closeable;)Ljava/lang/Runnable;

    move-result-object p0

    invoke-virtual {v0, p0}, Ldef/hp;->j(Ljava/lang/Runnable;)Ldef/hp;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/io;)Ldef/hp;
    .locals 2

    .line 92
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    new-instance v0, Ldef/hp;

    new-instance v1, Lcom/annimon/stream/operator/f;

    invoke-direct {v1, p0}, Lcom/annimon/stream/operator/f;-><init>(Ldef/io;)V

    invoke-direct {v0, v1}, Ldef/hp;-><init>(Ldef/kx$a;)V

    return-object v0
.end method

.method public static a(Ldef/kx$a;)Ldef/hp;
    .locals 1

    .line 55
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    new-instance v0, Ldef/hp;

    invoke-direct {v0, p0}, Ldef/hp;-><init>(Ldef/kx$a;)V

    return-object v0
.end method

.method public static varargs b([D)Ldef/hp;
    .locals 2

    .line 67
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    array-length v0, p0

    if-nez v0, :cond_0

    .line 69
    invoke-static {}, Ldef/hp;->ub()Ldef/hp;

    move-result-object p0

    return-object p0

    .line 71
    :cond_0
    new-instance v0, Ldef/hp;

    new-instance v1, Lcom/annimon/stream/operator/a;

    invoke-direct {v1, p0}, Lcom/annimon/stream/operator/a;-><init>([D)V

    invoke-direct {v0, v1}, Ldef/hp;-><init>(Ldef/kx$a;)V

    return-object v0
.end method

.method public static e(D)Ldef/hp;
    .locals 4

    .line 81
    new-instance v0, Ldef/hp;

    new-instance v1, Lcom/annimon/stream/operator/a;

    const/4 v2, 0x1

    new-array v2, v2, [D

    const/4 v3, 0x0

    aput-wide p0, v2, v3

    invoke-direct {v1, v2}, Lcom/annimon/stream/operator/a;-><init>([D)V

    invoke-direct {v0, v1}, Ldef/hp;-><init>(Ldef/kx$a;)V

    return-object v0
.end method

.method public static ub()Ldef/hp;
    .locals 1

    .line 44
    sget-object v0, Ldef/hp;->aqm:Ldef/hp;

    return-object v0
.end method


# virtual methods
.method public E(J)Ldef/hp;
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    .line 624
    invoke-static {}, Ldef/hp;->ub()Ldef/hp;

    move-result-object p1

    return-object p1

    .line 625
    :cond_0
    new-instance v0, Ldef/hp;

    iget-object v1, p0, Ldef/hp;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/h;

    iget-object v3, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-direct {v2, v3, p1, p2}, Lcom/annimon/stream/operator/h;-><init>(Ldef/kx$a;J)V

    invoke-direct {v0, v1, v2}, Ldef/hp;-><init>(Ldef/kq;Ldef/kx$a;)V

    return-object v0

    .line 623
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "maxSize cannot be negative"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public F(J)Ldef/hp;
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    return-object p0

    .line 653
    :cond_0
    new-instance v0, Ldef/hp;

    iget-object v1, p0, Ldef/hp;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/q;

    iget-object v3, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-direct {v2, v3, p1, p2}, Lcom/annimon/stream/operator/q;-><init>(Ldef/kx$a;J)V

    invoke-direct {v0, v1, v2}, Ldef/hp;-><init>(Ldef/kq;Ldef/kx$a;)V

    return-object v0

    .line 651
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "n cannot be negative"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(DLdef/ik;)Ldef/hp;
    .locals 4

    .line 537
    invoke-static {p3}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 538
    new-instance v0, Ldef/hp;

    iget-object v1, p0, Ldef/hp;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/p;

    iget-object v3, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-direct {v2, v3, p1, p2, p3}, Lcom/annimon/stream/operator/p;-><init>(Ldef/kx$a;DLdef/ik;)V

    invoke-direct {v0, v1, v2}, Ldef/hp;-><init>(Ldef/kq;Ldef/kx$a;)V

    return-object v0
.end method

.method public a(Ldef/ik;)Ldef/hp;
    .locals 4

    .line 510
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 511
    new-instance v0, Ldef/hp;

    iget-object v1, p0, Ldef/hp;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/o;

    iget-object v3, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/o;-><init>(Ldef/kx$a;Ldef/ik;)V

    invoke-direct {v0, v1, v2}, Ldef/hp;-><init>(Ldef/kq;Ldef/kx$a;)V

    return-object v0
.end method

.method public a(Ldef/il;)Ldef/hp;
    .locals 4

    .line 486
    new-instance v0, Ldef/hp;

    iget-object v1, p0, Ldef/hp;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/m;

    iget-object v3, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/m;-><init>(Ldef/kx$a;Ldef/il;)V

    invoke-direct {v0, v1, v2}, Ldef/hp;-><init>(Ldef/kq;Ldef/kx$a;)V

    return-object v0
.end method

.method public a(Ldef/in;)Ldef/hp;
    .locals 4

    .line 302
    new-instance v0, Ldef/hp;

    iget-object v1, p0, Ldef/hp;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/d;

    iget-object v3, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/d;-><init>(Ldef/kx$a;Ldef/in;)V

    invoke-direct {v0, v1, v2}, Ldef/hp;-><init>(Ldef/kq;Ldef/kx$a;)V

    return-object v0
.end method

.method public a(Ldef/ir;)Ldef/hp;
    .locals 4

    .line 335
    new-instance v0, Ldef/hp;

    iget-object v1, p0, Ldef/hp;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/i;

    iget-object v3, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/i;-><init>(Ldef/kx$a;Ldef/ir;)V

    invoke-direct {v0, v1, v2}, Ldef/hp;-><init>(Ldef/kq;Ldef/kx$a;)V

    return-object v0
.end method

.method public a(Ldef/ip;)Ldef/hs;
    .locals 4

    .line 362
    new-instance v0, Ldef/hs;

    iget-object v1, p0, Ldef/hp;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/j;

    iget-object v3, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/j;-><init>(Ldef/kx$a;Ldef/ip;)V

    invoke-direct {v0, v1, v2}, Ldef/hs;-><init>(Ldef/kq;Ldef/kx$b;)V

    return-object v0
.end method

.method public a(Ldef/iq;)Ldef/ht;
    .locals 4

    .line 375
    new-instance v0, Ldef/ht;

    iget-object v1, p0, Ldef/hp;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/k;

    iget-object v3, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/k;-><init>(Ldef/kx$a;Ldef/iq;)V

    invoke-direct {v0, v1, v2}, Ldef/ht;-><init>(Ldef/kq;Ldef/kx$c;)V

    return-object v0
.end method

.method public a(Ldef/im;)Ldef/ib;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/im<",
            "+TR;>;)",
            "Ldef/ib<",
            "TR;>;"
        }
    .end annotation

    .line 349
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/hp;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/l;

    iget-object v3, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/l;-><init>(Ldef/kx$a;Ldef/im;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public a(Ldef/js;Ldef/jo;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/js<",
            "TR;>;",
            "Ldef/jo<",
            "TR;>;)TR;"
        }
    .end annotation

    .line 756
    invoke-interface {p1}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object p1

    .line 757
    :goto_0
    iget-object v0, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 758
    iget-object v0, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->nextDouble()D

    move-result-wide v0

    .line 759
    invoke-interface {p2, p1, v0, v1}, Ldef/jo;->accept(Ljava/lang/Object;D)V

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public b(DLdef/ik;)D
    .locals 2

    .line 698
    :goto_0
    iget-object v0, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 699
    iget-object v0, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->nextDouble()D

    move-result-wide v0

    .line 700
    invoke-interface {p3, p1, p2, v0, v1}, Ldef/ik;->applyAsDouble(DD)D

    move-result-wide p1

    goto :goto_0

    :cond_0
    return-wide p1
.end method

.method public b(Ldef/im;)Ldef/hp;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/im<",
            "+",
            "Ldef/hp;",
            ">;)",
            "Ldef/hp;"
        }
    .end annotation

    .line 397
    new-instance v0, Ldef/hp;

    iget-object v1, p0, Ldef/hp;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/e;

    iget-object v3, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/e;-><init>(Ldef/kx$a;Ldef/im;)V

    invoke-direct {v0, v1, v2}, Ldef/hp;-><init>(Ldef/kq;Ldef/kx$a;)V

    return-object v0
.end method

.method public b(Ldef/in;)Ldef/hp;
    .locals 0

    .line 314
    invoke-static {p1}, Ldef/in$a;->k(Ldef/in;)Ldef/in;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/hp;->a(Ldef/in;)Ldef/hp;

    move-result-object p1

    return-object p1
.end method

.method public b(Ldef/ik;)Ldef/hx;
    .locals 5

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    .line 721
    :goto_0
    iget-object v3, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v3}, Ldef/kx$a;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 722
    iget-object v3, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v3}, Ldef/kx$a;->nextDouble()D

    move-result-wide v3

    if-nez v0, :cond_0

    const/4 v0, 0x1

    move-wide v1, v3

    goto :goto_0

    .line 727
    :cond_0
    invoke-interface {p1, v1, v2, v3, v4}, Ldef/ik;->applyAsDouble(DD)D

    move-result-wide v1

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    .line 730
    invoke-static {v1, v2}, Ldef/hx;->f(D)Ldef/hx;

    move-result-object p1

    goto :goto_1

    :cond_2
    invoke-static {}, Ldef/hx;->uN()Ldef/hx;

    move-result-object p1

    :goto_1
    return-object p1
.end method

.method public b(Ldef/il;)V
    .locals 2

    .line 664
    :goto_0
    iget-object v0, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 665
    iget-object v0, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->nextDouble()D

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Ldef/il;->accept(D)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bO(I)Ldef/hp;
    .locals 4

    if-lez p1, :cond_1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    return-object p0

    .line 474
    :cond_0
    new-instance v0, Ldef/hp;

    iget-object v1, p0, Ldef/hp;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/n;

    iget-object v3, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/n;-><init>(Ldef/kx$a;I)V

    invoke-direct {v0, v1, v2}, Ldef/hp;-><init>(Ldef/kq;Ldef/kx$a;)V

    return-object v0

    .line 472
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "stepWidth cannot be zero or negative"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public c(Ldef/in;)Ldef/hp;
    .locals 4

    .line 557
    new-instance v0, Ldef/hp;

    iget-object v1, p0, Ldef/hp;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/t;

    iget-object v3, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/t;-><init>(Ldef/kx$a;Ldef/in;)V

    invoke-direct {v0, v1, v2}, Ldef/hp;-><init>(Ldef/kq;Ldef/kx$a;)V

    return-object v0
.end method

.method public close()V
    .locals 2

    .line 1075
    iget-object v0, p0, Ldef/hp;->aqo:Ldef/kq;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/hp;->aqo:Ldef/kq;

    iget-object v0, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 1076
    iget-object v0, p0, Ldef/hp;->aqo:Ldef/kq;

    iget-object v0, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1077
    iget-object v0, p0, Ldef/hp;->aqo:Ldef/kq;

    const/4 v1, 0x0

    iput-object v1, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method public count()J
    .locals 4

    const-wide/16 v0, 0x0

    .line 820
    :goto_0
    iget-object v2, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v2}, Ldef/kx$a;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 821
    iget-object v2, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v2}, Ldef/kx$a;->nextDouble()D

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method public d(Ldef/in;)Ldef/hp;
    .locals 4

    .line 579
    new-instance v0, Ldef/hp;

    iget-object v1, p0, Ldef/hp;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/s;

    iget-object v3, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/s;-><init>(Ldef/kx$a;Ldef/in;)V

    invoke-direct {v0, v1, v2}, Ldef/hp;-><init>(Ldef/kq;Ldef/kx$a;)V

    return-object v0
.end method

.method public e(Ldef/in;)Ldef/hp;
    .locals 4

    .line 598
    new-instance v0, Ldef/hp;

    iget-object v1, p0, Ldef/hp;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/c;

    iget-object v3, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/c;-><init>(Ldef/kx$a;Ldef/in;)V

    invoke-direct {v0, v1, v2}, Ldef/hp;-><init>(Ldef/kq;Ldef/kx$a;)V

    return-object v0
.end method

.method public f(Ljava/util/Comparator;)Ldef/hp;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "Ljava/lang/Double;",
            ">;)",
            "Ldef/hp;"
        }
    .end annotation

    .line 451
    invoke-virtual {p0}, Ldef/hp;->ud()Ldef/ib;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/ib;->i(Ljava/util/Comparator;)Ldef/ib;

    move-result-object p1

    sget-object v0, Ldef/hp;->aqp:Ldef/kj;

    invoke-virtual {p1, v0}, Ldef/ib;->f(Ldef/kj;)Ldef/hp;

    move-result-object p1

    return-object p1
.end method

.method public f(Ldef/is;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "Ldef/hp;",
            "TR;>;)TR;"
        }
    .end annotation

    .line 269
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    invoke-interface {p1, p0}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public f(Ldef/in;)Z
    .locals 2

    .line 869
    :cond_0
    iget-object v0, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 870
    iget-object v0, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->nextDouble()D

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Ldef/in;->test(D)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public g(Ldef/in;)Z
    .locals 2

    .line 900
    :cond_0
    iget-object v0, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 901
    iget-object v0, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->nextDouble()D

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Ldef/in;->test(D)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public h(Ldef/in;)Z
    .locals 2

    .line 931
    :cond_0
    iget-object v0, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 932
    iget-object v0, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->nextDouble()D

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Ldef/in;->test(D)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public j(Ljava/lang/Runnable;)Ldef/hp;
    .locals 2

    .line 1053
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1055
    iget-object v0, p0, Ldef/hp;->aqo:Ldef/kq;

    if-nez v0, :cond_0

    .line 1056
    new-instance v0, Ldef/kq;

    invoke-direct {v0}, Ldef/kq;-><init>()V

    .line 1057
    iput-object p1, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    goto :goto_0

    .line 1059
    :cond_0
    iget-object v0, p0, Ldef/hp;->aqo:Ldef/kq;

    .line 1060
    iget-object v1, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    .line 1061
    invoke-static {v1, p1}, Ldef/ko;->a(Ljava/lang/Runnable;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object p1

    iput-object p1, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    .line 1063
    :goto_0
    new-instance p1, Ldef/hp;

    iget-object v1, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-direct {p1, v0, v1}, Ldef/hp;-><init>(Ldef/kq;Ldef/kx$a;)V

    return-object p1
.end method

.method public sum()D
    .locals 4

    const-wide/16 v0, 0x0

    .line 771
    :goto_0
    iget-object v2, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v2}, Ldef/kx$a;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 772
    iget-object v2, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v2}, Ldef/kx$a;->nextDouble()D

    move-result-wide v2

    add-double/2addr v0, v2

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method public toArray()[D
    .locals 1

    .line 741
    iget-object v0, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-static {v0}, Ldef/kp;->b(Ldef/kx$a;)[D

    move-result-object v0

    return-object v0
.end method

.method public uc()Ldef/kx$a;
    .locals 1

    .line 189
    iget-object v0, p0, Ldef/hp;->aqn:Ldef/kx$a;

    return-object v0
.end method

.method public ud()Ldef/ib;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/ib<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 283
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/hp;->aqo:Ldef/kq;

    iget-object v2, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public ue()Ldef/hp;
    .locals 2

    .line 414
    invoke-virtual {p0}, Ldef/hp;->ud()Ldef/ib;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ib;->vc()Ldef/ib;

    move-result-object v0

    sget-object v1, Ldef/hp;->aqp:Ldef/kj;

    invoke-virtual {v0, v1}, Ldef/ib;->f(Ldef/kj;)Ldef/hp;

    move-result-object v0

    return-object v0
.end method

.method public uf()Ldef/hp;
    .locals 4

    .line 431
    new-instance v0, Ldef/hp;

    iget-object v1, p0, Ldef/hp;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/r;

    iget-object v3, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-direct {v2, v3}, Lcom/annimon/stream/operator/r;-><init>(Ldef/kx$a;)V

    invoke-direct {v0, v1, v2}, Ldef/hp;-><init>(Ldef/kq;Ldef/kx$a;)V

    return-object v0
.end method

.method public ug()Ldef/hx;
    .locals 1

    .line 786
    new-instance v0, Ldef/hp$2;

    invoke-direct {v0, p0}, Ldef/hp$2;-><init>(Ldef/hp;)V

    invoke-virtual {p0, v0}, Ldef/hp;->b(Ldef/ik;)Ldef/hx;

    move-result-object v0

    return-object v0
.end method

.method public uh()Ldef/hx;
    .locals 1

    .line 803
    new-instance v0, Ldef/hp$3;

    invoke-direct {v0, p0}, Ldef/hp$3;-><init>(Ldef/hp;)V

    invoke-virtual {p0, v0}, Ldef/hp;->b(Ldef/ik;)Ldef/hx;

    move-result-object v0

    return-object v0
.end method

.method public ui()Ldef/hx;
    .locals 8

    const-wide/16 v0, 0x0

    const-wide/16 v2, 0x0

    move-wide v4, v0

    .line 837
    :goto_0
    iget-object v6, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v6}, Ldef/kx$a;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 838
    iget-object v6, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v6}, Ldef/kx$a;->nextDouble()D

    move-result-wide v6

    add-double/2addr v2, v6

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    goto :goto_0

    :cond_0
    cmp-long v6, v4, v0

    if-nez v6, :cond_1

    .line 841
    invoke-static {}, Ldef/hx;->uN()Ldef/hx;

    move-result-object v0

    return-object v0

    :cond_1
    long-to-double v0, v4

    .line 842
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v0

    invoke-static {v2, v3}, Ldef/hx;->f(D)Ldef/hx;

    move-result-object v0

    return-object v0
.end method

.method public uj()Ldef/hx;
    .locals 2

    .line 948
    iget-object v0, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 949
    iget-object v0, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->nextDouble()D

    move-result-wide v0

    invoke-static {v0, v1}, Ldef/hx;->f(D)Ldef/hx;

    move-result-object v0

    return-object v0

    .line 951
    :cond_0
    invoke-static {}, Ldef/hx;->uN()Ldef/hx;

    move-result-object v0

    return-object v0
.end method

.method public uk()Ldef/hx;
    .locals 1

    .line 965
    new-instance v0, Ldef/hp$4;

    invoke-direct {v0, p0}, Ldef/hp$4;-><init>(Ldef/hp;)V

    invoke-virtual {p0, v0}, Ldef/hp;->b(Ldef/ik;)Ldef/hx;

    move-result-object v0

    return-object v0
.end method

.method public ul()D
    .locals 3

    .line 997
    iget-object v0, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1001
    iget-object v0, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->nextDouble()D

    move-result-wide v0

    .line 1002
    iget-object v2, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v2}, Ldef/kx$a;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    return-wide v0

    .line 1003
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "DoubleStream contains more than one element"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 998
    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "DoubleStream contains no element"

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public um()Ldef/hx;
    .locals 3

    .line 1032
    iget-object v0, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1033
    invoke-static {}, Ldef/hx;->uN()Ldef/hx;

    move-result-object v0

    return-object v0

    .line 1036
    :cond_0
    iget-object v0, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v0}, Ldef/kx$a;->nextDouble()D

    move-result-wide v0

    .line 1037
    iget-object v2, p0, Ldef/hp;->aqn:Ldef/kx$a;

    invoke-virtual {v2}, Ldef/kx$a;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1040
    invoke-static {v0, v1}, Ldef/hx;->f(D)Ldef/hx;

    move-result-object v0

    return-object v0

    .line 1038
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "DoubleStream contains more than one element"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
