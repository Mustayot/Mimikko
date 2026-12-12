.class public Ldef/hq;
.super Ljava/lang/Object;
.source "Exceptional.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final throwable:Ljava/lang/Throwable;

.field private final value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/lang/Object;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ljava/lang/Throwable;",
            ")V"
        }
    .end annotation

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p1, p0, Ldef/hq;->value:Ljava/lang/Object;

    .line 65
    iput-object p2, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    return-void
.end method

.method public static a(Ldef/ki;)Ldef/hq;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ki<",
            "TT;",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ldef/hq<",
            "TT;>;"
        }
    .end annotation

    .line 43
    :try_start_0
    new-instance v0, Ldef/hq;

    invoke-interface {p0}, Ldef/ki;->get()Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ldef/hq;-><init>(Ljava/lang/Object;Ljava/lang/Throwable;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    .line 45
    invoke-static {p0}, Ldef/hq;->k(Ljava/lang/Throwable;)Ldef/hq;

    move-result-object p0

    return-object p0
.end method

.method public static k(Ljava/lang/Throwable;)Ldef/hq;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Throwable;",
            ")",
            "Ldef/hq<",
            "TT;>;"
        }
    .end annotation

    .line 57
    new-instance v0, Ldef/hq;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Ldef/hq;-><init>(Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-object v0
.end method


# virtual methods
.method public a(Ldef/ij;)Ldef/hq;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ij<",
            "-TT;>;)",
            "Ldef/hq<",
            "TT;>;"
        }
    .end annotation

    .line 225
    iget-object v0, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    if-nez v0, :cond_0

    .line 226
    iget-object v0, p0, Ldef/hq;->value:Ljava/lang/Object;

    invoke-interface {p1, v0}, Ldef/ij;->accept(Ljava/lang/Object;)V

    :cond_0
    return-object p0
.end method

.method public a(Ldef/jy;)Ldef/hq;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/jy<",
            "-TT;+TU;",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ldef/hq<",
            "TU;>;"
        }
    .end annotation

    .line 206
    iget-object v0, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    if-eqz v0, :cond_0

    .line 207
    iget-object p1, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    invoke-static {p1}, Ldef/hq;->k(Ljava/lang/Throwable;)Ldef/hq;

    move-result-object p1

    return-object p1

    .line 209
    :cond_0
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 211
    :try_start_0
    new-instance v0, Ldef/hq;

    iget-object v1, p0, Ldef/hq;->value:Ljava/lang/Object;

    invoke-interface {p1, v1}, Ldef/jy;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Ldef/hq;-><init>(Ljava/lang/Object;Ljava/lang/Throwable;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    .line 213
    invoke-static {p1}, Ldef/hq;->k(Ljava/lang/Throwable;)Ldef/hq;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Class;Ldef/ij;)Ldef/hq;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Throwable;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;",
            "Ldef/ij<",
            "-TE;>;)",
            "Ldef/hq<",
            "TT;>;"
        }
    .end annotation

    .line 254
    iget-object v0, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    .line 255
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 256
    iget-object p1, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    invoke-interface {p2, p1}, Ldef/ij;->accept(Ljava/lang/Object;)V

    :cond_0
    return-object p0
.end method

.method public b(Ldef/ij;)Ldef/hq;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ij<",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ldef/hq<",
            "TT;>;"
        }
    .end annotation

    .line 238
    iget-object v0, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    if-eqz v0, :cond_0

    .line 239
    iget-object v0, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    invoke-interface {p1, v0}, Ldef/ij;->accept(Ljava/lang/Object;)V

    :cond_0
    return-object p0
.end method

