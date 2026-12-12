.class Lio/requery/meta/j$1;
.super Ljava/lang/Object;
.source "ImmutableType.java"

# interfaces
.implements Ldef/btu;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/meta/j;-><init>(Lio/requery/meta/s;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/btu<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic dFr:Lio/requery/meta/j;


# direct methods
.method constructor <init>(Lio/requery/meta/j;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lio/requery/meta/j$1;->dFr:Lio/requery/meta/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 65
    :try_start_0
    iget-object v0, p0, Lio/requery/meta/j$1;->dFr:Lio/requery/meta/j;

    invoke-virtual {v0}, Lio/requery/meta/j;->aGr()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 67
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
