.class final Lio/requery/meta/h;
.super Lio/requery/meta/c;
.source "ImmutableAttribute.java"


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
.method constructor <init>(Lio/requery/meta/b;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/b<",
            "TT;TV;>;)V"
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Lio/requery/meta/c;-><init>()V

    .line 22
    invoke-virtual {p1}, Lio/requery/meta/b;->aGq()Lio/requery/proxy/y;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dEq:Lio/requery/proxy/y;

    .line 23
    invoke-virtual {p1}, Lio/requery/meta/b;->aGt()Lio/requery/meta/Cardinality;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dEr:Lio/requery/meta/Cardinality;

    .line 24
    invoke-virtual {p1}, Lio/requery/meta/b;->aGu()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dEs:Ljava/util/Set;

    .line 25
    invoke-virtual {p1}, Lio/requery/meta/b;->aGr()Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dEt:Ljava/lang/Class;

    .line 26
    invoke-virtual {p1}, Lio/requery/meta/b;->aGs()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dEu:Ljava/lang/String;

    .line 27
    invoke-virtual {p1}, Lio/requery/meta/b;->aGv()Lio/requery/d;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dEv:Lio/requery/d;

    .line 28
    invoke-virtual {p1}, Lio/requery/meta/b;->aGx()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dEx:Ljava/lang/String;

    .line 29
    invoke-virtual {p1}, Lio/requery/meta/b;->aGy()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dEy:Ljava/lang/String;

    .line 30
    invoke-virtual {p1}, Lio/requery/meta/b;->aGz()Lio/requery/ReferentialAction;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dEz:Lio/requery/ReferentialAction;

    .line 31
    invoke-virtual {p1}, Lio/requery/meta/b;->aGA()Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dEA:Ljava/lang/Class;

    .line 32
    invoke-virtual {p1}, Lio/requery/meta/b;->aGB()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dEB:Ljava/util/Set;

    .line 33
    invoke-virtual {p1}, Lio/requery/meta/b;->aGC()Lio/requery/proxy/o;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dEC:Lio/requery/proxy/o;

    .line 34
    invoke-virtual {p1}, Lio/requery/meta/b;->aGP()Z

    move-result v0

    iput-boolean v0, p0, Lio/requery/meta/h;->dED:Z

    .line 35
    invoke-virtual {p1}, Lio/requery/meta/b;->aGQ()Z

    move-result v0

    iput-boolean v0, p0, Lio/requery/meta/h;->dEE:Z

    .line 36
    invoke-virtual {p1}, Lio/requery/meta/b;->aGR()Z

    move-result v0

    iput-boolean v0, p0, Lio/requery/meta/h;->dEF:Z

    .line 37
    invoke-virtual {p1}, Lio/requery/meta/b;->aGS()Z

    move-result v0

    iput-boolean v0, p0, Lio/requery/meta/h;->isKey:Z

    .line 38
    invoke-virtual {p1}, Lio/requery/meta/b;->aGT()Z

    move-result v0

    iput-boolean v0, p0, Lio/requery/meta/h;->dEG:Z

    .line 39
    invoke-virtual {p1}, Lio/requery/meta/b;->aGU()Z

    move-result v0

    iput-boolean v0, p0, Lio/requery/meta/h;->dEH:Z

    .line 40
    invoke-virtual {p1}, Lio/requery/meta/b;->isReadOnly()Z

    move-result v0

    iput-boolean v0, p0, Lio/requery/meta/h;->dEI:Z

    .line 41
    invoke-virtual {p1}, Lio/requery/meta/b;->aGV()Z

    move-result v0

    iput-boolean v0, p0, Lio/requery/meta/h;->dEJ:Z

    .line 42
    invoke-virtual {p1}, Lio/requery/meta/b;->aGW()Z

    move-result v0

    iput-boolean v0, p0, Lio/requery/meta/h;->dEK:Z

    .line 43
    invoke-virtual {p1}, Lio/requery/meta/b;->aGD()Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dEL:Ljava/lang/Integer;

    .line 44
    invoke-virtual {p1}, Lio/requery/meta/b;->aGE()Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dEM:Ljava/lang/Class;

    .line 45
    invoke-virtual {p1}, Lio/requery/meta/b;->aGF()Ldef/btu;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dEN:Ldef/btu;

    .line 46
    invoke-virtual {p1}, Lio/requery/meta/b;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->name:Ljava/lang/String;

    .line 47
    invoke-virtual {p1}, Lio/requery/meta/b;->aGH()Ldef/btu;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dEO:Ldef/btu;

    .line 48
    invoke-virtual {p1}, Lio/requery/meta/b;->aGI()Lio/requery/query/Order;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dEP:Lio/requery/query/Order;

    .line 49
    invoke-virtual {p1}, Lio/requery/meta/b;->aGG()Lio/requery/meta/PrimitiveKind;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dEQ:Lio/requery/meta/PrimitiveKind;

    .line 50
    invoke-virtual {p1}, Lio/requery/meta/b;->aGJ()Lio/requery/proxy/y;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dER:Lio/requery/proxy/y;

    .line 51
    invoke-virtual {p1}, Lio/requery/meta/b;->getPropertyName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dES:Ljava/lang/String;

    .line 52
    invoke-virtual {p1}, Lio/requery/meta/b;->aGK()Lio/requery/proxy/y;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dET:Lio/requery/proxy/y;

    .line 53
    invoke-virtual {p1}, Lio/requery/meta/b;->aGL()Ldef/btu;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dEU:Ldef/btu;

    .line 54
    invoke-virtual {p1}, Lio/requery/meta/b;->aGM()Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lio/requery/meta/h;->dEV:Ljava/lang/Class;

    .line 55
    invoke-virtual {p1}, Lio/requery/meta/b;->aGN()Lio/requery/ReferentialAction;

    move-result-object p1

    iput-object p1, p0, Lio/requery/meta/h;->dEW:Lio/requery/ReferentialAction;

    return-void
.end method
