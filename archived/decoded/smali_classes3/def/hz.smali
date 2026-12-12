.class public final Ldef/hz;
.super Ljava/lang/Object;
.source "OptionalLong.java"


# static fields
.field private static final aqH:Ldef/hz;


# instance fields
.field private final aqE:Z

.field private final value:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 22
    new-instance v0, Ldef/hz;

    invoke-direct {v0}, Ldef/hz;-><init>()V

    sput-object v0, Ldef/hz;->aqH:Ldef/hz;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Ldef/hz;->aqE:Z

    const-wide/16 v0, 0x0

    .line 49
    iput-wide v0, p0, Ldef/hz;->value:J

    return-void
.end method

.method private constructor <init>(J)V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 53
    iput-boolean v0, p0, Ldef/hz;->aqE:Z

    .line 54
    iput-wide p1, p0, Ldef/hz;->value:J

    return-void
.end method

.method public static L(J)Ldef/hz;
    .locals 1

    .line 40
    new-instance v0, Ldef/hz;

    invoke-direct {v0, p0, p1}, Ldef/hz;-><init>(J)V

    return-object v0
.end method

.method public static uR()Ldef/hz;
    .locals 1

    .line 30
    sget-object v0, Ldef/hz;->aqH:Ldef/hz;

    return-object v0
.end method


# virtual methods
.method public a(Ldef/jh;Ljava/lang/Runnable;)V
    .locals 2

    .line 102
    iget-boolean v0, p0, Ldef/hz;->aqE:Z

    if-eqz v0, :cond_0

    .line 103
    iget-wide v0, p0, Ldef/hz;->value:J

    invoke-interface {p1, v0, v1}, Ldef/jh;->accept(J)V

    goto :goto_0

    .line 105
    :cond_0
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    :goto_0
    return-void
.end method

.method public b(Ldef/jk;)J
    .locals 2

    .line 272
    iget-boolean v0, p0, Ldef/hz;->aqE:Z

    if-eqz v0, :cond_0

    iget-wide v0, p0, Ldef/hz;->value:J

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ldef/jk;->getAsLong()J

    move-result-wide v0

    :goto_0
    return-wide v0
.end method

.method public b(Ldef/jm;)Ldef/hy;
    .locals 2

    .line 218
    invoke-virtual {p0}, Ldef/hz;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 219
    invoke-static {}, Ldef/hy;->uP()Ldef/hy;

    move-result-object p1

    return-object p1

    .line 221
    :cond_0
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 222
    iget-wide v0, p0, Ldef/hz;->value:J

    invoke-interface {p1, v0, v1}, Ldef/jm;->applyAsInt(J)I

    move-result p1

    invoke-static {p1}, Ldef/hy;->bS(I)Ldef/hy;

    move-result-object p1

    return-object p1
.end method

.method public b(Ldef/jn;)Ldef/hz;
    .locals 2

    .line 183
    invoke-virtual {p0}, Ldef/hz;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 184
    invoke-static {}, Ldef/hz;->uR()Ldef/hz;

    move-result-object p1

    return-object p1

    .line 186
    :cond_0
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    iget-wide v0, p0, Ldef/hz;->value:J

    invoke-interface {p1, v0, v1}, Ldef/jn;->applyAsLong(J)J

    move-result-wide v0

    invoke-static {v0, v1}, Ldef/hz;->L(J)Ldef/hz;

    move-result-object p1

    return-object p1
.end method

.method public c(Ldef/ji;)Ldef/hv;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/ji<",
            "TU;>;)",
            "Ldef/hv<",
            "TU;>;"
        }
    .end annotation

    .line 201
    invoke-virtual {p0}, Ldef/hz;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 202
    invoke-static {}, Ldef/hv;->uK()Ldef/hv;

    move-result-object p1

    return-object p1

    .line 204
    :cond_0
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 205
    iget-wide v0, p0, Ldef/hz;->value:J

    invoke-interface {p1, v0, v1}, Ldef/ji;->apply(J)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ldef/hv;->u(Ljava/lang/Object;)Ldef/hv;

    move-result-object p1

    return-object p1
.end method

.method public c(Ldef/jh;)V
    .locals 2

    .line 87
    iget-boolean v0, p0, Ldef/hz;->aqE:Z

    if-eqz v0, :cond_0

    .line 88
    iget-wide v0, p0, Ldef/hz;->value:J

    invoke-interface {p1, v0, v1}, Ldef/jh;->accept(J)V

    :cond_0
    return-void
.end method

