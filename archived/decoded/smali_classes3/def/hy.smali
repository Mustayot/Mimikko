.class public final Ldef/hy;
.super Ljava/lang/Object;
.source "OptionalInt.java"


# static fields
.field private static final aqG:Ldef/hy;


# instance fields
.field private final aqE:Z

.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    new-instance v0, Ldef/hy;

    invoke-direct {v0}, Ldef/hy;-><init>()V

    sput-object v0, Ldef/hy;->aqG:Ldef/hy;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Ldef/hy;->aqE:Z

    .line 37
    iput v0, p0, Ldef/hy;->value:I

    return-void
.end method

.method private constructor <init>(I)V
    .locals 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 56
    iput-boolean v0, p0, Ldef/hy;->aqE:Z

    .line 57
    iput p1, p0, Ldef/hy;->value:I

    return-void
.end method

.method public static bS(I)Ldef/hy;
    .locals 1

    .line 67
    new-instance v0, Ldef/hy;

    invoke-direct {v0, p0}, Ldef/hy;-><init>(I)V

    return-object v0
.end method

.method public static uP()Ldef/hy;
    .locals 1

    .line 47
    sget-object v0, Ldef/hy;->aqG:Ldef/hy;

    return-object v0
.end method


# virtual methods
.method public a(Ldef/iz;Ljava/lang/Runnable;)V
    .locals 1

    .line 118
    iget-boolean v0, p0, Ldef/hy;->aqE:Z

    if-eqz v0, :cond_0

    .line 119
    iget p2, p0, Ldef/hy;->value:I

    invoke-interface {p1, p2}, Ldef/iz;->accept(I)V

    goto :goto_0

    .line 121
    :cond_0
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    :goto_0
    return-void
.end method

.method public b(Ldef/jc;)I
    .locals 1

    .line 299
    iget-boolean v0, p0, Ldef/hy;->aqE:Z

    if-eqz v0, :cond_0

    iget p1, p0, Ldef/hy;->value:I

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ldef/jc;->getAsInt()I

    move-result p1

    :goto_0
    return p1
.end method

.method public b(Ldef/jd;)Ldef/hx;
    .locals 2

    .line 248
    invoke-virtual {p0}, Ldef/hy;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Ldef/hx;->uN()Ldef/hx;

    move-result-object p1

    return-object p1

    .line 249
    :cond_0
    iget v0, p0, Ldef/hy;->value:I

    invoke-interface {p1, v0}, Ldef/jd;->applyAsDouble(I)D

    move-result-wide v0

    invoke-static {v0, v1}, Ldef/hx;->f(D)Ldef/hx;

    move-result-object p1

    return-object p1
.end method

.method public b(Ldef/jf;)Ldef/hy;
    .locals 1

    .line 202
    invoke-virtual {p0}, Ldef/hy;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Ldef/hy;->uP()Ldef/hy;

    move-result-object p1

    return-object p1

    .line 203
    :cond_0
    iget v0, p0, Ldef/hy;->value:I

    invoke-interface {p1, v0}, Ldef/jf;->applyAsInt(I)I

    move-result p1

    invoke-static {p1}, Ldef/hy;->bS(I)Ldef/hy;

    move-result-object p1

    return-object p1
.end method

.method public b(Ldef/je;)Ldef/hz;
    .locals 2

    .line 233
    invoke-virtual {p0}, Ldef/hy;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Ldef/hz;->uR()Ldef/hz;

    move-result-object p1

    return-object p1

    .line 234
    :cond_0
    iget v0, p0, Ldef/hy;->value:I

    invoke-interface {p1, v0}, Ldef/je;->applyAsLong(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Ldef/hz;->L(J)Ldef/hz;

    move-result-object p1

    return-object p1
.end method

.method public c(Ldef/ja;)Ldef/hv;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ja<",
            "TU;>;)",
            "Ldef/hv<",
            "TU;>;"
        }
    .end annotation

    .line 218
    invoke-virtual {p0}, Ldef/hy;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Ldef/hv;->uK()Ldef/hv;

    move-result-object p1

    return-object p1

    .line 219
    :cond_0
    iget v0, p0, Ldef/hy;->value:I

    invoke-interface {p1, v0}, Ldef/ja;->apply(I)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ldef/hv;->u(Ljava/lang/Object;)Ldef/hv;

    move-result-object p1

    return-object p1
.end method

.method public c(Ldef/iz;)V
    .locals 1

    .line 103
    iget-boolean v0, p0, Ldef/hy;->aqE:Z

    if-eqz v0, :cond_0

    .line 104
    iget v0, p0, Ldef/hy;->value:I

    invoke-interface {p1, v0}, Ldef/iz;->accept(I)V

    :cond_0
    return-void
