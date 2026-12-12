.class public Lio/requery/proxy/ab;
.super Ljava/lang/Object;
.source "ResultInitializer.java"

# interfaces
.implements Lio/requery/proxy/aa;
.implements Lio/requery/proxy/o;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/proxy/aa<",
        "TE;TV;>;",
        "Lio/requery/proxy/o<",
        "TE;TV;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lio/requery/proxy/i;Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/i<",
            "TE;>;",
            "Lio/requery/meta/a<",
            "TE;TV;>;)TV;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 28
    invoke-virtual {p0, p1, p2, v0}, Lio/requery/proxy/ab;->a(Lio/requery/proxy/i;Lio/requery/meta/a;Ldef/btu;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public a(Lio/requery/proxy/i;Lio/requery/meta/a;Ldef/btu;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/proxy/i<",
            "TE;>;",
            "Lio/requery/meta/a<",
            "TE;TV;>;",
            "Ldef/btu<",
            "+",
            "Lio/requery/query/aj<",
            "TU;>;>;)TV;"
        }
    .end annotation

    .line 35
    invoke-interface {p2}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object v0

    .line 36
    new-instance v1, Lio/requery/proxy/c;

    invoke-direct {v1, p1, p2}, Lio/requery/proxy/c;-><init>(Lio/requery/proxy/i;Lio/requery/meta/a;)V

    if-nez p3, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 37
    :cond_0
    invoke-interface {p3}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/aj;

    .line 39
    :goto_0
    const-class p3, Ljava/lang/Iterable;

    invoke-virtual {p3, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 40
    new-instance p3, Lio/requery/query/aa;

    invoke-direct {p3, p1, v1}, Lio/requery/query/aa;-><init>(Lio/requery/query/aj;Lio/requery/proxy/c;)V

    .line 44
    invoke-interface {p2}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 42
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Unsupported result type "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
