.class public final Ldef/hs;
.super Ljava/lang/Object;
.source "IntStream.java"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field private static final aqs:Ldef/hs;

.field private static final aqu:Ldef/kk;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/kk<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final aqo:Ldef/kq;

.field private final aqt:Ldef/kx$b;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 23
    new-instance v0, Ldef/hs;

    new-instance v1, Ldef/hs$1;

    invoke-direct {v1}, Ldef/hs$1;-><init>()V

    invoke-direct {v0, v1}, Ldef/hs;-><init>(Ldef/kx$b;)V

    sput-object v0, Ldef/hs;->aqs:Ldef/hs;

    .line 1146
    new-instance v0, Ldef/hs$5;

    invoke-direct {v0}, Ldef/hs$5;-><init>()V

    sput-object v0, Ldef/hs;->aqu:Ldef/kk;

    return-void
.end method

.method constructor <init>(Ldef/kq;Ldef/kx$b;)V
    .locals 0

    .line 233
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 234
    iput-object p1, p0, Ldef/hs;->aqo:Ldef/kq;

    .line 235
    iput-object p2, p0, Ldef/hs;->aqt:Ldef/kx$b;

    return-void
.end method

.method private constructor <init>(Ldef/kx$b;)V
    .locals 1

    const/4 v0, 0x0

    .line 230
    invoke-direct {p0, v0, p1}, Ldef/hs;-><init>(Ldef/kq;Ldef/kx$b;)V

    return-void
.end method

.method public static a(ILdef/jb;Ldef/jf;)Ldef/hs;
    .locals 0

    .line 198
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    invoke-static {p0, p2}, Ldef/hs;->a(ILdef/jf;)Ldef/hs;

    move-result-object p0

    invoke-virtual {p0, p1}, Ldef/hs;->c(Ldef/jb;)Ldef/hs;

    move-result-object p0

    return-object p0
.end method

.method public static a(ILdef/jf;)Ldef/hs;
    .locals 2

    .line 173
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    new-instance v0, Ldef/hs;

    new-instance v1, Lcom/annimon/stream/operator/ab;

    invoke-direct {v1, p0, p1}, Lcom/annimon/stream/operator/ab;-><init>(ILdef/jf;)V

    invoke-direct {v0, v1}, Ldef/hs;-><init>(Ldef/kx$b;)V

    return-object v0
.end method

.method public static a(Ldef/hs;Ldef/hs;)Ldef/hs;
    .locals 4

    .line 220
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 222
    new-instance v0, Ldef/hs;

    new-instance v1, Lcom/annimon/stream/operator/w;

    iget-object v2, p0, Ldef/hs;->aqt:Ldef/kx$b;

    iget-object v3, p1, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-direct {v1, v2, v3}, Lcom/annimon/stream/operator/w;-><init>(Ldef/kx$b;Ldef/kx$b;)V

    invoke-direct {v0, v1}, Ldef/hs;-><init>(Ldef/kx$b;)V

    .line 223
    invoke-static {p0, p1}, Ldef/ko;->a(Ljava/io/Closeable;Ljava/io/Closeable;)Ljava/lang/Runnable;

    move-result-object p0

    invoke-virtual {v0, p0}, Ldef/hs;->k(Ljava/lang/Runnable;)Ldef/hs;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ldef/jc;)Ldef/hs;
    .locals 2

    .line 144
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    new-instance v0, Ldef/hs;

    new-instance v1, Lcom/annimon/stream/operator/aa;

    invoke-direct {v1, p0}, Lcom/annimon/stream/operator/aa;-><init>(Ldef/jc;)V

    invoke-direct {v0, v1}, Ldef/hs;-><init>(Ldef/kx$b;)V

    return-object v0
.end method

.method public static a(Ldef/kx$b;)Ldef/hs;
    .locals 1

    .line 52
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    new-instance v0, Ldef/hs;

    invoke-direct {v0, p0}, Ldef/hs;-><init>(Ldef/kx$b;)V

    return-object v0
.end method

