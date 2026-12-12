.class Lio/requery/query/element/c;
.super Ljava/lang/Object;
.source "ExtendQueryOperation.java"

# interfaces
.implements Lio/requery/query/element/l;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:TS;S:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/query/element/l<",
        "TS;>;"
    }
.end annotation


# instance fields
.field private final dGr:Ldef/bts;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bts<",
            "TS;TT;>;"
        }
    .end annotation
.end field

.field private final dGs:Lio/requery/query/element/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/query/element/l<",
            "TS;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ldef/bts;Lio/requery/query/element/l;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bts<",
            "TS;TT;>;",
            "Lio/requery/query/element/l<",
            "TS;>;)V"
        }
    .end annotation

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lio/requery/query/element/c;->dGr:Ldef/bts;

    .line 27
    iput-object p2, p0, Lio/requery/query/element/c;->dGs:Lio/requery/query/element/l;

    return-void
.end method


# virtual methods
.method public a(Lio/requery/query/element/k;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/element/k<",
            "TS;>;)TS;"
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lio/requery/query/element/c;->dGr:Ldef/bts;

    iget-object v1, p0, Lio/requery/query/element/c;->dGs:Lio/requery/query/element/l;

    invoke-interface {v1, p1}, Lio/requery/query/element/l;->a(Lio/requery/query/element/k;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
