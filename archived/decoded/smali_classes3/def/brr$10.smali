.class final Ldef/brr$10;
.super Ljava/lang/Object;
.source "SingleEntityStoreFromBlocking.java"

# interfaces
.implements Ldef/bts;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brr;->l(Lio/requery/query/al;)Lio/requery/query/element/k;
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
        "Ldef/brn<",
        "TE;>;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 320
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 320
    check-cast p1, Lio/requery/query/aj;

    invoke-virtual {p0, p1}, Ldef/brr$10;->d(Lio/requery/query/aj;)Ldef/brn;

    move-result-object p1

    return-object p1
.end method

.method public d(Lio/requery/query/aj;)Ldef/brn;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/aj<",
            "TE;>;)",
            "Ldef/brn<",
            "TE;>;"
        }
    .end annotation

    .line 323
    new-instance v0, Ldef/brn;

    invoke-direct {v0, p1}, Ldef/brn;-><init>(Lio/requery/query/aj;)V

    return-object v0
.end method
