.class Ldef/cjf$2;
.super Ljava/lang/Object;
.source "RxTransaction.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/cjf;->f(Ljava/util/concurrent/Callable;)Lrx/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic eet:Ldef/cjf;

.field final synthetic val$callable:Ljava/util/concurrent/Callable;


# direct methods
.method constructor <init>(Ldef/cjf;Ljava/util/concurrent/Callable;)V
    .locals 0

    .line 62
    iput-object p1, p0, Ldef/cjf$2;->eet:Ldef/cjf;

    iput-object p2, p0, Ldef/cjf$2;->val$callable:Ljava/util/concurrent/Callable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 65
    iget-object v0, p0, Ldef/cjf$2;->eet:Ldef/cjf;

    invoke-static {v0}, Ldef/cjf;->a(Ldef/cjf;)Ldef/chs;

    move-result-object v0

    iget-object v1, p0, Ldef/cjf$2;->val$callable:Ljava/util/concurrent/Callable;

    invoke-virtual {v0, v1}, Ldef/chs;->b(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
