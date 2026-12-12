.class public Lio/requery/meta/e;
.super Lio/requery/meta/b;
.source "CollectionAttributeBuilder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "C::",
        "Ljava/util/Collection;",
        "E:",
        "Ljava/lang/Object;",
        ">",
        "Lio/requery/meta/b<",
        "TT;TC;>;"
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
            "Ljava/util/Collection;",
            ">;",
            "Ljava/lang/Class<",
            "TE;>;)V"
        }
    .end annotation

    .line 29
    invoke-direct {p0, p1, p2}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    .line 30
    invoke-static {p3}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Class;

    iput-object p1, p0, Lio/requery/meta/e;->dEA:Ljava/lang/Class;

    .line 31
    new-instance p1, Lio/requery/proxy/d;

    invoke-direct {p1}, Lio/requery/proxy/d;-><init>()V

    invoke-virtual {p0, p1}, Lio/requery/meta/e;->a(Lio/requery/proxy/o;)Lio/requery/meta/b;

    return-void
.end method
