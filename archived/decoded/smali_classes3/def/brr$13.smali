.class Ldef/brr$13;
.super Ljava/lang/Object;
.source "SingleEntityStoreFromBlocking.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brr;->f(Ljava/lang/Object;Ljava/lang/Class;)Lrx/Single;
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

.field final synthetic dHx:Ldef/brr;


# direct methods
.method constructor <init>(Ldef/brr;Ljava/lang/Object;Ljava/lang/Class;)V
    .locals 0

    .line 83
    iput-object p1, p0, Ldef/brr$13;->dHx:Ldef/brr;

    iput-object p2, p0, Ldef/brr$13;->dEb:Ljava/lang/Object;

    iput-object p3, p0, Ldef/brr$13;->dEg:Ljava/lang/Class;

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

    .line 86
    iget-object v0, p0, Ldef/brr$13;->dHx:Ldef/brr;

    invoke-static {v0}, Ldef/brr;->a(Ldef/brr;)Lio/requery/a;

    move-result-object v0

    iget-object v1, p0, Ldef/brr$13;->dEb:Ljava/lang/Object;

    iget-object v2, p0, Ldef/brr$13;->dEg:Ljava/lang/Class;

    invoke-interface {v0, v1, v2}, Lio/requery/a;->b(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