.method public static ab(II)Ldef/hs;
    .locals 0

    if-lt p0, p1, :cond_0

    .line 109
    invoke-static {}, Ldef/hs;->uq()Ldef/hs;

    move-result-object p0

    return-object p0

    :cond_0
    add-int/lit8 p1, p1, -0x1

    .line 111
    invoke-static {p0, p1}, Ldef/hs;->ac(II)Ldef/hs;

    move-result-object p0

    return-object p0
.end method

.method public static ac(II)Ldef/hs;
    .locals 2

    if-le p0, p1, :cond_0

    .line 126
    invoke-static {}, Ldef/hs;->uq()Ldef/hs;

    move-result-object p0

    return-object p0

    :cond_0
    if-ne p0, p1, :cond_1

    .line 128
    invoke-static {p0}, Ldef/hs;->bP(I)Ldef/hs;

    move-result-object p0

    return-object p0

    .line 130
    :cond_1
    new-instance v0, Ldef/hs;

    new-instance v1, Lcom/annimon/stream/operator/ai;

    invoke-direct {v1, p0, p1}, Lcom/annimon/stream/operator/ai;-><init>(II)V

    invoke-direct {v0, v1}, Ldef/hs;-><init>(Ldef/kx$b;)V

    return-object v0
.end method

.method public static bP(I)Ldef/hs;
    .locals 4

    .line 78
    new-instance v0, Ldef/hs;

    new-instance v1, Lcom/annimon/stream/operator/u;

    const/4 v2, 0x1

    new-array v2, v2, [I

    const/4 v3, 0x0

    aput p0, v2, v3

    invoke-direct {v1, v2}, Lcom/annimon/stream/operator/u;-><init>([I)V

    invoke-direct {v0, v1}, Ldef/hs;-><init>(Ldef/kx$b;)V

    return-object v0
.end method

.method public static e(Ljava/lang/CharSequence;)Ldef/hs;
    .locals 2

    .line 94
    new-instance v0, Ldef/hs;

    new-instance v1, Lcom/annimon/stream/operator/v;

    invoke-direct {v1, p0}, Lcom/annimon/stream/operator/v;-><init>(Ljava/lang/CharSequence;)V

    invoke-direct {v0, v1}, Ldef/hs;-><init>(Ldef/kx$b;)V

    return-object v0
.end method

.method public static varargs e([I)Ldef/hs;
    .locals 2

    .line 64
    invoke-static {p0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    array-length v0, p0

    if-nez v0, :cond_0

    .line 66
    invoke-static {}, Ldef/hs;->uq()Ldef/hs;

    move-result-object p0

    return-object p0

    .line 68
    :cond_0
    new-instance v0, Ldef/hs;

    new-instance v1, Lcom/annimon/stream/operator/u;

    invoke-direct {v1, p0}, Lcom/annimon/stream/operator/u;-><init>([I)V

    invoke-direct {v0, v1}, Ldef/hs;-><init>(Ldef/kx$b;)V

    return-object v0
.end method

.method public static uq()Ldef/hs;
    .locals 1

    .line 41
    sget-object v0, Ldef/hs;->aqs:Ldef/hs;

    return-object v0
.end method


# virtual methods
.method public G(J)Ldef/hs;
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    .line 685
    invoke-static {}, Ldef/hs;->uq()Ldef/hs;

    move-result-object p1

    return-object p1

    .line 687
    :cond_0
    new-instance v0, Ldef/hs;

    iget-object v1, p0, Ldef/hs;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/ac;

    iget-object v3, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-direct {v2, v3, p1, p2}, Lcom/annimon/stream/operator/ac;-><init>(Ldef/kx$b;J)V

    invoke-direct {v0, v1, v2}, Ldef/hs;-><init>(Ldef/kq;Ldef/kx$b;)V

    return-object v0

    .line 682
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "maxSize cannot be negative"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public H(J)Ldef/hs;
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    return-object p0

    .line 719
    :cond_0
    new-instance v0, Ldef/hs;

    iget-object v1, p0, Ldef/hs;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/am;

    iget-object v3, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-direct {v2, v3, p1, p2}, Lcom/annimon/stream/operator/am;-><init>(Ldef/kx$b;J)V

    invoke-direct {v0, v1, v2}, Ldef/hs;-><init>(Ldef/kq;Ldef/kx$b;)V

    return-object v0

    .line 715
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "n cannot be negative"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Ldef/jd;)Ldef/hp;
    .locals 4

    .line 428
    new-instance v0, Ldef/hp;

    iget-object v1, p0, Ldef/hs;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/ae;

    iget-object v3, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/ae;-><init>(Ldef/kx$b;Ldef/jd;)V

    invoke-direct {v0, v1, v2}, Ldef/hp;-><init>(Ldef/kq;Ldef/kx$a;)V

    return-object v0
.end method

.method public a(ILdef/iy;)Ldef/hs;
    .locals 4

    .line 595
    invoke-static {p2}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 596
    new-instance v0, Ldef/hs;

    iget-object v1, p0, Ldef/hs;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/al;

    iget-object v3, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-direct {v2, v3, p1, p2}, Lcom/annimon/stream/operator/al;-><init>(Ldef/kx$b;ILdef/iy;)V

    invoke-direct {v0, v1, v2}, Ldef/hs;-><init>(Ldef/kq;Ldef/kx$b;)V

    return-object v0
.end method

.method public a(Ldef/iy;)Ldef/hs;
    .locals 4

    .line 568
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 569
    new-instance v0, Ldef/hs;

    iget-object v1, p0, Ldef/hs;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/ak;

    iget-object v3, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/ak;-><init>(Ldef/kx$b;Ldef/iy;)V

    invoke-direct {v0, v1, v2}, Ldef/hs;-><init>(Ldef/kq;Ldef/kx$b;)V

    return-object v0
.end method

.method public a(Ldef/iz;)Ldef/hs;
    .locals 4

    .line 544
    new-instance v0, Ldef/hs;

    iget-object v1, p0, Ldef/hs;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/ah;

    iget-object v3, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/ah;-><init>(Ldef/kx$b;Ldef/iz;)V

    invoke-direct {v0, v1, v2}, Ldef/hs;-><init>(Ldef/kq;Ldef/kx$b;)V

    return-object v0
.end method

.method public a(Ldef/jb;)Ldef/hs;
    .locals 4

    .line 349
    new-instance v0, Ldef/hs;

    iget-object v1, p0, Ldef/hs;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/y;

    iget-object v3, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/y;-><init>(Ldef/kx$b;Ldef/jb;)V

    invoke-direct {v0, v1, v2}, Ldef/hs;-><init>(Ldef/kq;Ldef/kx$b;)V

    return-object v0
.end method

.method public a(Ldef/jf;)Ldef/hs;
    .locals 4

    .line 384
    new-instance v0, Ldef/hs;

    iget-object v1, p0, Ldef/hs;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/ad;

    iget-object v3, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/ad;-><init>(Ldef/kx$b;Ldef/jf;)V

    invoke-direct {v0, v1, v2}, Ldef/hs;-><init>(Ldef/kq;Ldef/kx$b;)V

    return-object v0
.end method

.method public a(Ldef/je;)Ldef/ht;
    .locals 4

    .line 413
    new-instance v0, Ldef/ht;

    iget-object v1, p0, Ldef/hs;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/af;

    iget-object v3, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/af;-><init>(Ldef/kx$b;Ldef/je;)V

    invoke-direct {v0, v1, v2}, Ldef/ht;-><init>(Ldef/kq;Ldef/kx$c;)V

    return-object v0
.end method

.method public a(Ldef/ja;)Ldef/ib;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ja<",
            "+TR;>;)",
            "Ldef/ib<",
            "TR;>;"
        }
    .end annotation

    .line 398
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/hs;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/ag;

    iget-object v3, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/ag;-><init>(Ldef/kx$b;Ldef/ja;)V

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public a(Ldef/js;Ldef/jp;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/js<",
            "TR;>;",
            "Ldef/jp<",
            "TR;>;)TR;"
        }
    .end annotation

    .line 826
    invoke-interface {p1}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object p1

    .line 827
    :goto_0
    iget-object v0, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 828
    iget-object v0, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->nextInt()I

    move-result v0

    .line 829
    invoke-interface {p2, p1, v0}, Ldef/jp;->accept(Ljava/lang/Object;I)V

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public b(ILdef/iy;)I
    .locals 1

    .line 766
    :goto_0
    iget-object v0, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 767
    iget-object v0, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->nextInt()I

    move-result v0

    .line 768
    invoke-interface {p2, p1, v0}, Ldef/iy;->applyAsInt(II)I

    move-result p1

    goto :goto_0

    :cond_0
    return p1
.end method

.method public b(Ldef/ja;)Ldef/hs;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ja<",
            "+",
            "Ldef/hs;",
            ">;)",
            "Ldef/hs;"
        }
    .end annotation

    .line 451
    new-instance v0, Ldef/hs;

    iget-object v1, p0, Ldef/hs;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/z;

    iget-object v3, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/z;-><init>(Ldef/kx$b;Ldef/ja;)V

    invoke-direct {v0, v1, v2}, Ldef/hs;-><init>(Ldef/kq;Ldef/kx$b;)V

    return-object v0
.end method

.method public b(Ldef/jb;)Ldef/hs;
    .locals 0

    .line 363
    invoke-static {p1}, Ldef/jb$a;->k(Ldef/jb;)Ldef/jb;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/hs;->a(Ldef/jb;)Ldef/hs;

    move-result-object p1

    return-object p1
.end method

.method public b(Ldef/iy;)Ldef/hy;
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 790
    :goto_0
    iget-object v2, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v2}, Ldef/kx$b;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 791
    iget-object v2, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v2}, Ldef/kx$b;->nextInt()I

    move-result v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    move v1, v2

    goto :goto_0

    .line 797
    :cond_0
    invoke-interface {p1, v1, v2}, Ldef/iy;->applyAsInt(II)I

    move-result v1

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    .line 800
    invoke-static {v1}, Ldef/hy;->bS(I)Ldef/hy;

    move-result-object p1

    goto :goto_1

    :cond_2
    invoke-static {}, Ldef/hy;->uP()Ldef/hy;

    move-result-object p1

    :goto_1
    return-object p1
