.class Ldef/brt$3;
.super Ljava/lang/Object;
.source "DefaultOutput.java"

# interfaces
.implements Lio/requery/sql/av$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brt;->a(Lio/requery/query/f;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dKp:Ldef/brt;

.field final synthetic dKq:Lio/requery/query/l;


# direct methods
.method constructor <init>(Ldef/brt;Lio/requery/query/l;)V
    .locals 0

    .line 331
    iput-object p1, p0, Ldef/brt$3;->dKp:Ldef/brt;

    iput-object p2, p0, Ldef/brt$3;->dKq:Lio/requery/query/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lio/requery/sql/av;Ljava/lang/Object;)V
    .locals 1

    .line 334
    iget-object p1, p0, Ldef/brt$3;->dKp:Ldef/brt;

    iget-object v0, p0, Ldef/brt$3;->dKq:Lio/requery/query/l;

    invoke-virtual {p1, v0, p2}, Ldef/brt;->d(Lio/requery/query/l;Ljava/lang/Object;)V

    return-void
.end method
