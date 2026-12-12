.class public final Ldef/bvy$a;
.super Ljava/lang/Thread;
.source "Thread.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bvy;->a(ZZLjava/lang/ClassLoader;Ljava/lang/String;ILdef/bxo;)Ljava/lang/Thread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xa
    }
    aMB = {
        0x1,
        0x0,
        0x2
    }
    aMC = {
        "\u0000\u0013\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0003\u001a\u00020\u0004H\u0016\u00a8\u0006\u0005"
    }
    aMD = {
        "kotlin/concurrent/ThreadsKt$thread$thread$1",
        "Ljava/lang/Thread;",
        "(Lkotlin/jvm/functions/Function0;)V",
        "run",
        "",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field final synthetic dOf:Ldef/bxo;


# direct methods
.method constructor <init>(Ldef/bxo;)V
    .locals 0

    .line 16
    iput-object p1, p0, Ldef/bvy$a;->dOf:Ldef/bxo;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 18
    iget-object v0, p0, Ldef/bvy$a;->dOf:Ldef/bxo;

    invoke-interface {v0}, Ldef/bxo;->invoke()Ljava/lang/Object;

    return-void
.end method