.end method

.method public b(Ldef/iz;)V
    .locals 1

    .line 731
    :goto_0
    iget-object v0, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 732
    iget-object v0, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->nextInt()I

    move-result v0

    invoke-interface {p1, v0}, Ldef/iz;->accept(I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public bQ(I)Ldef/hs;
    .locals 4

    if-lez p1, :cond_1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    return-object p0

    .line 530
    :cond_0
    new-instance v0, Ldef/hs;

    iget-object v1, p0, Ldef/hs;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/aj;

    iget-object v3, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/aj;-><init>(Ldef/kx$b;I)V

    invoke-direct {v0, v1, v2}, Ldef/hs;-><init>(Ldef/kq;Ldef/kx$b;)V

    return-object v0

    .line 528
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "stepWidth cannot be zero or negative"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public c(Ldef/jb;)Ldef/hs;
    .locals 4

    .line 615
    new-instance v0, Ldef/hs;

    iget-object v1, p0, Ldef/hs;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/ap;

    iget-object v3, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/ap;-><init>(Ldef/kx$b;Ldef/jb;)V

    invoke-direct {v0, v1, v2}, Ldef/hs;-><init>(Ldef/kq;Ldef/kx$b;)V

    return-object v0
.end method

.method public close()V
    .locals 2

    .line 1139
    iget-object v0, p0, Ldef/hs;->aqo:Ldef/kq;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/hs;->aqo:Ldef/kq;

    iget-object v0, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 1140
    iget-object v0, p0, Ldef/hs;->aqo:Ldef/kq;

    iget-object v0, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1141
    iget-object v0, p0, Ldef/hs;->aqo:Ldef/kq;

    const/4 v1, 0x0

    iput-object v1, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method public count()J
    .locals 4

    const-wide/16 v0, 0x0

    .line 893
    :goto_0
    iget-object v2, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v2}, Ldef/kx$b;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 894
    iget-object v2, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v2}, Ldef/kx$b;->nextInt()I

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method public d(Ldef/jb;)Ldef/hs;
    .locals 4

    .line 637
    new-instance v0, Ldef/hs;

    iget-object v1, p0, Ldef/hs;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/ao;

    iget-object v3, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/ao;-><init>(Ldef/kx$b;Ldef/jb;)V

    invoke-direct {v0, v1, v2}, Ldef/hs;-><init>(Ldef/kq;Ldef/kx$b;)V

    return-object v0