.method public b(Ldef/jy;)Ldef/hq;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/jy<",
            "Ljava/lang/Throwable;",
            "+TT;",
            "Ljava/lang/Throwable;",
            ">;)",
            "Ldef/hq<",
            "TT;>;"
        }
    .end annotation

    .line 272
    iget-object v0, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    if-nez v0, :cond_0

    return-object p0

    .line 274
    :cond_0
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    :try_start_0
    new-instance v0, Ldef/hq;

    iget-object v1, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    invoke-interface {p1, v1}, Ldef/jy;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Ldef/hq;-><init>(Ljava/lang/Object;Ljava/lang/Throwable;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    .line 278
    invoke-static {p1}, Ldef/hq;->k(Ljava/lang/Throwable;)Ldef/hq;

    move-result-object p1

    return-object p1
.end method

.method public b(Ldef/js;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/js<",
            "+TT;>;)TT;"
        }
    .end annotation

    .line 104
    iget-object v0, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    if-nez v0, :cond_0

    iget-object p1, p0, Ldef/hq;->value:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public c(Ldef/js;)Ldef/hq;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/js<",
            "Ldef/hq<",
            "TT;>;>;)",
            "Ldef/hq<",
            "TT;>;"
        }
    .end annotation

    .line 177
    iget-object v0, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    if-nez v0, :cond_0

    return-object p0

    .line 179
    :cond_0
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    invoke-interface {p1}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/hq;

    return-object p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 305
    :cond_0
    instance-of v1, p1, Ldef/hq;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 309
    :cond_1
    check-cast p1, Ldef/hq;

    .line 310
    iget-object v1, p0, Ldef/hq;->value:Ljava/lang/Object;

    iget-object v3, p1, Ldef/hq;->value:Ljava/lang/Object;

    invoke-static {v1, v3}, Ldef/hu;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    iget-object p1, p1, Ldef/hq;->throwable:Ljava/lang/Throwable;

    .line 311
    invoke-static {v1, p1}, Ldef/hu;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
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
            "Ldef/hq<",
            "TT;>;TR;>;)TR;"
        }
    .end annotation

    .line 193
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    invoke-interface {p1, p0}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public g(Ldef/is;)Ldef/hq;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/is<",
            "Ljava/lang/Throwable;",
            "+",
            "Ldef/hq<",
            "TT;>;>;)",
            "Ldef/hq<",
            "TT;>;"
        }
    .end annotation

    .line 293
    iget-object v0, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    if-nez v0, :cond_0

    return-object p0

    .line 295
    :cond_0
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    iget-object v0, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    invoke-interface {p1, v0}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/hq;

    return-object p1
.end method

.method public get()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Ldef/hq;->value:Ljava/lang/Object;

    return-object v0
.end method

.method public getException()Ljava/lang/Throwable;
    .locals 1

    .line 122
    iget-object v0, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x2

    .line 316
    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Ldef/hq;->value:Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Ldef/hu;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public isPresent()Z
    .locals 1

    .line 83
    iget-object v0, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public l(Ljava/lang/Throwable;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Throwable;",
            ">(TE;)TT;^TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 160
    iget-object v0, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    if-nez v0, :cond_0

    .line 164
    iget-object p1, p0, Ldef/hq;->value:Ljava/lang/Object;

    return-object p1

    .line 161
    :cond_0
    iget-object v0, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 162
    throw p1
.end method

.method public s(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TT;"
        }
    .end annotation

    .line 93
    iget-object v0, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    if-nez v0, :cond_0

    iget-object p1, p0, Ldef/hq;->value:Ljava/lang/Object;

    :cond_0
    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 321
    iget-object v0, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    const-string v0, "Exceptional value %s"

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Ldef/hq;->value:Ljava/lang/Object;

    aput-object v3, v2, v1

    .line 322
    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "Exceptional throwable %s"

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    aput-object v3, v2, v1

    .line 323
    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public un()Ldef/hv;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/hv<",
            "TT;>;"
        }
    .end annotation

    .line 113
    iget-object v0, p0, Ldef/hq;->value:Ljava/lang/Object;

    invoke-static {v0}, Ldef/hv;->u(Ljava/lang/Object;)Ldef/hv;

    move-result-object v0

    return-object v0
.end method

.method public uo()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 132
    iget-object v0, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    if-nez v0, :cond_0

    .line 135
    iget-object v0, p0, Ldef/hq;->value:Ljava/lang/Object;

    return-object v0

    .line 133
    :cond_0
    iget-object v0, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    throw v0
.end method

.method public up()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/RuntimeException;
        }
    .end annotation

    .line 145
    iget-object v0, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    if-nez v0, :cond_0

    .line 148
    iget-object v0, p0, Ldef/hq;->value:Ljava/lang/Object;

    return-object v0

    .line 146
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    iget-object v1, p0, Ldef/hq;->throwable:Ljava/lang/Throwable;

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method
