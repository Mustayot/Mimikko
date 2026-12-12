.class public final Ldef/ia;
.super Ljava/lang/Object;
.source "RandomCompat.java"


# instance fields
.field private final random:Ljava/util/Random;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Ldef/ia;->random:Ljava/util/Random;

    return-void
.end method

.method public constructor <init>(J)V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0, p1, p2}, Ljava/util/Random;-><init>(J)V

    iput-object v0, p0, Ldef/ia;->random:Ljava/util/Random;

    return-void
.end method

.method public constructor <init>(Ljava/util/Random;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Ldef/ia;->random:Ljava/util/Random;

    return-void
.end method

.method static synthetic a(Ldef/ia;)Ljava/util/Random;
    .locals 0

    .line 12
    iget-object p0, p0, Ldef/ia;->random:Ljava/util/Random;

    return-object p0
.end method


# virtual methods
.method public M(J)Ldef/hs;
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    .line 65
    invoke-static {}, Ldef/hs;->uq()Ldef/hs;

    move-result-object p1

    return-object p1

    .line 67
    :cond_0
    invoke-virtual {p0}, Ldef/ia;->uU()Ldef/hs;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ldef/hs;->G(J)Ldef/hs;

    move-result-object p1

    return-object p1

    .line 63
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public N(J)Ldef/ht;
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    .line 86
    invoke-static {}, Ldef/ht;->uA()Ldef/ht;

    move-result-object p1

    return-object p1

    .line 88
    :cond_0
    invoke-virtual {p0}, Ldef/ia;->uV()Ldef/ht;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ldef/ht;->J(J)Ldef/ht;

    move-result-object p1

    return-object p1

    .line 84
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public O(J)Ldef/hp;
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    .line 107
    invoke-static {}, Ldef/hp;->ub()Ldef/hp;

    move-result-object p1

    return-object p1

    .line 109
    :cond_0
    invoke-virtual {p0}, Ldef/ia;->uW()Ldef/hp;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ldef/hp;->E(J)Ldef/hp;

    move-result-object p1

    return-object p1

    .line 105
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public a(JDD)Ldef/hp;
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    .line 230
    invoke-static {}, Ldef/hp;->ub()Ldef/hp;

    move-result-object p1

    return-object p1

    .line 232
    :cond_0
    invoke-virtual {p0, p3, p4, p5, p6}, Ldef/ia;->e(DD)Ldef/hp;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Ldef/hp;->E(J)Ldef/hp;

    move-result-object p1

    return-object p1

    .line 228
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public a(JII)Ldef/hs;
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    .line 184
    invoke-static {}, Ldef/hs;->uq()Ldef/hs;

    move-result-object p1

    return-object p1

    .line 186
    :cond_0
    invoke-virtual {p0, p3, p4}, Ldef/ia;->ae(II)Ldef/hs;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Ldef/hs;->G(J)Ldef/hs;

    move-result-object p1

    return-object p1

    .line 182
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public ae(II)Ldef/hs;
    .locals 1

    if-ge p1, p2, :cond_0

    .line 250
    new-instance v0, Ldef/ia$4;

    invoke-direct {v0, p0, p2, p1}, Ldef/ia$4;-><init>(Ldef/ia;II)V

    invoke-static {v0}, Ldef/hs;->a(Ldef/jc;)Ldef/hs;

    move-result-object p1

    return-object p1

    .line 248
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public b(JJJ)Ldef/ht;
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    .line 207
    invoke-static {}, Ldef/ht;->uA()Ldef/ht;

    move-result-object p1

    return-object p1

    .line 209
    :cond_0
    invoke-virtual {p0, p3, p4, p5, p6}, Ldef/ia;->h(JJ)Ldef/ht;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Ldef/ht;->J(J)Ldef/ht;

    move-result-object p1

    return-object p1

    .line 205
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public e(DD)Ldef/hp;
    .locals 7

    cmpl-double v0, p1, p3

    if-gez v0, :cond_0

    .line 328
    new-instance v0, Ldef/ia$6;

    move-object v1, v0

    move-object v2, p0

    move-wide v3, p3

    move-wide v5, p1

    invoke-direct/range {v1 .. v6}, Ldef/ia$6;-><init>(Ldef/ia;DD)V

    invoke-static {v0}, Ldef/hp;->a(Ldef/io;)Ldef/hp;

    move-result-object p1

    return-object p1

    .line 326
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public h(JJ)Ldef/ht;
    .locals 7

    cmp-long v0, p1, p3

    if-gez v0, :cond_0

    .line 284
    new-instance v0, Ldef/ia$5;

    move-object v1, v0

    move-object v2, p0

    move-wide v3, p3

    move-wide v5, p1

    invoke-direct/range {v1 .. v6}, Ldef/ia$5;-><init>(Ldef/ia;JJ)V

    invoke-static {v0}, Ldef/ht;->a(Ldef/jk;)Ldef/ht;

    move-result-object p1

    return-object p1

    .line 282
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public uT()Ljava/util/Random;
    .locals 1

    .line 47
    iget-object v0, p0, Ldef/ia;->random:Ljava/util/Random;

    return-object v0
.end method

.method public uU()Ldef/hs;
    .locals 1

    .line 123
    new-instance v0, Ldef/ia$1;

    invoke-direct {v0, p0}, Ldef/ia$1;-><init>(Ldef/ia;)V

    invoke-static {v0}, Ldef/hs;->a(Ldef/jc;)Ldef/hs;

    move-result-object v0

    return-object v0
.end method

.method public uV()Ldef/ht;
    .locals 1

    .line 141
    new-instance v0, Ldef/ia$2;

    invoke-direct {v0, p0}, Ldef/ia$2;-><init>(Ldef/ia;)V

    invoke-static {v0}, Ldef/ht;->a(Ldef/jk;)Ldef/ht;

    move-result-object v0

    return-object v0
.end method

.method public uW()Ldef/hp;
    .locals 1

    .line 159
    new-instance v0, Ldef/ia$3;

    invoke-direct {v0, p0}, Ldef/ia$3;-><init>(Ldef/ia;)V

    invoke-static {v0}, Ldef/hp;->a(Ldef/io;)Ldef/hp;

    move-result-object v0

    return-object v0
.end method