.end method

.method public e(Ldef/jb;)Ldef/hs;
    .locals 4

    .line 656
    new-instance v0, Ldef/hs;

    iget-object v1, p0, Ldef/hs;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/x;

    iget-object v3, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-direct {v2, v3, p1}, Lcom/annimon/stream/operator/x;-><init>(Ldef/kx$b;Ldef/jb;)V

    invoke-direct {v0, v1, v2}, Ldef/hs;-><init>(Ldef/kq;Ldef/kx$b;)V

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
            "Ldef/hs;",
            "TR;>;)TR;"
        }
    .end annotation

    .line 314
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    invoke-interface {p1, p0}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public f(Ldef/jb;)Z
    .locals 1

    .line 925
    :cond_0
    iget-object v0, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 926
    iget-object v0, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->nextInt()I

    move-result v0

    invoke-interface {p1, v0}, Ldef/jb;->test(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public g(Ljava/util/Comparator;)Ldef/hs;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "Ljava/lang/Integer;",
            ">;)",
            "Ldef/hs;"
        }
    .end annotation

    .line 507
    invoke-virtual {p0}, Ldef/hs;->ud()Ldef/ib;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/ib;->i(Ljava/util/Comparator;)Ldef/ib;

    move-result-object p1

    sget-object v0, Ldef/hs;->aqu:Ldef/kk;

    invoke-virtual {p1, v0}, Ldef/ib;->f(Ldef/kk;)Ldef/hs;

    move-result-object p1

    return-object p1
