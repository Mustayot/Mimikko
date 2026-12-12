.class final Ldef/bre$1;
.super Ljava/lang/Object;
.source "ReactiveSupport.java"

# interfaces
.implements Lio/reactivex/functions/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bre;->a(Ldef/brc;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "Ljava/util/Set<",
        "Lio/requery/meta/r<",
        "*>;>;",
        "Ldef/brc<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field final synthetic dHk:Ldef/brc;


# direct methods
.method constructor <init>(Ldef/brc;)V
    .locals 0

    .line 55
    iput-object p1, p0, Ldef/bre$1;->dHk:Ldef/brc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 55
    check-cast p1, Ljava/util/Set;

    invoke-virtual {p0, p1}, Ldef/bre$1;->i(Ljava/util/Set;)Ldef/brc;

    move-result-object p1

    return-object p1
.end method

.method public i(Ljava/util/Set;)Ldef/brc;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;)",
            "Ldef/brc<",
            "TT;>;"
        }
    .end annotation

    .line 58
    iget-object p1, p0, Ldef/bre$1;->dHk:Ldef/brc;

    return-object p1
.end method