.method public d(Ldef/jh;)Ldef/hz;
    .locals 0

    .line 118
    invoke-virtual {p0, p1}, Ldef/hz;->c(Ldef/jh;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 294
    :cond_0
    instance-of v1, p1, Ldef/hz;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 298
    :cond_1
    check-cast p1, Ldef/hz;

    .line 299
    iget-boolean v1, p0, Ldef/hz;->aqE:Z

    if-eqz v1, :cond_2

    iget-boolean v1, p1, Ldef/hz;->aqE:Z

    if-eqz v1, :cond_2

    iget-wide v3, p0, Ldef/hz;->value:J

    iget-wide v5, p1, Ldef/hz;->value:J

    cmp-long p1, v3, v5

    if-nez p1, :cond_3

    goto :goto_0

    :cond_2
    iget-boolean v1, p0, Ldef/hz;->aqE:Z

    iget-boolean p1, p1, Ldef/hz;->aqE:Z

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
            "Ldef/hz;",
            "TR;>;)TR;"
        }
    .end annotation

    .line 145
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    invoke-interface {p1, p0}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getAsLong()J
    .locals 2

    .line 65
    iget-boolean v0, p0, Ldef/hz;->aqE:Z

    if-eqz v0, :cond_0

    .line 68
    iget-wide v0, p0, Ldef/hz;->value:J

    return-wide v0

    .line 66
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "No value present"

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public hashCode()I
    .locals 2

    .line 306
    iget-boolean v0, p0, Ldef/hz;->aqE:Z

    if-eqz v0, :cond_0

    iget-wide v0, p0, Ldef/hz;->value:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Ldef/hu;->hashCode(Ljava/lang/Object;)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public i(Ldef/jj;)Ldef/hz;
    .locals 2

    .line 157
    invoke-virtual {p0}, Ldef/hz;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 158
    :cond_0
    iget-wide v0, p0, Ldef/hz;->value:J

    invoke-interface {p1, v0, v1}, Ldef/jj;->test(J)Z

    move-result p1

    if-eqz p1, :cond_1

    move-object p1, p0

    goto :goto_0

    :cond_1
    invoke-static {}, Ldef/hz;->uR()Ldef/hz;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public isPresent()Z
    .locals 1

    .line 77
    iget-boolean v0, p0, Ldef/hz;->aqE:Z

    return v0
.end method

.method public j(Ldef/jj;)Ldef/hz;
    .locals 0

    .line 170
    invoke-static {p1}, Ldef/jj$a;->k(Ldef/jj;)Ldef/jj;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/hz;->i(Ldef/jj;)Ldef/hz;

    move-result-object p1

    return-object p1
.end method

.method public m(Ldef/js;)Ldef/hz;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/js<",
            "Ldef/hz;",
            ">;)",
            "Ldef/hz;"
        }
    .end annotation

    .line 249
    invoke-virtual {p0}, Ldef/hz;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 250
    :cond_0
    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    invoke-interface {p1}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/hz;

    return-object p1
.end method

.method public n(Ldef/js;)J
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<X:",
            "Ljava/lang/Throwable;",
            ">(",
            "Ldef/js<",
            "TX;>;)J^TX;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 284
    iget-boolean v0, p0, Ldef/hz;->aqE:Z

    if-eqz v0, :cond_0

    .line 285
    iget-wide v0, p0, Ldef/hz;->value:J

    return-wide v0

    .line 287
    :cond_0
    invoke-interface {p1}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method

.method public orElse(J)J
    .locals 1

    .line 261
    iget-boolean v0, p0, Ldef/hz;->aqE:Z

    if-eqz v0, :cond_0

    iget-wide p1, p0, Ldef/hz;->value:J

    :cond_0
    return-wide p1
.end method

.method public q(Ljava/lang/Runnable;)Ldef/hz;
    .locals 1

    .line 129
    invoke-virtual {p0}, Ldef/hz;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 130
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 311
    iget-boolean v0, p0, Ldef/hz;->aqE:Z

    if-eqz v0, :cond_0

    const-string v0, "OptionalLong[%s]"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-wide v3, p0, Ldef/hz;->value:J

    .line 312
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "OptionalLong.empty"

    :goto_0
    return-object v0
.end method

.method public uS()Ldef/ht;
    .locals 2

    .line 232
    invoke-virtual {p0}, Ldef/hz;->isPresent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 233
    invoke-static {}, Ldef/ht;->uA()Ldef/ht;

    move-result-object v0

    return-object v0

    .line 235
    :cond_0
    iget-wide v0, p0, Ldef/hz;->value:J

    invoke-static {v0, v1}, Ldef/ht;->I(J)Ldef/ht;

    move-result-object v0

    return-object v0
.end method
