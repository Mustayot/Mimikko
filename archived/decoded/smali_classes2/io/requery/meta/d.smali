.class abstract Lio/requery/meta/d;
.super Ljava/lang/Object;
.source "BaseType.java"

# interfaces
.implements Lio/requery/meta/r;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/meta/r<",
        "TT;>;"
    }
.end annotation


# instance fields
.field dCX:Ldef/bts;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bts<",
            "TT;",
            "Lio/requery/proxy/i<",
            "TT;>;>;"
        }
    .end annotation
.end field

.field dEX:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation
.end field

.field dEY:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "-TT;>;"
        }
    .end annotation
.end field

.field dEZ:Lio/requery/meta/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/r<",
            "*>;"
        }
    .end annotation
.end field

.field dFa:Z

.field dFb:Z

.field dFc:Z

.field dFd:Z

.field dFe:Z

.field dFf:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/requery/meta/a<",
            "TT;*>;>;"
        }
    .end annotation
.end field

.field dFg:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/requery/meta/o<",
            "*>;>;"
        }
    .end annotation
.end field

.field dFh:Ldef/btu;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/btu<",
            "TT;>;"
        }
    .end annotation
.end field

.field dFi:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation
.end field

.field dFj:[Ljava/lang/String;

.field dFk:[Ljava/lang/String;

.field dFl:Ldef/btu;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/btu<",
            "*>;"
        }
    .end annotation
.end field

.field dFm:Ldef/bts;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bts<",
            "*TT;>;"
        }
    .end annotation
.end field

.field dFn:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/requery/meta/a<",
            "TT;*>;>;"
        }
    .end annotation
.end field

.field dFo:Lio/requery/meta/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/a<",
            "TT;*>;"
        }
    .end annotation
.end field

.field name:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 53
    iput-boolean v0, p0, Lio/requery/meta/d;->dFa:Z

    .line 54
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lio/requery/meta/d;->dFi:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public aGY()Lio/requery/query/ExpressionType;
    .locals 1

    .line 74
    sget-object v0, Lio/requery/query/ExpressionType;->NAME:Lio/requery/query/ExpressionType;

    return-object v0
.end method

.method public aGZ()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "-TT;>;"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lio/requery/meta/d;->dEY:Ljava/lang/Class;

    return-object v0
.end method

.method public aGr()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lio/requery/meta/d;->dEX:Ljava/lang/Class;

    return-object v0
.end method

.method public aHa()Lio/requery/query/l;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/l<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public aHb()Z
    .locals 1

    .line 84
    iget-object v0, p0, Lio/requery/meta/d;->dFl:Ldef/btu;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public aHc()Z
    .locals 1

    .line 104
    iget-boolean v0, p0, Lio/requery/meta/d;->dFb:Z

    return v0
.end method

.method public aHd()Z
    .locals 1

    .line 109
    iget-boolean v0, p0, Lio/requery/meta/d;->dFe:Z

    return v0
.end method

.method public aHe()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lio/requery/meta/a<",
            "TT;*>;>;"
        }
    .end annotation

    .line 119
    iget-object v0, p0, Lio/requery/meta/d;->dFn:Ljava/util/Set;

    return-object v0
.end method

.method public aHf()Lio/requery/meta/a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/meta/a<",
            "TT;*>;"
        }
    .end annotation

    .line 124
    iget-object v0, p0, Lio/requery/meta/d;->dFo:Lio/requery/meta/a;

    return-object v0
.end method

.method public aHg()Ldef/btu;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<B:",
            "Ljava/lang/Object;",
            ">()",
            "Ldef/btu<",
            "TB;>;"
        }
    .end annotation

    .line 130
    iget-object v0, p0, Lio/requery/meta/d;->dFl:Ldef/btu;

    return-object v0
.end method

.method public aHh()Ldef/bts;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<B:",
            "Ljava/lang/Object;",
            ">()",
            "Ldef/bts<",
            "TB;TT;>;"
        }
    .end annotation

    .line 137
    iget-object v0, p0, Lio/requery/meta/d;->dFm:Ldef/bts;

    return-object v0
.end method

.method public aHi()Ldef/btu;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/btu<",
            "TT;>;"
        }
    .end annotation

    .line 143
    iget-object v0, p0, Lio/requery/meta/d;->dFh:Ldef/btu;

    return-object v0
.end method

.method public aHj()Ldef/bts;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bts<",
            "TT;",
            "Lio/requery/proxy/i<",
            "TT;>;>;"
        }
    .end annotation

    .line 148
    iget-object v0, p0, Lio/requery/meta/d;->dCX:Ldef/bts;

    return-object v0
.end method

.method public aHk()[Ljava/lang/String;
    .locals 1

    .line 153
    iget-object v0, p0, Lio/requery/meta/d;->dFj:[Ljava/lang/String;

    return-object v0
.end method

.method public aHl()[Ljava/lang/String;
    .locals 1

    .line 158
    iget-object v0, p0, Lio/requery/meta/d;->dFk:[Ljava/lang/String;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 163
    instance-of v0, p1, Lio/requery/meta/r;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 164
    check-cast p1, Lio/requery/meta/r;

    .line 165
    invoke-virtual {p0}, Lio/requery/meta/d;->aGr()Ljava/lang/Class;

    move-result-object v0

    invoke-interface {p1}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v2

    invoke-static {v0, v2}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 166
    invoke-virtual {p0}, Lio/requery/meta/d;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lio/requery/meta/r;->getName()Ljava/lang/String;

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

.method public getAttributes()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lio/requery/meta/a<",
            "TT;*>;>;"
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lio/requery/meta/d;->dFf:Ljava/util/Set;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 59
    iget-object v0, p0, Lio/requery/meta/d;->name:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x2

    .line 173
    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Lio/requery/meta/d;->name:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lio/requery/meta/d;->dEX:Ljava/lang/Class;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Lio/requery/util/i;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public isImmutable()Z
    .locals 1

    .line 94
    iget-boolean v0, p0, Lio/requery/meta/d;->dFd:Z

    return v0
.end method

.method public isReadOnly()Z
    .locals 1

    .line 99
    iget-boolean v0, p0, Lio/requery/meta/d;->dFc:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "classType: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/requery/meta/d;->dEX:Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " name: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/requery/meta/d;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " readonly: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lio/requery/meta/d;->dFc:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " immutable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lio/requery/meta/d;->dFd:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " stateless: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lio/requery/meta/d;->dFb:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " cacheable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lio/requery/meta/d;->dFa:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public xU()Z
    .locals 1

    .line 89
    iget-boolean v0, p0, Lio/requery/meta/d;->dFa:Z

    return v0
.end method
