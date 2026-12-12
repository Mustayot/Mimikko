.class Lio/requery/query/e$1;
.super Ljava/lang/Object;
.source "BaseScalar.java"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/query/e;->a(Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "TE;>;"
    }
.end annotation


# instance fields
.field final synthetic dFS:Lio/requery/query/e;


# direct methods
.method constructor <init>(Lio/requery/query/e;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lio/requery/query/e$1;->dFS:Lio/requery/query/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lio/requery/query/e$1;->dFS:Lio/requery/query/e;

    invoke-virtual {v0}, Lio/requery/query/e;->value()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
