.class public Ldef/chy;
.super Ljava/lang/Object;
.source "Property.java"


# instance fields
.field public final dEX:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field public final ecw:I

.field public final ecx:Z

.field public final ecy:Ljava/lang/String;

.field public final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/Class;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput p1, p0, Ldef/chy;->ecw:I

    .line 39
    iput-object p2, p0, Ldef/chy;->dEX:Ljava/lang/Class;

    .line 40
    iput-object p3, p0, Ldef/chy;->name:Ljava/lang/String;

    .line 41
    iput-boolean p4, p0, Ldef/chy;->ecx:Z

    .line 42
    iput-object p5, p0, Ldef/chy;->ecy:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public H(Ljava/util/Collection;)Ldef/cjb;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)",
            "Ldef/cjb;"
        }
    .end annotation

    .line 75
    invoke-interface {p1}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/chy;->aq([Ljava/lang/Object;)Ldef/cjb;

    move-result-object p1

    return-object p1
.end method

.method public I(Ljava/util/Collection;)Ldef/cjb;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)",
            "Ldef/cjb;"
        }
    .end annotation

    .line 87
    invoke-interface {p1}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/chy;->ar([Ljava/lang/Object;)Ldef/cjb;

    move-result-object p1

    return-object p1
.end method

.method public aXI()Ldef/cjb;
    .locals 2

    .line 112
    new-instance v0, Ldef/cjb$b;

    const-string v1, " IS NULL"

    invoke-direct {v0, p0, v1}, Ldef/cjb$b;-><init>(Ldef/chy;Ljava/lang/String;)V

    return-object v0
.end method

.method public aXJ()Ldef/cjb;
    .locals 2

    .line 117
    new-instance v0, Ldef/cjb$b;

    const-string v1, " IS NOT NULL"

    invoke-direct {v0, p0, v1}, Ldef/cjb$b;-><init>(Ldef/chy;Ljava/lang/String;)V

    return-object v0
.end method

.method public varargs aq([Ljava/lang/Object;)Ldef/cjb;
    .locals 3

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " IN ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 69
    array-length v1, p1

    invoke-static {v0, v1}, Ldef/cin;->c(Ljava/lang/StringBuilder;I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x29

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 70
    new-instance v1, Ldef/cjb$b;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, p0, v0, p1}, Ldef/cjb$b;-><init>(Ldef/chy;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1
.end method

.method public varargs ar([Ljava/lang/Object;)Ldef/cjb;
    .locals 3

    .line 80
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " NOT IN ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 81
    array-length v1, p1

    invoke-static {v0, v1}, Ldef/cin;->c(Ljava/lang/StringBuilder;I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x29

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 82
    new-instance v1, Ldef/cjb$b;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, p0, v0, p1}, Ldef/cjb$b;-><init>(Ldef/chy;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1
.end method

.method public ee(Ljava/lang/Object;)Ldef/cjb;
    .locals 2

    .line 47
    new-instance v0, Ldef/cjb$b;

    const-string v1, "=?"

    invoke-direct {v0, p0, v1, p1}, Ldef/cjb$b;-><init>(Ldef/chy;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public ef(Ljava/lang/Object;)Ldef/cjb;
    .locals 2

    .line 52
    new-instance v0, Ldef/cjb$b;

    const-string v1, "<>?"

    invoke-direct {v0, p0, v1, p1}, Ldef/cjb$b;-><init>(Ldef/chy;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public eg(Ljava/lang/Object;)Ldef/cjb;
    .locals 2

    .line 92
    new-instance v0, Ldef/cjb$b;

    const-string v1, ">?"

    invoke-direct {v0, p0, v1, p1}, Ldef/cjb$b;-><init>(Ldef/chy;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public eh(Ljava/lang/Object;)Ldef/cjb;
    .locals 2

    .line 97
    new-instance v0, Ldef/cjb$b;

    const-string v1, "<?"

    invoke-direct {v0, p0, v1, p1}, Ldef/cjb$b;-><init>(Ldef/chy;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public ei(Ljava/lang/Object;)Ldef/cjb;
    .locals 2

    .line 102
    new-instance v0, Ldef/cjb$b;

    const-string v1, ">=?"

    invoke-direct {v0, p0, v1, p1}, Ldef/cjb$b;-><init>(Ldef/chy;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public ej(Ljava/lang/Object;)Ldef/cjb;
    .locals 2

    .line 107
    new-instance v0, Ldef/cjb$b;

    const-string v1, "<=?"

    invoke-direct {v0, p0, v1, p1}, Ldef/cjb$b;-><init>(Ldef/chy;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public p(Ljava/lang/Object;Ljava/lang/Object;)Ldef/cjb;
    .locals 2

    const/4 v0, 0x2

    .line 62
    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    .line 63
    new-instance p1, Ldef/cjb$b;

    const-string p2, " BETWEEN ? AND ?"

    invoke-direct {p1, p0, p2, v0}, Ldef/cjb$b;-><init>(Ldef/chy;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p1
.end method

.method public px(Ljava/lang/String;)Ldef/cjb;
    .locals 2

    .line 57
    new-instance v0, Ldef/cjb$b;

    const-string v1, " LIKE ?"

    invoke-direct {v0, p0, v1, p1}, Ldef/cjb$b;-><init>(Ldef/chy;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method
