.class public interface abstract Ldef/bwd;
.super Ljava/lang/Object;
.source "ContinuationInterceptor.kt"

# interfaces
.implements Ldef/bwe$b;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bwd$a;,
        Ldef/bwd$b;
    }
.end annotation

.annotation build Lkotlin/ad;
    aMJ = "1.1"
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
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008g\u0018\u0000 \u00062\u00020\u0001:\u0001\u0006J\"\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u0002H\u00040\u0003\"\u0004\u0008\u0000\u0010\u00042\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u0002H\u00040\u0003H&\u00a8\u0006\u0007"
    }
    aMD = {
        "Lkotlin/coroutines/experimental/ContinuationInterceptor;",
        "Lkotlin/coroutines/experimental/CoroutineContext$Element;",
        "interceptContinuation",
        "Lkotlin/coroutines/experimental/Continuation;",
        "T",
        "continuation",
        "Key",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# static fields
.field public static final dOj:Ldef/bwd$b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Ldef/bwd$b;->dOk:Ldef/bwd$b;

    sput-object v0, Ldef/bwd;->dOj:Ldef/bwd$b;

    return-void
.end method


# virtual methods
.method public abstract a(Ldef/bwc;)Ldef/bwc;
    .param p1    # Ldef/bwc;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/bwc<",
            "-TT;>;)",
            "Ldef/bwc<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation
.end method
