.class public Ldef/hv;
.super Ljava/lang/Object;
.source "Optional.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final aqA:Ldef/hv;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/hv<",
            "*>;"
        }
    .end annotation
.end field


# instance fields
.field private final value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    new-instance v0, Ldef/hv;

    invoke-direct {v0}, Ldef/hv;-><init>()V

    sput-object v0, Ldef/hv;->aqA:Ldef/hv;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 60
    iput-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Ldef/hv;->value:Ljava/lang/Object;

    return-void
.end method

.method public static t(Ljava/lang/Object;)Ldef/hv;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)",
            "Ldef/hv<",
            "TT;>;"
        }
    .end annotation

    .line 31
    new-instance v0, Ldef/hv;

    invoke-direct {v0, p0}, Ldef/hv;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static u(Ljava/lang/Object;)Ldef/hv;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)",
            "Ldef/hv<",
            "TT;>;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 43
    invoke-static {}, Ldef/hv;->uK()Ldef/hv;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ldef/hv;->t(Ljava/lang/Object;)Ldef/hv;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static uK()Ldef/hv;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Ldef/hv<",
            "TT;>;"
        }
    .end annotation

    .line 54
    sget-object v0, Ldef/hv;->aqA:Ldef/hv;

    return-object v0
.end method


# virtual methods
.method public a(Ldef/ij;Ljava/lang/Runnable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ij<",
            "-TT;>;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    .line 109
    iget-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 110
    iget-object p2, p0, Ldef/hv;->value:Ljava/lang/Object;

    invoke-interface {p1, p2}, Ldef/ij;->accept(Ljava/lang/Object;)V

    goto :goto_0

    .line 112
    :cond_0
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    :goto_0
    return-void
.end method

.method public b(Ldef/jr;)Ldef/hv;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/jr<",
            "-TT;>;)",
            "Ldef/hv<",
            "TT;>;"
        }
    .end annotation

    .line 165
    invoke-virtual {p0}, Ldef/hv;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 166
    :cond_0
    iget-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    invoke-interface {p1, v0}, Ldef/jr;->test(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    move-object p1, p0

    goto :goto_0

    :cond_1
    invoke-static {}, Ldef/hv;->uK()Ldef/hv;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public c(Ldef/jr;)Ldef/hv;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/jr<",
            "-TT;>;)",
            "Ldef/hv<",
            "TT;>;"
        }
    .end annotation

    .line 178
    invoke-static {p1}, Ldef/jr$a;->m(Ldef/jr;)Ldef/jr;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/hv;->b(Ldef/jr;)Ldef/hv;

    move-result-object p1

    return-object p1
.end method

.method public c(Ldef/ij;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ij<",
            "-TT;>;)V"
        }
    .end annotation

    .line 95
    iget-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 96
    iget-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    invoke-interface {p1, v0}, Ldef/ij;->accept(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public d(Ldef/ij;)Ldef/hv;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ij<",
            "-TT;>;)",
            "Ldef/hv<",
            "TT;>;"
        }
    .end annotation

    .line 126
    invoke-virtual {p0, p1}, Ldef/hv;->c(Ldef/ij;)V

    return-object p0
.end method

.method public d(Ldef/js;)Ldef/hv;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/js<",
            "Ldef/hv<",
            "TT;>;>;)",
            "Ldef/hv<",
            "TT;>;"
        }
    .end annotation

    .line 289
    invoke-virtual {p0}, Ldef/hv;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 290
    :cond_0
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    invoke-interface {p1}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/hv;

    return-object p1
.end method

.method public e(Ldef/kj;)Ldef/hx;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kj<",
            "-TT;>;)",
            "Ldef/hx;"
        }
    .end annotation

    .line 237
    invoke-virtual {p0}, Ldef/hv;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Ldef/hx;->uN()Ldef/hx;

    move-result-object p1

    return-object p1

    .line 238
    :cond_0
    iget-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    invoke-interface {p1, v0}, Ldef/kj;->applyAsDouble(Ljava/lang/Object;)D

    move-result-wide v0

    invoke-static {v0, v1}, Ldef/hx;->f(D)Ldef/hx;

    move-result-object p1

    return-object p1
.end method

.method public e(Ldef/kk;)Ldef/hy;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kk<",
            "-TT;>;)",
            "Ldef/hy;"
        }
    .end annotation

    .line 207
    invoke-virtual {p0}, Ldef/hv;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Ldef/hy;->uP()Ldef/hy;

    move-result-object p1

    return-object p1

    .line 208
    :cond_0
    iget-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    invoke-interface {p1, v0}, Ldef/kk;->applyAsInt(Ljava/lang/Object;)I

    move-result p1

    invoke-static {p1}, Ldef/hy;->bS(I)Ldef/hy;

    move-result-object p1

    return-object p1
.end method

