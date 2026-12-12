.class final Ldef/brg$11;
.super Ljava/lang/Object;
.source "WrappedEntityStore.java"

# interfaces
.implements Ldef/bts;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brg;->m(Lio/requery/query/al;)Lio/requery/query/element/k;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bts<",
        "Lio/requery/query/an<",
        "TE;>;",
        "Ldef/brd<",
        "TE;>;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 334
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lio/requery/query/an;)Ldef/brd;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/an<",
            "TE;>;)",
            "Ldef/brd<",
            "TE;>;"
        }
    .end annotation

    .line 337
    new-instance v0, Ldef/brd;

    invoke-direct {v0, p1}, Ldef/brd;-><init>(Lio/requery/query/an;)V

    return-object v0
.end method

.method public synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 334
    check-cast p1, Lio/requery/query/an;

    invoke-virtual {p0, p1}, Ldef/brg$11;->a(Lio/requery/query/an;)Ldef/brd;

    move-result-object p1

    return-object p1
.end method
