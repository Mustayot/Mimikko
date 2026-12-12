.class public final Ldef/hx;
.super Ljava/lang/Object;
.source "OptionalDouble.java"


# static fields
.field private static final aqF:Ldef/hx;


# instance fields
.field private final aqE:Z

.field private final value:D


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    new-instance v0, Ldef/hx;

    invoke-direct {v0}, Ldef/hx;-><init>()V

    sput-object v0, Ldef/hx;->aqF:Ldef/hx;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput-boolean v0, p0, Ldef/hx;->aqE:Z

    const-wide/16 v0, 0x0

    .line 50
    iput-wide v0, p0, Ldef/hx;->value:D

    return-void
.end method

.method private constructor <init>(D)V
    .locals 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 54
    iput-boolean v0, p0, Ldef/hx;->aqE:Z

    .line 55
    iput-wide p1, p0, Ldef/hx;->value:D

    return-void
.end method

.method public static f(D)Ldef/hx;
    .locals 1

    .line 41
    new-instance v0, Ldef/hx;

    invoke-direct {v0, p0, p1}, Ldef/hx;-><init>(D)V

    return-object v0
.end method

.method public static uN()Ldef/hx;
    .locals 1

    .line 31
    sget-object v0, Ldef/hx;->aqF:Ldef/hx;

    return-object v0
.end method


# virtual methods
.method public a(Ldef/il;Ljava/lang/Runnable;)V
    .locals 2

    .line 103
    iget-boolean v0, p0, Ldef/hx;->aqE:Z

    if-eqz v0, :cond_0

    .line 104
    iget-wide v0, p0, Ldef/hx;->value:D

    invoke-interface {p1, v0, v1}, Ldef/il;->accept(D)V

    goto :goto_0

    .line 106
    :cond_0
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    :goto_0
    return-void
.end method

.method public b(Ldef/io;)D
    .locals 2

    .line 290
    iget-boolean v0, p0, Ldef/hx;->aqE:Z

    if-eqz v0, :cond_0

    iget-wide v0, p0, Ldef/hx;->value:D

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ldef/io;->getAsDouble()D

    move-result-wide v0

    :goto_0
    return-wide v0
.end method

.method public b(Ldef/ir;)Ldef/hx;
    .locals 2

    .line 184
    invoke-virtual {p0}, Ldef/hx;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 185
    invoke-static {}, Ldef/hx;->uN()Ldef/hx;

    move-result-object p1

    return-object p1

    .line 187
    :cond_0
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    iget-wide v0, p0, Ldef/hx;->value:D

    invoke-interface {p1, v0, v1}, Ldef/ir;->applyAsDouble(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ldef/hx;->f(D)Ldef/hx;

    move-result-object p1

    return-object p1
.end method

.method public b(Ldef/ip;)Ldef/hy;
    .locals 2

    .line 219
    invoke-virtual {p0}, Ldef/hx;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 220
    invoke-static {}, Ldef/hy;->uP()Ldef/hy;

    move-result-object p1

    return-object p1

    .line 222
    :cond_0
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 223
    iget-wide v0, p0, Ldef/hx;->value:D

    invoke-interface {p1, v0, v1}, Ldef/ip;->applyAsInt(D)I

    move-result p1

    invoke-static {p1}, Ldef/hy;->bS(I)Ldef/hy;

    move-result-object p1

    return-object p1
.end method

.method public b(Ldef/iq;)Ldef/hz;
    .locals 2

    .line 236
    invoke-virtual {p0}, Ldef/hx;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 237
    invoke-static {}, Ldef/hz;->uR()Ldef/hz;

    move-result-object p1

    return-object p1

    .line 239
    :cond_0
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    iget-wide v0, p0, Ldef/hx;->value:D

    invoke-interface {p1, v0, v1}, Ldef/iq;->applyAsLong(D)J

    move-result-wide v0

    invoke-static {v0, v1}, Ldef/hz;->L(J)Ldef/hz;

    move-result-object p1

    return-object p1
.end method

.method public c(Ldef/im;)Ldef/hv;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/im<",
            "TU;>;)",
            "Ldef/hv<",
            "TU;>;"
        }
    .end annotation

    .line 202
    invoke-virtual {p0}, Ldef/hx;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 203
    invoke-static {}, Ldef/hv;->uK()Ldef/hv;

    move-result-object p1

    return-object p1

    .line 205
    :cond_0
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    iget-wide v0, p0, Ldef/hx;->value:D

    invoke-interface {p1, v0, v1}, Ldef/im;->apply(D)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ldef/hv;->u(Ljava/lang/Object;)Ldef/hv;

    move-result-object p1

    return-object p1
.end method

.method public c(Ldef/il;)V
    .locals 2

    .line 88
    iget-boolean v0, p0, Ldef/hx;->aqE:Z

    if-eqz v0, :cond_0

    .line 89
    iget-wide v0, p0, Ldef/hx;->value:D

    invoke-interface {p1, v0, v1}, Ldef/il;->accept(D)V

    :cond_0
    return-void