.method public e(Ldef/kl;)Ldef/hz;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/kl<",
            "-TT;>;)",
            "Ldef/hz;"
        }
    .end annotation

    .line 222
    invoke-virtual {p0}, Ldef/hv;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Ldef/hz;->uR()Ldef/hz;

    move-result-object p1

    return-object p1

    .line 223
    :cond_0
    iget-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    invoke-interface {p1, v0}, Ldef/kl;->applyAsLong(Ljava/lang/Object;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ldef/hz;->L(J)Ldef/hz;

    move-result-object p1

    return-object p1
.end method

.method public e(Ldef/js;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/js<",
            "+TT;>;)TT;"
        }
    .end annotation

    .line 311
    iget-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object p1, p0, Ldef/hv;->value:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    .line 333
    :cond_0
    instance-of v0, p1, Ldef/hv;

    if-nez v0, :cond_1

    const/4 p1, 0x0

    return p1

    .line 337
    :cond_1
    check-cast p1, Ldef/hv;

    .line 338
    iget-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    iget-object p1, p1, Ldef/hv;->value:Ljava/lang/Object;

    invoke-static {v0, p1}, Ldef/hu;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public f(Ldef/is;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "Ldef/hv<",
            "TT;>;TR;>;)TR;"
        }
    .end annotation

    .line 153
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    invoke-interface {p1, p0}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public f(Ldef/js;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<X:",
            "Ljava/lang/Throwable;",
            ">(",
            "Ldef/js<",
            "+TX;>;)TT;^TX;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 323
    iget-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object p1, p0, Ldef/hv;->value:Ljava/lang/Object;

    return-object p1

    .line 324
    :cond_0
    invoke-interface {p1}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method

.method public get()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 77
    iget-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    return-object v0

    .line 75
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "No value present"

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public h(Ldef/is;)Ldef/hv;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "-TT;+TU;>;)",
            "Ldef/hv<",
            "TU;>;"
        }
    .end annotation

    .line 192
    invoke-virtual {p0}, Ldef/hv;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Ldef/hv;->uK()Ldef/hv;

    move-result-object p1

    return-object p1

    .line 193
    :cond_0
    iget-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    invoke-interface {p1, v0}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ldef/hv;->u(Ljava/lang/Object;)Ldef/hv;

    move-result-object p1

    return-object p1
.end method

.method public hashCode()I
    .locals 1

    .line 343
    iget-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    invoke-static {v0}, Ldef/hu;->hashCode(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public i(Ldef/is;)Ldef/hv;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/is<",
            "-TT;",
            "Ldef/hv<",
            "TU;>;>;)",
            "Ldef/hv<",
            "TU;>;"
        }
    .end annotation

    .line 249
    invoke-virtual {p0}, Ldef/hv;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Ldef/hv;->uK()Ldef/hv;

    move-result-object p1

    return-object p1

    .line 250
    :cond_0
    iget-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    invoke-interface {p1, v0}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/hv;

    return-object p1
.end method

.method public isPresent()Z
    .locals 1

    .line 86
    iget-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public m(Ljava/lang/Runnable;)Ldef/hv;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Runnable;",
            ")",
            "Ldef/hv<",
            "TT;>;"
        }
    .end annotation

    .line 138
    iget-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    if-nez v0, :cond_0

    .line 139
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-object p0
.end method

.method public o(Ljava/lang/Class;)Ldef/hv;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TR;>;)",
            "Ldef/hv<",
            "TR;>;"
        }
    .end annotation

    .line 273
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    invoke-virtual {p0}, Ldef/hv;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Ldef/hv;->uK()Ldef/hv;

    move-result-object p1

    return-object p1

    .line 275
    :cond_0
    iget-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Ldef/hv;->value:Ljava/lang/Object;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Ldef/hv;->u(Ljava/lang/Object;)Ldef/hv;

    move-result-object p1

    return-object p1
.end method

.method public orElse(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TT;"
        }
    .end annotation

    .line 301
    iget-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object p1, p0, Ldef/hv;->value:Ljava/lang/Object;

    :cond_0
    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 348
    iget-object v0, p0, Ldef/hv;->value:Ljava/lang/Object;

    if-eqz v0, :cond_0

    const-string v0, "Optional[%s]"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Ldef/hv;->value:Ljava/lang/Object;

    aput-object v3, v1, v2

    .line 349
    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "Optional.empty"

    :goto_0
    return-object v0
.end method

.method public uL()Ldef/ib;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/ib<",
            "TT;>;"
        }
    .end annotation

    .line 260
    invoke-virtual {p0}, Ldef/hv;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Ldef/ib;->uX()Ldef/ib;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x1

    .line 261
    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    iget-object v2, p0, Ldef/hv;->value:Ljava/lang/Object;

    aput-object v2, v0, v1

    invoke-static {v0}, Ldef/ib;->b([Ljava/lang/Object;)Ldef/ib;

    move-result-object v0

    return-object v0
.end method