.end method

.method public g(Ldef/jb;)Z
    .locals 1

    .line 958
    :cond_0
    iget-object v0, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 959
    iget-object v0, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->nextInt()I

    move-result v0

    invoke-interface {p1, v0}, Ldef/jb;->test(I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public h(Ldef/jb;)Z
    .locals 1

    .line 991
    :cond_0
    iget-object v0, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 992
    iget-object v0, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->nextInt()I

    move-result v0

    invoke-interface {p1, v0}, Ldef/jb;->test(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public k(Ljava/lang/Runnable;)Ldef/hs;
    .locals 2

    .line 1117
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1119
    iget-object v0, p0, Ldef/hs;->aqo:Ldef/kq;

    if-nez v0, :cond_0

    .line 1120
    new-instance v0, Ldef/kq;

    invoke-direct {v0}, Ldef/kq;-><init>()V

    .line 1121
    iput-object p1, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    goto :goto_0

    .line 1123
    :cond_0
    iget-object v0, p0, Ldef/hs;->aqo:Ldef/kq;

    .line 1124
    iget-object v1, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    .line 1125
    invoke-static {v1, p1}, Ldef/ko;->a(Ljava/lang/Runnable;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object p1

    iput-object p1, v0, Ldef/kq;->ase:Ljava/lang/Runnable;

    .line 1127
    :goto_0
    new-instance p1, Ldef/hs;

    iget-object v1, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-direct {p1, v0, v1}, Ldef/hs;-><init>(Ldef/kq;Ldef/kx$b;)V

    return-object p1
.end method

.method public sum()I
    .locals 2

    const/4 v0, 0x0

    .line 841
    :goto_0
    iget-object v1, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v1}, Ldef/kx$b;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 842
    iget-object v1, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v1}, Ldef/kx$b;->nextInt()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public toArray()[I
    .locals 1

    .line 811
    iget-object v0, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-static {v0}, Ldef/kp;->b(Ldef/kx$b;)[I

    move-result-object v0

    return-object v0
.end method

.method public ud()Ldef/ib;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/ib<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 328
    new-instance v0, Ldef/ib;

    iget-object v1, p0, Ldef/hs;->aqo:Ldef/kq;

    iget-object v2, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-direct {v0, v1, v2}, Ldef/ib;-><init>(Ldef/kq;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public ur()Ldef/kx$b;
    .locals 1

    .line 244
    iget-object v0, p0, Ldef/hs;->aqt:Ldef/kx$b;

    return-object v0
.end method

.method public us()Ldef/hs;
    .locals 2

    .line 470
    invoke-virtual {p0}, Ldef/hs;->ud()Ldef/ib;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ib;->vc()Ldef/ib;

    move-result-object v0

    sget-object v1, Ldef/hs;->aqu:Ldef/kk;

    invoke-virtual {v0, v1}, Ldef/ib;->f(Ldef/kk;)Ldef/hs;

    move-result-object v0

    return-object v0
.end method

.method public ut()Ldef/hs;
    .locals 4

    .line 488
    new-instance v0, Ldef/hs;

    iget-object v1, p0, Ldef/hs;->aqo:Ldef/kq;

    new-instance v2, Lcom/annimon/stream/operator/an;

    iget-object v3, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-direct {v2, v3}, Lcom/annimon/stream/operator/an;-><init>(Ldef/kx$b;)V

    invoke-direct {v0, v1, v2}, Ldef/hs;-><init>(Ldef/kq;Ldef/kx$b;)V

    return-object v0
.end method

.method public uu()Ldef/hy;
    .locals 1

    .line 858
    new-instance v0, Ldef/hs$2;

    invoke-direct {v0, p0}, Ldef/hs$2;-><init>(Ldef/hs;)V

    invoke-virtual {p0, v0}, Ldef/hs;->b(Ldef/iy;)Ldef/hy;

    move-result-object v0

    return-object v0
.end method

.method public uv()Ldef/hy;
    .locals 1

    .line 876
    new-instance v0, Ldef/hs$3;

    invoke-direct {v0, p0}, Ldef/hs$3;-><init>(Ldef/hs;)V

    invoke-virtual {p0, v0}, Ldef/hs;->b(Ldef/iy;)Ldef/hy;

    move-result-object v0

    return-object v0
.end method

.method public uw()Ldef/hy;
    .locals 1

    .line 1008
    iget-object v0, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1009
    iget-object v0, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->nextInt()I

    move-result v0

    invoke-static {v0}, Ldef/hy;->bS(I)Ldef/hy;

    move-result-object v0

    return-object v0

    .line 1011
    :cond_0
    invoke-static {}, Ldef/hy;->uP()Ldef/hy;

    move-result-object v0

    return-object v0
.end method

.method public ux()Ldef/hy;
    .locals 1

    .line 1026
    new-instance v0, Ldef/hs$4;

    invoke-direct {v0, p0}, Ldef/hs$4;-><init>(Ldef/hs;)V

    invoke-virtual {p0, v0}, Ldef/hs;->b(Ldef/iy;)Ldef/hy;

    move-result-object v0

    return-object v0
.end method

.method public uy()I
    .locals 2

    .line 1059
    iget-object v0, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1060
    iget-object v0, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->nextInt()I

    move-result v0

    .line 1061
    iget-object v1, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v1}, Ldef/kx$b;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    .line 1062
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "IntStream contains more than one element"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1067
    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "IntStream contains no element"

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public uz()Ldef/hy;
    .locals 2

    .line 1095
    iget-object v0, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1096
    iget-object v0, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v0}, Ldef/kx$b;->nextInt()I

    move-result v0

    .line 1097
    iget-object v1, p0, Ldef/hs;->aqt:Ldef/kx$b;

    invoke-virtual {v1}, Ldef/kx$b;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1100
    invoke-static {v0}, Ldef/hy;->bS(I)Ldef/hy;

    move-result-object v0

    return-object v0

    .line 1098
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "IntStream contains more than one element"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1103
    :cond_1
    invoke-static {}, Ldef/hy;->uP()Ldef/hy;

    move-result-object v0

    return-object v0
.end method