.end method

.method public d(Ldef/il;)Ldef/hx;
    .locals 0

    .line 119
    invoke-virtual {p0, p1}, Ldef/hx;->c(Ldef/il;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 312
    :cond_0
    instance-of v1, p1, Ldef/hx;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 316
    :cond_1
    check-cast p1, Ldef/hx;

    .line 317
    iget-boolean v1, p0, Ldef/hx;->aqE:Z

    if-eqz v1, :cond_2

    iget-boolean v1, p1, Ldef/hx;->aqE:Z

    if-eqz v1, :cond_2

    iget-wide v3, p0, Ldef/hx;->value:D

    iget-wide v5, p1, Ldef/hx;->value:D

    .line 318
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_2
    iget-boolean v1, p0, Ldef/hx;->aqE:Z

    iget-boolean p1, p1, Ldef/hx;->aqE:Z

    if-ne v1, p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public f(Ldef/is;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "Ldef/hx;",
            "TR;>;)TR;"
        }
    .end annotation

    .line 146
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    invoke-interface {p1, p0}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getAsDouble()D
    .locals 2

    .line 66
    iget-boolean v0, p0, Ldef/hx;->aqE:Z

    if-eqz v0, :cond_0

    .line 69
    iget-wide v0, p0, Ldef/hx;->value:D

    return-wide v0

    .line 67
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "No value present"

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public hashCode()I
    .locals 2

    .line 324
    iget-boolean v0, p0, Ldef/hx;->aqE:Z

    if-eqz v0, :cond_0

    iget-wide v0, p0, Ldef/hx;->value:D

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-static {v0}, Ldef/hu;->hashCode(Ljava/lang/Object;)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public i(Ldef/in;)Ldef/hx;
    .locals 2

    .line 158
    invoke-virtual {p0}, Ldef/hx;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 159
    :cond_0
    iget-wide v0, p0, Ldef/hx;->value:D

    invoke-interface {p1, v0, v1}, Ldef/in;->test(D)Z

    move-result p1

    if-eqz p1, :cond_1

    move-object p1, p0

    goto :goto_0

    :cond_1
    invoke-static {}, Ldef/hx;->uN()Ldef/hx;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public i(Ldef/js;)Ldef/hx;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/js<",
            "Ldef/hx;",
            ">;)",
            "Ldef/hx;"
        }
    .end annotation

    .line 267
    invoke-virtual {p0}, Ldef/hx;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 268
    :cond_0
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    invoke-interface {p1}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/hx;

    return-object p1
.end method

.method public isPresent()Z
    .locals 1

    .line 78
    iget-boolean v0, p0, Ldef/hx;->aqE:Z

    return v0
.end method

.method public j(Ldef/js;)D
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<X:",
            "Ljava/lang/Throwable;",
            ">(",
            "Ldef/js<",
            "TX;>;)D^TX;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 302
    iget-boolean v0, p0, Ldef/hx;->aqE:Z

    if-eqz v0, :cond_0

    .line 303
    iget-wide v0, p0, Ldef/hx;->value:D

    return-wide v0

    .line 305
    :cond_0
    invoke-interface {p1}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method

.method public j(Ldef/in;)Ldef/hx;
    .locals 0

    .line 171
    invoke-static {p1}, Ldef/in$a;->k(Ldef/in;)Ldef/in;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/hx;->i(Ldef/in;)Ldef/hx;

    move-result-object p1

    return-object p1
.end method

.method public o(Ljava/lang/Runnable;)Ldef/hx;
    .locals 1

    .line 130
    invoke-virtual {p0}, Ldef/hx;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 131
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-object p0
.end method

.method public orElse(D)D
    .locals 1

    .line 279
    iget-boolean v0, p0, Ldef/hx;->aqE:Z

    if-eqz v0, :cond_0

    iget-wide p1, p0, Ldef/hx;->value:D

    :cond_0
    return-wide p1
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 329
    iget-boolean v0, p0, Ldef/hx;->aqE:Z

    if-eqz v0, :cond_0

    const-string v0, "OptionalDouble[%s]"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-wide v3, p0, Ldef/hx;->value:D

    .line 330
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "OptionalDouble.empty"

    :goto_0
    return-object v0
.end method

.method public uO()Ldef/hp;
    .locals 2

    .line 250
    invoke-virtual {p0}, Ldef/hx;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 251
    invoke-static {}, Ldef/hp;->ub()Ldef/hp;

    move-result-object v0

    return-object v0

    .line 253
    :cond_0
    iget-wide v0, p0, Ldef/hx;->value:D

    invoke-static {v0, v1}, Ldef/hp;->e(D)Ldef/hp;

    move-result-object v0

    return-object v0
.end method
