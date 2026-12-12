.class final Ldef/brp$1;
.super Ljava/lang/Object;
.source "RxSupport.java"

# interfaces
.implements Lrx/functions/Func1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brp;->a(Ldef/brn;)Lrx/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lrx/functions/Func1<",
        "Ljava/util/Set<",
        "Lio/requery/meta/r<",
        "*>;>;",
        "Ldef/brn<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field final synthetic dHw:Ldef/brn;


# direct methods
.method constructor <init>(Ldef/brn;)V
    .locals 0

    .line 56
    iput-object p1, p0, Ldef/brp$1;->dHw:Ldef/brn;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic cE(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 56
    check-cast p1, Ljava/util/Set;

    invoke-virtual {p0, p1}, Ldef/brp$1;->k(Ljava/util/Set;)Ldef/brn;

    move-result-object p1

    return-object p1
.end method

.method public k(Ljava/util/Set;)Ldef/brn;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;)",
            "Ldef/brn<",
            "TT;>;"
        }
    .end annotation

    .line 59
    iget-object p1, p0, Ldef/brp$1;->dHw:Ldef/brn;

    return-object p1
.end method
