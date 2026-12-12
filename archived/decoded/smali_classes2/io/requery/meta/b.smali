.class public Lio/requery/meta/b;
.super Lio/requery/meta/c;
.source "AttributeBuilder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lio/requery/meta/c<",
        "TT;TV;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TV;>;)V"
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Lio/requery/meta/c;-><init>()V

    .line 45
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lio/requery/meta/b;->name:Ljava/lang/String;

    .line 46
    invoke-static {p2}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Class;

    iput-object p1, p0, Lio/requery/meta/b;->dEt:Ljava/lang/Class;

    .line 47
    iget-object p1, p0, Lio/requery/meta/b;->dEt:Ljava/lang/Class;

    invoke-static {p1}, Lio/requery/meta/PrimitiveKind;->fromClass(Ljava/lang/Class;)Lio/requery/meta/PrimitiveKind;

    move-result-object p1

    iput-object p1, p0, Lio/requery/meta/b;->dEQ:Lio/requery/meta/PrimitiveKind;

    return-void
.end method


# virtual methods
.method public a(Lio/requery/ReferentialAction;)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/ReferentialAction;",
            ")",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 86
    iput-object p1, p0, Lio/requery/meta/b;->dEz:Lio/requery/ReferentialAction;

    return-object p0
.end method

.method public a(Lio/requery/d;)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/d<",
            "TV;*>;)",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 71
    iput-object p1, p0, Lio/requery/meta/b;->dEv:Lio/requery/d;

    return-object p0
.end method

.method public a(Lio/requery/meta/Cardinality;)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/Cardinality;",
            ")",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 56
    iput-object p1, p0, Lio/requery/meta/b;->dEr:Lio/requery/meta/Cardinality;

    return-object p0
.end method

.method public a(Lio/requery/proxy/o;)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/o<",
            "TT;TV;>;)",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 117
    iput-object p1, p0, Lio/requery/meta/b;->dEC:Lio/requery/proxy/o;

    return-object p0
.end method

.method public a(Lio/requery/proxy/y;)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<B:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/proxy/y<",
            "TB;TV;>;)",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 51
    iput-object p1, p0, Lio/requery/meta/b;->dEq:Lio/requery/proxy/y;

    return-object p0
.end method

.method public a(Lio/requery/query/Order;)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/Order;",
            ")",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 152
    iput-object p1, p0, Lio/requery/meta/b;->dEP:Lio/requery/query/Order;

    return-object p0
.end method

.method public varargs a([Lio/requery/CascadeAction;)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lio/requery/CascadeAction;",
            ")",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 61
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object p1

    iput-object p1, p0, Lio/requery/meta/b;->dEs:Ljava/util/Set;

    return-object p0
.end method

.method public bridge synthetic aGA()Ljava/lang/Class;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGA()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGB()Ljava/util/Set;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGB()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGC()Lio/requery/proxy/o;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGC()Lio/requery/proxy/o;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGD()Ljava/lang/Integer;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGD()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGE()Ljava/lang/Class;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGE()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGF()Ldef/btu;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGF()Ldef/btu;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGG()Lio/requery/meta/PrimitiveKind;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGG()Lio/requery/meta/PrimitiveKind;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGH()Ldef/btu;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGH()Ldef/btu;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGI()Lio/requery/query/Order;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGI()Lio/requery/query/Order;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGJ()Lio/requery/proxy/y;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGJ()Lio/requery/proxy/y;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGK()Lio/requery/proxy/y;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGK()Lio/requery/proxy/y;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGL()Ldef/btu;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGL()Ldef/btu;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGM()Ljava/lang/Class;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGM()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGN()Lio/requery/ReferentialAction;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGN()Lio/requery/ReferentialAction;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGO()Z
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGO()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic aGP()Z
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGP()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic aGQ()Z
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGQ()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic aGR()Z
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGR()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic aGS()Z
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGS()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic aGT()Z
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGT()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic aGU()Z
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGU()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic aGV()Z
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGV()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic aGW()Z
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGW()Z

    move-result v0

    return v0
.end method

.method public aGX()Lio/requery/meta/n;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/meta/n<",
            "TT;TV;>;"
        }
    .end annotation

    .line 197
    new-instance v0, Lio/requery/meta/h;

    invoke-direct {v0, p0}, Lio/requery/meta/h;-><init>(Lio/requery/meta/b;)V

    return-object v0
.end method

.method public bridge synthetic aGY()Lio/requery/query/ExpressionType;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGY()Lio/requery/query/ExpressionType;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGq()Lio/requery/proxy/y;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGq()Lio/requery/proxy/y;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGr()Ljava/lang/Class;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGr()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGs()Ljava/lang/String;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGs()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGt()Lio/requery/meta/Cardinality;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGt()Lio/requery/meta/Cardinality;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGu()Ljava/util/Set;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGu()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGv()Lio/requery/d;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGv()Lio/requery/d;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGw()Lio/requery/meta/r;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGw()Lio/requery/meta/r;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGx()Ljava/lang/String;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGx()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGy()Ljava/lang/String;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGy()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic aGz()Lio/requery/ReferentialAction;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->aGz()Lio/requery/ReferentialAction;

    move-result-object v0

    return-object v0
