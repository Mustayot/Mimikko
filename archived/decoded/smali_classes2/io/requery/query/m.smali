.class public abstract Lio/requery/query/m;
.super Ljava/lang/Object;
.source "FieldExpression.java"

# interfaces
.implements Lio/requery/meta/o;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/requery/query/m$b;,
        Lio/requery/query/m$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/meta/o<",
        "TV;>;"
    }
.end annotation


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic a(Lio/requery/query/al;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->e(Lio/requery/query/al;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic a(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1, p2}, Lio/requery/query/m;->c(Ljava/lang/Object;[Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public abstract aGY()Lio/requery/query/ExpressionType;
.end method

.method public abstract aGr()Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "TV;>;"
        }
    .end annotation
.end method

.method public aHH()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public synthetic aHP()Ljava/lang/Object;
    .locals 1

    .line 43
    invoke-virtual {p0}, Lio/requery/query/m;->aId()Lio/requery/query/z;

    move-result-object v0

    return-object v0
.end method

.method public synthetic aHQ()Ljava/lang/Object;
    .locals 1

    .line 43
    invoke-virtual {p0}, Lio/requery/query/m;->aIe()Lio/requery/query/z;

    move-result-object v0

    return-object v0
.end method

.method public aHS()Lio/requery/query/OrderingExpression;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/OrderingExpression<",
            "TV;>;"
        }
    .end annotation

    .line 74
    new-instance v0, Lio/requery/query/m$b;

    sget-object v1, Lio/requery/query/Order;->ASC:Lio/requery/query/Order;

    invoke-direct {v0, p0, v1}, Lio/requery/query/m$b;-><init>(Lio/requery/query/l;Lio/requery/query/Order;)V

    return-object v0
.end method

.method public aHT()Lio/requery/query/OrderingExpression;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/OrderingExpression<",
            "TV;>;"
        }
    .end annotation

    .line 79
    new-instance v0, Lio/requery/query/m$b;

    sget-object v1, Lio/requery/query/Order;->DESC:Lio/requery/query/Order;

    invoke-direct {v0, p0, v1}, Lio/requery/query/m$b;-><init>(Lio/requery/query/l;Lio/requery/query/Order;)V

    return-object v0
.end method

.method public aHU()Ldef/bqi;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bqi<",
            "TV;>;"
        }
    .end annotation

    .line 84
    invoke-static {p0}, Ldef/bqi;->E(Lio/requery/query/l;)Ldef/bqi;

    move-result-object v0

    return-object v0
.end method

.method public aHV()Ldef/bqq;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bqq<",
            "TV;>;"
        }
    .end annotation

    .line 89
    invoke-static {p0}, Ldef/bqq;->I(Lio/requery/query/l;)Ldef/bqq;

    move-result-object v0

    return-object v0
.end method

.method public aHW()Ldef/bqr;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bqr<",
            "TV;>;"
        }
    .end annotation

    .line 94
    invoke-static {p0}, Ldef/bqr;->J(Lio/requery/query/l;)Ldef/bqr;

    move-result-object v0

    return-object v0
.end method

.method public aHX()Ldef/bqj;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bqj<",
            "TV;>;"
        }
    .end annotation

    .line 99
    invoke-static {p0}, Ldef/bqj;->F(Lio/requery/query/l;)Ldef/bqj;

    move-result-object v0

    return-object v0
.end method

.method public aHY()Ldef/bqw;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bqw<",
            "TV;>;"
        }
    .end annotation

    .line 104
    invoke-static {p0}, Ldef/bqw;->K(Lio/requery/query/l;)Ldef/bqw;

    move-result-object v0

    return-object v0
.end method

.method public aHZ()Ldef/bqu;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bqu<",
            "TV;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 109
    invoke-virtual {p0, v0}, Lio/requery/query/m;->qF(I)Ldef/bqu;

    move-result-object v0

    return-object v0
.end method

.method public aHa()Lio/requery/query/l;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/l<",
            "TV;>;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public aIa()Ldef/bqx;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bqx<",
            "TV;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 124
    invoke-virtual {p0, v0}, Lio/requery/query/m;->mt(Ljava/lang/String;)Ldef/bqx;

    move-result-object v0

    return-object v0
.end method

.method public aIb()Ldef/bqy;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bqy<",
            "TV;>;"
        }
    .end annotation

    .line 134
    invoke-static {p0}, Ldef/bqy;->L(Lio/requery/query/l;)Ldef/bqy;

    move-result-object v0

    return-object v0
.end method

.method public aIc()Ldef/bqp;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bqp<",
            "TV;>;"
        }
    .end annotation

    .line 139
    invoke-static {p0}, Ldef/bqp;->H(Lio/requery/query/l;)Ldef/bqp;

    move-result-object v0

    return-object v0
