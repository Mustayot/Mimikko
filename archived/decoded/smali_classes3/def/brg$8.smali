.class Ldef/brg$8;
.super Ljava/lang/Object;
.source "WrappedEntityStore.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brg;->j(Ljava/lang/Class;Ljava/lang/Object;)Lio/reactivex/Maybe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "TE;>;"
    }
.end annotation


# instance fields
.field final synthetic aXV:Ljava/lang/Class;

.field final synthetic dEf:Ljava/lang/Object;

.field final synthetic dHp:Ldef/brg;


# direct methods
.method constructor <init>(Ldef/brg;Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 0

    .line 219
    iput-object p1, p0, Ldef/brg$8;->dHp:Ldef/brg;

    iput-object p2, p0, Ldef/brg$8;->aXV:Ljava/lang/Class;

    iput-object p3, p0, Ldef/brg$8;->dEf:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 222
    iget-object v0, p0, Ldef/brg$8;->dHp:Ldef/brg;

    invoke-static {v0}, Ldef/brg;->a(Ldef/brg;)Lio/requery/a;

    move-result-object v0

    iget-object v1, p0, Ldef/brg$8;->aXV:Ljava/lang/Class;

    iget-object v2, p0, Ldef/brg$8;->dEf:Ljava/lang/Object;

    invoke-interface {v0, v1, v2}, Lio/requery/a;->d(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
