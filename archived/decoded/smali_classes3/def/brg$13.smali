.class Ldef/brg$13;
.super Ljava/lang/Object;
.source "WrappedEntityStore.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brg;->d(Ljava/lang/Object;Ljava/lang/Class;)Lio/reactivex/Single;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "TK;>;"
    }
.end annotation


# instance fields
.field final synthetic dEb:Ljava/lang/Object;

.field final synthetic dEg:Ljava/lang/Class;

.field final synthetic dHp:Ldef/brg;


# direct methods
.method constructor <init>(Ldef/brg;Ljava/lang/Object;Ljava/lang/Class;)V
    .locals 0

    .line 84
    iput-object p1, p0, Ldef/brg$13;->dHp:Ldef/brg;

    iput-object p2, p0, Ldef/brg$13;->dEb:Ljava/lang/Object;

    iput-object p3, p0, Ldef/brg$13;->dEg:Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TK;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 87
    iget-object v0, p0, Ldef/brg$13;->dHp:Ldef/brg;

    invoke-static {v0}, Ldef/brg;->a(Ldef/brg;)Lio/requery/a;

    move-result-object v0

    iget-object v1, p0, Ldef/brg$13;->dEb:Ljava/lang/Object;

    iget-object v2, p0, Ldef/brg$13;->dEg:Ljava/lang/Class;

    invoke-interface {v0, v1, v2}, Lio/requery/a;->b(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
