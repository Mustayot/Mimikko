.class abstract Lio/requery/meta/c;
.super Lio/requery/query/m;
.source "BaseAttribute.java"

# interfaces
.implements Lio/requery/meta/n;
.implements Lio/requery/meta/t;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lio/requery/query/m<",
        "TV;>;",
        "Lio/requery/meta/n<",
        "TT;TV;>;",
        "Lio/requery/meta/t<",
        "TT;>;"
    }
.end annotation


# instance fields
.field dEA:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field dEB:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field dEC:Lio/requery/proxy/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/proxy/o<",
            "TT;TV;>;"
        }
    .end annotation
.end field

.field dED:Z

.field dEE:Z

.field dEF:Z

.field dEG:Z

.field dEH:Z

.field dEI:Z

.field dEJ:Z

.field dEK:Z

.field dEL:Ljava/lang/Integer;

.field dEM:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field dEN:Ldef/btu;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/btu<",
            "Lio/requery/meta/a;",
            ">;"
        }
    .end annotation
.end field

.field dEO:Ldef/btu;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/btu<",
            "Lio/requery/meta/a;",
            ">;"
        }
    .end annotation
.end field

.field dEP:Lio/requery/query/Order;

.field dEQ:Lio/requery/meta/PrimitiveKind;

.field dER:Lio/requery/proxy/y;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/proxy/y<",
            "TT;TV;>;"
        }
    .end annotation
.end field

.field dES:Ljava/lang/String;

.field dET:Lio/requery/proxy/y;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/proxy/y<",
            "TT;",
            "Lio/requery/proxy/PropertyState;",
            ">;"
        }
    .end annotation
.end field

.field dEU:Ldef/btu;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/btu<",
            "Lio/requery/meta/a;",
            ">;"
        }
    .end annotation
.end field

.field dEV:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field dEW:Lio/requery/ReferentialAction;

.field dEq:Lio/requery/proxy/y;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/proxy/y<",
            "*TV;>;"
        }
    .end annotation
.end field

.field dEr:Lio/requery/meta/Cardinality;

.field dEs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/requery/CascadeAction;",
            ">;"
        }
    .end annotation
.end field

.field dEt:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TV;>;"
        }
    .end annotation
.end field

.field dEu:Ljava/lang/String;

.field dEv:Lio/requery/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/d<",
            "TV;*>;"
        }
    .end annotation
.end field

.field dEw:Lio/requery/meta/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/r<",
            "TT;>;"
        }
    .end annotation
.end field

.field dEx:Ljava/lang/String;

.field dEy:Ljava/lang/String;

.field dEz:Lio/requery/ReferentialAction;

.field isKey:Z

.field name:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Lio/requery/query/m;-><init>()V

    return-void
.end method


# virtual methods
.method public aGA()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lio/requery/meta/c;->dEA:Ljava/lang/Class;

    return-object v0
.end method

.method public aGB()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 135
    iget-object v0, p0, Lio/requery/meta/c;->dEB:Ljava/util/Set;

    return-object v0
.end method

.method public aGC()Lio/requery/proxy/o;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/proxy/o<",
            "TT;TV;>;"
        }
    .end annotation

    .line 140
    iget-object v0, p0, Lio/requery/meta/c;->dEC:Lio/requery/proxy/o;

    return-object v0
.end method

.method public aGD()Ljava/lang/Integer;
    .locals 1

    .line 145
    iget-object v0, p0, Lio/requery/meta/c;->dEv:Lio/requery/d;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/requery/meta/c;->dEv:Lio/requery/d;

    invoke-interface {v0}, Lio/requery/d;->getPersistedSize()Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/requery/meta/c;->dEL:Ljava/lang/Integer;

    :goto_0
    return-object v0
.end method

.method public aGE()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 150
    iget-object v0, p0, Lio/requery/meta/c;->dEM:Ljava/lang/Class;

    return-object v0
.end method