.end method

.method public aId()Lio/requery/query/z;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;TV;>;"
        }
    .end annotation

    .line 340
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->IS_NULL:Lio/requery/query/Operator;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public aIe()Lio/requery/query/z;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;TV;>;"
        }
    .end annotation

    .line 345
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->NOT_NULL:Lio/requery/query/Operator;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public synthetic b(Lio/requery/query/al;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->f(Lio/requery/query/al;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->n(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1, p2}, Lio/requery/query/m;->d(Ljava/lang/Object;[Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bS(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->ce(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bT(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->cf(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bU(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->cg(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bV(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->ch(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bW(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->ci(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bX(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->cj(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bY(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->ck(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bZ(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->cl(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public varargs c(Ljava/lang/Object;[Ljava/lang/Object;)Lio/requery/query/z;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;[",
            "Ljava/lang/Object;",
            ")",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;*>;"
        }
    .end annotation

    .line 301
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p2

    add-int/lit8 v1, v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 302
    invoke-interface {v0, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 303
    array-length p1, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    aget-object v2, p2, v1

    .line 304
    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 306
    :cond_0
    invoke-virtual {p0, v0}, Lio/requery/query/m;->i(Ljava/util/Collection;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic c(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->o(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic ca(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->cm(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic cb(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->cn(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic cc(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->co(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic cd(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->cp(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public ce(Ljava/lang/Object;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;TV;>;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 155
    invoke-virtual {p0}, Lio/requery/query/m;->aId()Lio/requery/query/z;

    move-result-object p1

    return-object p1

    .line 157
    :cond_0
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->EQUAL:Lio/requery/query/Operator;

    invoke-direct {v0, p0, v1, p1}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public cf(Ljava/lang/Object;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;TV;>;"
        }
    .end annotation

    .line 162
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->NOT_EQUAL:Lio/requery/query/Operator;

    invoke-direct {v0, p0, v1, p1}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public cg(Ljava/lang/Object;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;TV;>;"
        }
    .end annotation

    .line 168
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->LESS_THAN:Lio/requery/query/Operator;

    invoke-direct {v0, p0, v1, p1}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public ch(Ljava/lang/Object;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;TV;>;"
        }
    .end annotation

    .line 174
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->GREATER_THAN:Lio/requery/query/Operator;

    invoke-direct {v0, p0, v1, p1}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public ci(Ljava/lang/Object;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;TV;>;"
        }
    .end annotation

    .line 180
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->LESS_THAN_OR_EQUAL:Lio/requery/query/Operator;

    invoke-direct {v0, p0, v1, p1}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public cj(Ljava/lang/Object;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;TV;>;"
        }
    .end annotation

    .line 186
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->GREATER_THAN_OR_EQUAL:Lio/requery/query/Operator;

    invoke-direct {v0, p0, v1, p1}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public ck(Ljava/lang/Object;)Lio/requery/query/z;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;TV;>;"
        }
    .end annotation

    .line 228
    invoke-virtual {p0, p1}, Lio/requery/query/m;->ce(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public cl(Ljava/lang/Object;)Lio/requery/query/z;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;TV;>;"
        }
    .end annotation

    .line 233
    invoke-virtual {p0, p1}, Lio/requery/query/m;->cf(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public cm(II)Ldef/bqv;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ldef/bqv<",
            "TV;>;"
        }
    .end annotation

    .line 129
    invoke-static {p0, p1, p2}, Ldef/bqv;->a(Lio/requery/query/l;II)Ldef/bqv;

    move-result-object p1

    return-object p1
.end method

.method public cm(Ljava/lang/Object;)Lio/requery/query/z;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;TV;>;"
        }
    .end annotation

    .line 238
    invoke-virtual {p0, p1}, Lio/requery/query/m;->cg(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public cn(Ljava/lang/Object;)Lio/requery/query/z;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;TV;>;"
        }
    .end annotation

    .line 243
    invoke-virtual {p0, p1}, Lio/requery/query/m;->ch(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public co(Ljava/lang/Object;)Lio/requery/query/z;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;TV;>;"
        }
    .end annotation

    .line 248
    invoke-virtual {p0, p1}, Lio/requery/query/m;->ci(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public cp(Ljava/lang/Object;)Lio/requery/query/z;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;TV;>;"
        }
    .end annotation

    .line 253
    invoke-virtual {p0, p1}, Lio/requery/query/m;->cj(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public varargs d(Ljava/lang/Object;[Ljava/lang/Object;)Lio/requery/query/z;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;[",
            "Ljava/lang/Object;",
            ")",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;*>;"
        }
    .end annotation

    .line 318
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p2

    add-int/lit8 v1, v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 319
    invoke-interface {v0, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 320
    array-length p1, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    aget-object v2, p2, v1

    .line 321
    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 323
    :cond_0
    invoke-virtual {p0, v0}, Lio/requery/query/m;->j(Ljava/util/Collection;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic d(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->p(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public e(Lio/requery/query/al;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/al<",
            "*>;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;+",
            "Lio/requery/query/al<",
            "*>;>;"
        }
    .end annotation

    .line 328
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 329
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->IN:Lio/requery/query/Operator;

    invoke-direct {v0, p0, v1, p1}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public synthetic e(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->q(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    .line 373
    :cond_0
    instance-of v1, p1, Lio/requery/query/m;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 374
    check-cast p1, Lio/requery/query/m;

    .line 375
    invoke-virtual {p0}, Lio/requery/query/m;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lio/requery/query/m;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 376
    invoke-virtual {p0}, Lio/requery/query/m;->aGr()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Lio/requery/query/m;->aGr()Ljava/lang/Class;

    move-result-object v3

    invoke-static {v1, v3}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 377
    invoke-virtual {p0}, Lio/requery/query/m;->aHH()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lio/requery/query/m;->aHH()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_2
    return v2
.end method

.method public f(Lio/requery/query/al;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/al<",
            "*>;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;+",
            "Lio/requery/query/al<",
            "*>;>;"
        }
    .end annotation

    .line 334
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 335
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->NOT_IN:Lio/requery/query/Operator;

    invoke-direct {v0, p0, v1, p1}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public synthetic f(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->r(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic g(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->s(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic g(Ljava/util/Collection;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->i(Ljava/util/Collection;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public synthetic h(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->t(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic h(Ljava/util/Collection;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->j(Ljava/util/Collection;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x3

    .line 384
    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0}, Lio/requery/query/m;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-virtual {p0}, Lio/requery/query/m;->aGr()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-virtual {p0}, Lio/requery/query/m;->aHH()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    invoke-static {v0}, Lio/requery/util/i;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public i(Ljava/util/Collection;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "TV;>;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;",
            "Ljava/util/Collection<",
            "TV;>;>;"
        }
    .end annotation

    .line 294
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->IN:Lio/requery/query/Operator;

    invoke-direct {v0, p0, v1, p1}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public synthetic i(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->u(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public j(Ljava/util/Collection;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "TV;>;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;",
            "Ljava/util/Collection<",
            "TV;>;>;"
        }
    .end annotation

    .line 311
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 312
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->NOT_IN:Lio/requery/query/Operator;

    invoke-direct {v0, p0, v1, p1}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public synthetic j(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->v(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic k(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->w(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic k(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1, p2}, Lio/requery/query/m;->l(Ljava/lang/Object;Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public l(Ljava/lang/Object;Ljava/lang/Object;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;TV;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 362
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 363
    invoke-static {p2}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x2

    .line 364
    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    .line 365
    new-instance p1, Lio/requery/query/m$a;

    sget-object p2, Lio/requery/query/Operator;->BETWEEN:Lio/requery/query/Operator;

    invoke-direct {p1, p0, p2, v0}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object p1
.end method

.method public synthetic l(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->x(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic m(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->y(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic mp(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->ms(Ljava/lang/String;)Lio/requery/query/m;

    move-result-object p1

    return-object p1
.end method

.method public synthetic mq(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->mv(Ljava/lang/String;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic mr(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 43
    invoke-virtual {p0, p1}, Lio/requery/query/m;->mw(Ljava/lang/String;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public ms(Ljava/lang/String;)Lio/requery/query/m;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/requery/query/m<",
            "TV;>;"
        }
    .end annotation

    .line 64
    new-instance v0, Lio/requery/query/b;

    invoke-direct {v0, p0, p1}, Lio/requery/query/b;-><init>(Lio/requery/query/l;Ljava/lang/String;)V

    return-object v0
.end method

.method public mt(Ljava/lang/String;)Ldef/bqx;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ldef/bqx<",
            "TV;>;"
        }
    .end annotation

    .line 119
    invoke-static {p0, p1}, Ldef/bqx;->a(Lio/requery/query/l;Ljava/lang/String;)Ldef/bqx;

    move-result-object p1

    return-object p1
.end method

.method public mu(Ljava/lang/String;)Ldef/bqo;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ldef/bqo<",
            "TV;>;"
        }
    .end annotation

    .line 144
    new-instance v0, Lio/requery/query/m$1;

    invoke-virtual {p0}, Lio/requery/query/m;->aGr()Ljava/lang/Class;

    move-result-object v1

    invoke-direct {v0, p0, p1, v1}, Lio/requery/query/m$1;-><init>(Lio/requery/query/m;Ljava/lang/String;Ljava/lang/Class;)V

    return-object v0
.end method

.method public mv(Ljava/lang/String;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 350
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 351
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->LIKE:Lio/requery/query/Operator;

    invoke-direct {v0, p0, v1, p1}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public mw(Ljava/lang/String;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 356
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 357
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->NOT_LIKE:Lio/requery/query/Operator;

    invoke-direct {v0, p0, v1, p1}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public n(Lio/requery/query/l;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "TV;>;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;+",
            "Lio/requery/query/l<",
            "TV;>;>;"
        }
    .end annotation

    .line 193
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->EQUAL:Lio/requery/query/Operator;

    invoke-direct {v0, p0, v1, p1}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public o(Lio/requery/query/l;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "TV;>;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;+",
            "Lio/requery/query/l<",
            "TV;>;>;"
        }
    .end annotation

    .line 199
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->NOT_EQUAL:Lio/requery/query/Operator;

    invoke-direct {v0, p0, v1, p1}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public p(Lio/requery/query/l;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "TV;>;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;+",
            "Lio/requery/query/l<",
            "TV;>;>;"
        }
    .end annotation

    .line 205
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->LESS_THAN:Lio/requery/query/Operator;

    invoke-direct {v0, p0, v1, p1}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public q(Lio/requery/query/l;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "TV;>;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;+",
            "Lio/requery/query/l<",
            "TV;>;>;"
        }
    .end annotation

    .line 211
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->GREATER_THAN:Lio/requery/query/Operator;

    invoke-direct {v0, p0, v1, p1}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public qF(I)Ldef/bqu;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ldef/bqu<",
            "TV;>;"
        }
    .end annotation

    .line 114
    invoke-static {p0, p1}, Ldef/bqu;->a(Lio/requery/query/l;I)Ldef/bqu;

    move-result-object p1

    return-object p1
.end method

.method public r(Lio/requery/query/l;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "TV;>;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;+",
            "Lio/requery/query/l<",
            "TV;>;>;"
        }
    .end annotation

    .line 217
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->LESS_THAN_OR_EQUAL:Lio/requery/query/Operator;

    invoke-direct {v0, p0, v1, p1}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public s(Lio/requery/query/l;)Lio/requery/query/z;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "TV;>;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;+",
            "Lio/requery/query/l<",
            "TV;>;>;"
        }
    .end annotation

    .line 223
    new-instance v0, Lio/requery/query/m$a;

    sget-object v1, Lio/requery/query/Operator;->GREATER_THAN_OR_EQUAL:Lio/requery/query/Operator;

    invoke-direct {v0, p0, v1, p1}, Lio/requery/query/m$a;-><init>(Ljava/lang/Object;Lio/requery/query/Operator;Ljava/lang/Object;)V

    return-object v0
.end method

.method public t(Lio/requery/query/l;)Lio/requery/query/z;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "TV;>;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;+",
            "Lio/requery/query/l<",
            "TV;>;>;"
        }
    .end annotation

    .line 259
    invoke-virtual {p0, p1}, Lio/requery/query/m;->n(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public u(Lio/requery/query/l;)Lio/requery/query/z;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "TV;>;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;+",
            "Lio/requery/query/l<",
            "TV;>;>;"
        }
    .end annotation

    .line 265
    invoke-virtual {p0, p1}, Lio/requery/query/m;->o(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public v(Lio/requery/query/l;)Lio/requery/query/z;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "TV;>;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;+",
            "Lio/requery/query/l<",
            "TV;>;>;"
        }
    .end annotation

    .line 271
    invoke-virtual {p0, p1}, Lio/requery/query/m;->p(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public w(Lio/requery/query/l;)Lio/requery/query/z;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "TV;>;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;+",
            "Lio/requery/query/l<",
            "TV;>;>;"
        }
    .end annotation

    .line 277
    invoke-virtual {p0, p1}, Lio/requery/query/m;->q(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public x(Lio/requery/query/l;)Lio/requery/query/z;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "TV;>;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;+",
            "Lio/requery/query/l<",
            "TV;>;>;"
        }
    .end annotation

    .line 283
    invoke-virtual {p0, p1}, Lio/requery/query/m;->r(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public y(Lio/requery/query/l;)Lio/requery/query/z;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "TV;>;)",
            "Lio/requery/query/z<",
            "+",
            "Lio/requery/query/l<",
            "TV;>;+",
            "Lio/requery/query/l<",
            "TV;>;>;"
        }
    .end annotation

    .line 289
    invoke-virtual {p0, p1}, Lio/requery/query/m;->s(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method
