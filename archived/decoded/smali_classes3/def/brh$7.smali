.class Ldef/brh$7;
.super Ljava/lang/Object;
.source "ReactorEntityStore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brh;->B(Ljava/lang/Iterable;)Lreactor/core/publisher/Mono;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dEe:Ljava/lang/Iterable;

.field final synthetic dHr:Ldef/brh;


# direct methods
.method constructor <init>(Ldef/brh;Ljava/lang/Iterable;)V
    .locals 0

    .line 198
    iput-object p1, p0, Ldef/brh$7;->dHr:Ldef/brh;

    iput-object p2, p0, Ldef/brh$7;->dEe:Ljava/lang/Iterable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 201
    iget-object v0, p0, Ldef/brh$7;->dHr:Ldef/brh;

    invoke-static {v0}, Ldef/brh;->a(Ldef/brh;)Lio/requery/a;

    move-result-object v0

    iget-object v1, p0, Ldef/brh$7;->dEe:Ljava/lang/Iterable;

    invoke-interface {v0, v1}, Lio/requery/a;->h(Ljava/lang/Iterable;)Ljava/lang/Void;

    return-void
.end method