.method public aGF()Ldef/btu;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/btu<",
            "Lio/requery/meta/a;",
            ">;"
        }
    .end annotation

    .line 155
    iget-object v0, p0, Lio/requery/meta/c;->dEN:Ldef/btu;

    return-object v0
.end method

.method public aGG()Lio/requery/meta/PrimitiveKind;
    .locals 1

    .line 175
    iget-object v0, p0, Lio/requery/meta/c;->dEQ:Lio/requery/meta/PrimitiveKind;

    return-object v0
.end method

.method public aGH()Ldef/btu;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/btu<",
            "Lio/requery/meta/a;",
            ">;"
        }
    .end annotation

    .line 165
    iget-object v0, p0, Lio/requery/meta/c;->dEO:Ldef/btu;

    return-object v0
.end method

.method public aGI()Lio/requery/query/Order;
    .locals 1

    .line 170
    iget-object v0, p0, Lio/requery/meta/c;->dEP:Lio/requery/query/Order;

    return-object v0
.end method

.method public aGJ()Lio/requery/proxy/y;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/proxy/y<",
            "TT;TV;>;"
        }
    .end annotation

    .line 180
    iget-object v0, p0, Lio/requery/meta/c;->dER:Lio/requery/proxy/y;

    return-object v0
.end method

.method public aGK()Lio/requery/proxy/y;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/proxy/y<",
            "TT;",
            "Lio/requery/proxy/PropertyState;",
            ">;"
        }
    .end annotation

    .line 190
    iget-object v0, p0, Lio/requery/meta/c;->dET:Lio/requery/proxy/y;

    return-object v0
.end method

.method public aGL()Ldef/btu;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/btu<",
            "Lio/requery/meta/a;",
            ">;"
        }
    .end annotation

    .line 195
    iget-object v0, p0, Lio/requery/meta/c;->dEU:Ldef/btu;

    return-object v0
.end method

.method public aGM()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 200
    iget-object v0, p0, Lio/requery/meta/c;->dEV:Ljava/lang/Class;

    return-object v0
.end method

.method public aGN()Lio/requery/ReferentialAction;
    .locals 1

    .line 205
    iget-object v0, p0, Lio/requery/meta/c;->dEW:Lio/requery/ReferentialAction;

    return-object v0
.end method

.method public aGO()Z
    .locals 1

    .line 210
    iget-object v0, p0, Lio/requery/meta/c;->dEr:Lio/requery/meta/Cardinality;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public aGP()Z
    .locals 1

    .line 215
    iget-boolean v0, p0, Lio/requery/meta/c;->dED:Z

    return v0
.end method

.method public aGQ()Z
    .locals 1

    .line 220
    iget-boolean v0, p0, Lio/requery/meta/c;->dEE:Z

    return v0
.end method

.method public aGR()Z
    .locals 1

    .line 225
    iget-boolean v0, p0, Lio/requery/meta/c;->dEF:Z

    return v0
.end method

.method public aGS()Z
    .locals 1

    .line 230
    iget-boolean v0, p0, Lio/requery/meta/c;->isKey:Z

    return v0
.end method

.method public aGT()Z
    .locals 1

    .line 235
    iget-boolean v0, p0, Lio/requery/meta/c;->dEG:Z

    return v0
.end method

.method public aGU()Z
    .locals 1

    .line 240
    iget-boolean v0, p0, Lio/requery/meta/c;->dEH:Z

    return v0
.end method

.method public aGV()Z
    .locals 1

    .line 245
    iget-boolean v0, p0, Lio/requery/meta/c;->dEJ:Z

    return v0
.end method

.method public aGW()Z
    .locals 1

    .line 255
    iget-boolean v0, p0, Lio/requery/meta/c;->dEK:Z

    return v0
.end method

.method public aGY()Lio/requery/query/ExpressionType;
    .locals 1

    .line 130
    sget-object v0, Lio/requery/query/ExpressionType;->ATTRIBUTE:Lio/requery/query/ExpressionType;

    return-object v0
.end method

