.class public abstract Ldef/bqo;
.super Lio/requery/query/m;
.source "Function.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bqo$a;,
        Ldef/bqo$b;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Lio/requery/query/m<",
        "TV;>;"
    }
.end annotation


# instance fields
.field private final dEX:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TV;>;"
        }
    .end annotation
.end field

.field private dFL:Ljava/lang/String;

.field private final dHc:Ldef/bqo$b;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TV;>;)V"
        }
    .end annotation

    .line 31
    invoke-direct {p0}, Lio/requery/query/m;-><init>()V

    .line 32
    new-instance v0, Ldef/bqo$b;

    invoke-direct {v0, p1}, Ldef/bqo$b;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ldef/bqo;->dHc:Ldef/bqo$b;

    .line 33
    iput-object p2, p0, Ldef/bqo;->dEX:Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public synthetic a(Lio/requery/query/al;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->e(Lio/requery/query/al;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic a(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1, p2}, Lio/requery/query/m;->c(Ljava/lang/Object;[Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public aGY()Lio/requery/query/ExpressionType;
    .locals 1

    .line 38
    sget-object v0, Lio/requery/query/ExpressionType;->FUNCTION:Lio/requery/query/ExpressionType;

    return-object v0
.end method

.method public aGr()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "TV;>;"
        }
    .end annotation

    .line 54
    iget-object v0, p0, Ldef/bqo;->dEX:Ljava/lang/Class;

    return-object v0
.end method

.method public aHH()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Ldef/bqo;->dFL:Ljava/lang/String;

    return-object v0
.end method

.method public synthetic aHP()Ljava/lang/Object;
    .locals 1

    .line 25
    invoke-super {p0}, Lio/requery/query/m;->aId()Lio/requery/query/z;

    move-result-object v0

    return-object v0
.end method

.method public synthetic aHQ()Ljava/lang/Object;
    .locals 1

    .line 25
    invoke-super {p0}, Lio/requery/query/m;->aIe()Lio/requery/query/z;

    move-result-object v0

    return-object v0
.end method

.method public abstract aIf()[Ljava/lang/Object;
.end method

.method public aJf()Ldef/bqo$b;
    .locals 1

    .line 63
    iget-object v0, p0, Ldef/bqo;->dHc:Ldef/bqo$b;

    return-object v0
.end method

.method public synthetic b(Lio/requery/query/al;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->f(Lio/requery/query/al;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->n(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic b(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1, p2}, Lio/requery/query/m;->d(Ljava/lang/Object;[Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bS(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->ce(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bT(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->cf(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bU(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->cg(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bV(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->ch(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bW(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->ci(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bX(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->cj(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bY(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->ck(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic bZ(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->cl(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic c(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->o(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic ca(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->cm(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic cb(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->cn(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic cc(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->co(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic cd(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->cp(Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic d(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->p(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic e(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->q(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    .line 86
    :cond_0
    instance-of v1, p1, Ldef/bqo;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 87
    check-cast p1, Ldef/bqo;

    .line 88
    invoke-virtual {p0}, Ldef/bqo;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ldef/bqo;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 89
    invoke-virtual {p0}, Ldef/bqo;->aGr()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ldef/bqo;->aGr()Ljava/lang/Class;

    move-result-object v3

    invoke-static {v1, v3}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 90
    invoke-virtual {p0}, Ldef/bqo;->aHH()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ldef/bqo;->aHH()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 91
    invoke-virtual {p0}, Ldef/bqo;->aIf()[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1}, Ldef/bqo;->aIf()[Ljava/lang/Object;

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

.method public synthetic f(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->r(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic g(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->s(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic g(Ljava/util/Collection;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->i(Ljava/util/Collection;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 59
    iget-object v0, p0, Ldef/bqo;->dHc:Ldef/bqo$b;

    invoke-virtual {v0}, Ldef/bqo$b;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public synthetic h(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->t(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic h(Ljava/util/Collection;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->j(Ljava/util/Collection;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x4

    .line 98
    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0}, Ldef/bqo;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-virtual {p0}, Ldef/bqo;->aGr()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-virtual {p0}, Ldef/bqo;->aHH()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    invoke-virtual {p0}, Ldef/bqo;->aIf()[Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    invoke-static {v0}, Lio/requery/util/i;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public synthetic i(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->u(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic j(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->v(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic k(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->w(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic k(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1, p2}, Lio/requery/query/m;->l(Ljava/lang/Object;Ljava/lang/Object;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic l(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->x(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic m(Lio/requery/query/l;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->y(Lio/requery/query/l;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public mA(Ljava/lang/String;)Ldef/bqo;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ldef/bqo<",
            "TV;>;"
        }
    .end annotation

    .line 43
    iput-object p1, p0, Ldef/bqo;->dFL:Ljava/lang/String;

    return-object p0
.end method

.method public synthetic mp(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Ldef/bqo;->mA(Ljava/lang/String;)Ldef/bqo;

    move-result-object p1

    return-object p1
.end method

.method public synthetic mq(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->mv(Ljava/lang/String;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic mr(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-super {p0, p1}, Lio/requery/query/m;->mw(Ljava/lang/String;)Lio/requery/query/z;

    move-result-object p1

    return-object p1
.end method

.method public synthetic ms(Ljava/lang/String;)Lio/requery/query/m;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Ldef/bqo;->mA(Ljava/lang/String;)Ldef/bqo;

    move-result-object p1

    return-object p1
.end method

.method public qI(I)Lio/requery/query/l;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lio/requery/query/l<",
            "*>;"
        }
    .end annotation

    .line 69
    invoke-virtual {p0}, Ldef/bqo;->aIf()[Ljava/lang/Object;

    move-result-object v0

    aget-object p1, v0, p1

    .line 70
    instance-of v0, p1, Lio/requery/query/l;

    if-eqz v0, :cond_0

    .line 71
    check-cast p1, Lio/requery/query/l;

    return-object p1

    :cond_0
    if-nez p1, :cond_1

    const-string p1, "null"

    .line 74
    iget-object v0, p0, Ldef/bqo;->dEX:Ljava/lang/Class;

    invoke-static {p1, v0}, Lio/requery/query/ad;->l(Ljava/lang/String;Ljava/lang/Class;)Lio/requery/query/ad;

    move-result-object p1

    return-object p1

    .line 76
    :cond_1
    new-instance v0, Ldef/bqo$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-direct {v0, p1}, Ldef/bqo$a;-><init>(Ljava/lang/Class;)V

    return-object v0
.end method
