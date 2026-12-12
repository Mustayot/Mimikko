.class final Ldef/brh$9;
.super Ljava/lang/Object;
.source "ReactorEntityStore.java"

# interfaces
.implements Ldef/bts;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brh;->l(Lio/requery/query/al;)Lio/requery/query/element/k;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bts<",
        "Lio/requery/query/aj<",
        "TE;>;",
        "Ldef/brj<",
        "TE;>;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 301
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 301
    check-cast p1, Lio/requery/query/aj;

    invoke-virtual {p0, p1}, Ldef/brh$9;->c(Lio/requery/query/aj;)Ldef/brj;

    move-result-object p1

    return-object p1
.end method

.method public c(Lio/requery/query/aj;)Ldef/brj;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/aj<",
            "TE;>;)",
            "Ldef/brj<",
            "TE;>;"
        }
    .end annotation

    .line 304
    new-instance v0, Ldef/brj;

    invoke-direct {v0, p1}, Ldef/brj;-><init>(Lio/requery/query/aj;)V

    return-object v0
.end method