.end method

.method public ao(Ljava/lang/Class;)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 177
    iput-object p1, p0, Lio/requery/meta/b;->dEV:Ljava/lang/Class;

    return-object p0
.end method

.method public b(Ldef/btu;)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/btu<",
            "Lio/requery/meta/a;",
            ">;)",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 137
    iput-object p1, p0, Lio/requery/meta/b;->dEN:Ldef/btu;

    return-object p0
.end method

.method public b(Lio/requery/ReferentialAction;)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/ReferentialAction;",
            ")",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 187
    iput-object p1, p0, Lio/requery/meta/b;->dEW:Lio/requery/ReferentialAction;

    return-object p0
.end method

.method public b(Lio/requery/proxy/y;)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/y<",
            "TT;TV;>;)",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 157
    iput-object p1, p0, Lio/requery/meta/b;->dER:Lio/requery/proxy/y;

    return-object p0
.end method

.method public c(Ldef/btu;)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/btu<",
            "Lio/requery/meta/a;",
            ">;)",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 147
    iput-object p1, p0, Lio/requery/meta/b;->dEO:Ldef/btu;

    return-object p0
.end method

.method public c(Lio/requery/proxy/y;)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/y<",
            "TT;",
            "Lio/requery/proxy/PropertyState;",
            ">;)",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 167
    iput-object p1, p0, Lio/requery/meta/b;->dET:Lio/requery/proxy/y;

    return-object p0
.end method

.method public bridge synthetic c(Lio/requery/meta/r;)V
    .locals 0

    .line 42
    invoke-super {p0, p1}, Lio/requery/meta/c;->c(Lio/requery/meta/r;)V

    return-void
.end method

.method public d(Ldef/btu;)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/btu<",
            "Lio/requery/meta/a;",
            ">;)",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 172
    iput-object p1, p0, Lio/requery/meta/b;->dEU:Ldef/btu;

    return-object p0
.end method

.method public bridge synthetic equals(Ljava/lang/Object;)Z
    .locals 0

    .line 42
    invoke-super {p0, p1}, Lio/requery/meta/c;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public ga(Z)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 91
    iput-boolean p1, p0, Lio/requery/meta/b;->dED:Z

    return-object p0
.end method

.method public gb(Z)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 96
    iput-boolean p1, p0, Lio/requery/meta/b;->dEE:Z

    return-object p0
.end method

.method public gc(Z)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 101
    iput-boolean p1, p0, Lio/requery/meta/b;->dEF:Z

    return-object p0
.end method

.method public gd(Z)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 112
    iput-boolean p1, p0, Lio/requery/meta/b;->dEI:Z

    return-object p0
.end method

.method public ge(Z)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 122
    iput-boolean p1, p0, Lio/requery/meta/b;->isKey:Z

    return-object p0
.end method

.method public bridge synthetic getName()Ljava/lang/String;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getPropertyName()Ljava/lang/String;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->getPropertyName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public gf(Z)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 127
    iput-boolean p1, p0, Lio/requery/meta/b;->dEG:Z

    return-object p0
.end method

.method public gg(Z)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 142
    iput-boolean p1, p0, Lio/requery/meta/b;->dEH:Z

    return-object p0
.end method

.method public gh(Z)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 182
    iput-boolean p1, p0, Lio/requery/meta/b;->dEJ:Z

    return-object p0
.end method

.method public gi(Z)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 192
    iput-boolean p1, p0, Lio/requery/meta/b;->dEK:Z

    return-object p0
.end method

.method public bridge synthetic hashCode()I
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->hashCode()I

    move-result v0

    return v0
.end method

.method public bridge synthetic isReadOnly()Z
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->isReadOnly()Z

    move-result v0

    return v0
.end method

.method public ml(Ljava/lang/String;)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 66
    iput-object p1, p0, Lio/requery/meta/b;->dEu:Ljava/lang/String;

    return-object p0
.end method

.method public mm(Ljava/lang/String;)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 76
    iput-object p1, p0, Lio/requery/meta/b;->dEx:Ljava/lang/String;

    return-object p0
.end method

.method public mn(Ljava/lang/String;)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 81
    iput-object p1, p0, Lio/requery/meta/b;->dEy:Ljava/lang/String;

    return-object p0
.end method

.method public mo(Ljava/lang/String;)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 162
    iput-object p1, p0, Lio/requery/meta/b;->dES:Ljava/lang/String;

    return-object p0
.end method

.method public r(Ljava/lang/Integer;)Lio/requery/meta/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Integer;",
            ")",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 132
    iput-object p1, p0, Lio/requery/meta/b;->dEL:Ljava/lang/Integer;

    return-object p0
.end method

.method public bridge synthetic toString()Ljava/lang/String;
    .locals 1

    .line 42
    invoke-super {p0}, Lio/requery/meta/c;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public varargs w([Ljava/lang/String;)Lio/requery/meta/b;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Lio/requery/meta/b<",
            "TT;TV;>;"
        }
    .end annotation

    .line 106
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lio/requery/meta/b;->dEB:Ljava/util/Set;

    .line 107
    iget-object v0, p0, Lio/requery/meta/b;->dEB:Ljava/util/Set;

    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    return-object p0
.end method