.method public aGq()Lio/requery/proxy/y;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/proxy/y<",
            "*TV;>;"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lio/requery/meta/c;->dEq:Lio/requery/proxy/y;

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

    .line 80
    iget-object v0, p0, Lio/requery/meta/c;->dEt:Ljava/lang/Class;

    return-object v0
.end method

.method public aGs()Ljava/lang/String;
    .locals 1

    .line 95
    iget-object v0, p0, Lio/requery/meta/c;->dEu:Ljava/lang/String;

    return-object v0
.end method

.method public aGt()Lio/requery/meta/Cardinality;
    .locals 1

    .line 85
    iget-object v0, p0, Lio/requery/meta/c;->dEr:Lio/requery/meta/Cardinality;

    return-object v0
.end method

.method public aGu()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lio/requery/CascadeAction;",
            ">;"
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lio/requery/meta/c;->dEs:Ljava/util/Set;

    if-nez v0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/requery/meta/c;->dEs:Ljava/util/Set;

    :goto_0
    return-object v0
.end method

.method public aGv()Lio/requery/d;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/d<",
            "TV;*>;"
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lio/requery/meta/c;->dEv:Lio/requery/d;

    return-object v0
.end method

.method public aGw()Lio/requery/meta/r;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/meta/r<",
            "TT;>;"
        }
    .end annotation

    .line 105
    iget-object v0, p0, Lio/requery/meta/c;->dEw:Lio/requery/meta/r;

    return-object v0
.end method

.method public aGx()Ljava/lang/String;
    .locals 1

    .line 110
    iget-object v0, p0, Lio/requery/meta/c;->dEx:Ljava/lang/String;

    return-object v0
.end method

.method public aGy()Ljava/lang/String;
    .locals 1

    .line 115
    iget-object v0, p0, Lio/requery/meta/c;->dEy:Ljava/lang/String;

    return-object v0
.end method

.method public aGz()Lio/requery/ReferentialAction;
    .locals 1

    .line 120
    iget-object v0, p0, Lio/requery/meta/c;->dEz:Lio/requery/ReferentialAction;

    return-object v0
.end method

.method public c(Lio/requery/meta/r;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/r<",
            "TT;>;)V"
        }
    .end annotation

    .line 282
    iput-object p1, p0, Lio/requery/meta/c;->dEw:Lio/requery/meta/r;

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 260
    instance-of v0, p1, Lio/requery/meta/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 261
    check-cast p1, Lio/requery/meta/a;

    .line 262
    iget-object v0, p0, Lio/requery/meta/c;->name:Ljava/lang/String;

    invoke-interface {p1}, Lio/requery/meta/a;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/requery/meta/c;->dEt:Ljava/lang/Class;

    .line 263
    invoke-interface {p1}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object v2

    invoke-static {v0, v2}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/requery/meta/c;->dEw:Lio/requery/meta/r;

    .line 264
    invoke-interface {p1}, Lio/requery/meta/a;->aGw()Lio/requery/meta/r;

    move-result-object p1

    invoke-static {v0, p1}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    :cond_1
    return v1
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 160
    iget-object v0, p0, Lio/requery/meta/c;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPropertyName()Ljava/lang/String;
    .locals 1

    .line 185
    iget-object v0, p0, Lio/requery/meta/c;->dES:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x3

    .line 271
    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Lio/requery/meta/c;->name:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lio/requery/meta/c;->dEt:Ljava/lang/Class;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-object v1, p0, Lio/requery/meta/c;->dEw:Lio/requery/meta/r;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    invoke-static {v0}, Lio/requery/util/i;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public isReadOnly()Z
    .locals 1

    .line 250
    iget-boolean v0, p0, Lio/requery/meta/c;->dEI:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 276
    invoke-virtual {p0}, Lio/requery/meta/c;->aGw()Lio/requery/meta/r;

    move-result-object v0

    if-nez v0, :cond_0

    .line 277
    invoke-virtual {p0}, Lio/requery/meta/c;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lio/requery/meta/c;->aGw()Lio/requery/meta/r;

    move-result-object v1

    invoke-interface {v1}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lio/requery/meta/c;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method
