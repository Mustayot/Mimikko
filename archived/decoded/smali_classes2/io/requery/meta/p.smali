.class public Lio/requery/meta/p;
.super Lio/requery/meta/b;
.source "ResultAttributeBuilder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "V::",
        "Ljava/lang/Iterable<",
        "TE;>;E:",
        "Ljava/lang/Object;",
        ">",
        "Lio/requery/meta/b<",
        "TT;TV;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Ljava/lang/Iterable;",
            ">;",
            "Ljava/lang/Class<",
            "TE;>;)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1, p2}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    .line 28
    invoke-static {p3}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Class;

    iput-object p1, p0, Lio/requery/meta/p;->dEA:Ljava/lang/Class;

    .line 29
    new-instance p1, Lio/requery/proxy/ab;

    invoke-direct {p1}, Lio/requery/proxy/ab;-><init>()V

    invoke-virtual {p0, p1}, Lio/requery/meta/p;->a(Lio/requery/proxy/o;)Lio/requery/meta/b;

    return-void
.end method
