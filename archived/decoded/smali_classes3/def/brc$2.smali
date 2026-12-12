.class Ldef/brc$2;
.super Ljava/lang/Object;
.source "ReactiveResult.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brc;->aJk()Lio/reactivex/Maybe;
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
.field final synthetic dHi:Ldef/brc;


# direct methods
.method constructor <init>(Ldef/brc;)V
    .locals 0

    .line 69
    iput-object p1, p0, Ldef/brc$2;->dHi:Ldef/brc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Object;
    .locals 1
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

    .line 72
    iget-object v0, p0, Ldef/brc$2;->dHi:Ldef/brc;

    invoke-virtual {v0}, Ldef/brc;->aHI()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
