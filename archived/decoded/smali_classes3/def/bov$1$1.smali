.class Ldef/bov$1$1;
.super Ljava/lang/Object;
.source "QueryRecyclerAdapter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bov$1;->aGc()Lio/requery/query/aj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dDh:Lio/requery/sql/az;

.field final synthetic dDi:Ldef/bov$1;


# direct methods
.method constructor <init>(Ldef/bov$1;Lio/requery/sql/az;)V
    .locals 0

    .line 154
    iput-object p1, p0, Ldef/bov$1$1;->dDi:Ldef/bov$1;

    iput-object p2, p0, Ldef/bov$1$1;->dDh:Lio/requery/sql/az;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 157
    iget-object v0, p0, Ldef/bov$1$1;->dDi:Ldef/bov$1;

    iget-object v0, v0, Ldef/bov$1;->dDg:Ldef/bov;

    iget-object v1, p0, Ldef/bov$1$1;->dDh:Lio/requery/sql/az;

    invoke-virtual {v0, v1}, Ldef/bov;->a(Lio/requery/sql/az;)V

    return-void
.end method