.end method

.method public d(Ldef/iz;)Ldef/hy;
    .locals 0

    .line 135
    invoke-virtual {p0, p1}, Ldef/hy;->c(Ldef/iz;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 337
    :cond_0
    instance-of v1, p1, Ldef/hy;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 341
    :cond_1
    check-cast p1, Ldef/hy;

    .line 342
    iget-boolean v1, p0, Ldef/hy;->aqE:Z

    if-eqz v1, :cond_2

    iget-boolean v1, p1, Ldef/hy;->aqE:Z

    if-eqz v1, :cond_2

    iget v1, p0, Ldef/hy;->value:I

    iget p1, p1, Ldef/hy;->value:I

    if-ne v1, p1, :cond_3

    goto :goto_0

    :cond_2
    iget-boolean v1, p0, Ldef/hy;->aqE:Z

    iget-boolean p1, p1, Ldef/hy;->aqE:Z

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
            "Ldef/hy;",
            "TR;>;)TR;"
        }
    .end annotation

    .line 162
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    invoke-interface {p1, p0}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getAsInt()I
    .locals 2

    .line 80
    iget-boolean v0, p0, Ldef/hy;->aqE:Z

    if-eqz v0, :cond_0

    .line 83
    iget v0, p0, Ldef/hy;->value:I

    return v0

    .line 81
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "No value present"

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public hashCode()I
    .locals 1

    .line 355
    iget-boolean v0, p0, Ldef/hy;->aqE:Z

    if-eqz v0, :cond_0

    iget v0, p0, Ldef/hy;->value:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public i(Ldef/jb;)Ldef/hy;
    .locals 1

    .line 175
    invoke-virtual {p0}, Ldef/hy;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 176
    :cond_0
    iget v0, p0, Ldef/hy;->value:I

    invoke-interface {p1, v0}, Ldef/jb;->test(I)Z

    move-result p1

    if-eqz p1, :cond_1

    move-object p1, p0

    goto :goto_0

    :cond_1
    invoke-static {}, Ldef/hy;->uP()Ldef/hy;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public isPresent()Z
    .locals 1

    .line 92
    iget-boolean v0, p0, Ldef/hy;->aqE:Z

    return v0
.end method

.method public j(Ldef/jb;)Ldef/hy;
    .locals 0

    .line 188
    invoke-static {p1}, Ldef/jb$a;->k(Ldef/jb;)Ldef/jb;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/hy;->i(Ldef/jb;)Ldef/hy;

    move-result-object p1

    return-object p1
.end method

.method public k(Ldef/js;)Ldef/hy;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/js<",
            "Ldef/hy;",
            ">;)",
            "Ldef/hy;"
        }
    .end annotation

    .line 273
    invoke-virtual {p0}, Ldef/hy;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 274
    :cond_0
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 275
    invoke-interface {p1}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/hy;

    return-object p1
.end method

.method public l(Ldef/js;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<X:",
            "Ljava/lang/Throwable;",
            ">(",
            "Ldef/js<",
            "TX;>;)I^TX;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 311
    iget-boolean v0, p0, Ldef/hy;->aqE:Z

    if-eqz v0, :cond_0

    .line 312
    iget p1, p0, Ldef/hy;->value:I

    return p1

    .line 314
    :cond_0
    invoke-interface {p1}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method

.method public orElse(I)I
    .locals 1

    .line 285
    iget-boolean v0, p0, Ldef/hy;->aqE:Z

    if-eqz v0, :cond_0

    iget p1, p0, Ldef/hy;->value:I

    :cond_0
    return p1
.end method

.method public p(Ljava/lang/Runnable;)Ldef/hy;
    .locals 1

    .line 147
    invoke-virtual {p0}, Ldef/hy;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 148
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 366
    iget-boolean v0, p0, Ldef/hy;->aqE:Z

    if-eqz v0, :cond_0

    const-string v0, "OptionalInt[%s]"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget v3, p0, Ldef/hy;->value:I

    .line 367
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "OptionalInt.empty"

    :goto_0
    return-object v0
.end method

.method public uQ()Ldef/hs;
    .locals 1

    .line 258
    invoke-virtual {p0}, Ldef/hy;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Ldef/hs;->uq()Ldef/hs;

    move-result-object v0

    return-object v0

    .line 259
    :cond_0
    iget v0, p0, Ldef/hy;->value:I

    invoke-static {v0}, Ldef/hs;->bP(I)Ldef/hs;

    move-result-object v0

    return-object v0
.end method
