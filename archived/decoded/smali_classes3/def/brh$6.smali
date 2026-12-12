.class Ldef/brh$6;
.super Ljava/lang/Object;
.source "ReactorEntityStore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brh;->cC(Ljava/lang/Object;)Lreactor/core/publisher/Mono;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dEb:Ljava/lang/Object;

.field final synthetic dHr:Ldef/brh;


# direct methods
.method constructor <init>(Ldef/brh;Ljava/lang/Object;)V
    .locals 0

    .line 188
    iput-object p1, p0, Ldef/brh$6;->dHr:Ldef/brh;

    iput-object p2, p0, Ldef/brh$6;->dEb:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 191
    iget-object v0, p0, Ldef/brh$6;->dHr:Ldef/brh;

    invoke-static {v0}, Ldef/brh;->a(Ldef/brh;)Lio/requery/a;

    move-result-object v0

    iget-object v1, p0, Ldef/brh$6;->dEb:Ljava/lang/Object;

    invoke-interface {v0, v1}, Lio/requery/a;->bt(Ljava/lang/Object;)Ljava/lang/Void;

    return-void
.end method
