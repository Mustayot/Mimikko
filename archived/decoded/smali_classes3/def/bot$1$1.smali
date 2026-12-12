.class Ldef/bot$1$1;
.super Ljava/lang/Object;
.source "QueryAdapter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bot$1;->aGc()Lio/requery/query/aj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dDc:Lio/requery/query/aj;

.field final synthetic dDd:Ldef/bot$1;


# direct methods
.method constructor <init>(Ldef/bot$1;Lio/requery/query/aj;)V
    .locals 0

    .line 140
    iput-object p1, p0, Ldef/bot$1$1;->dDd:Ldef/bot$1;

    iput-object p2, p0, Ldef/bot$1$1;->dDc:Lio/requery/query/aj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 143
    iget-object v0, p0, Ldef/bot$1$1;->dDd:Ldef/bot$1;

    iget-object v0, v0, Ldef/bot$1;->dDb:Ldef/bot;

    iget-object v1, p0, Ldef/bot$1$1;->dDc:Lio/requery/query/aj;

    invoke-interface {v1}, Lio/requery/query/aj;->aHJ()Lio/requery/util/d;

    move-result-object v1

    check-cast v1, Lio/requery/sql/az;

    invoke-virtual {v0, v1}, Ldef/bot;->a(Lio/requery/sql/az;)V

    return-void
.end method
