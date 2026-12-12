.class public final Ldef/ccj;
.super Ljava/lang/Object;
.source "Sequences.kt"

# interfaces
.implements Ldef/ccq;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/ccq<",
        "TT;>;"
    }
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
        "\u0000 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010(\n\u0000\u0008\u0000\u0018\u0000*\u0004\u0008\u0000\u0010\u00012\u0008\u0012\u0004\u0012\u0002H\u00010\u0002B\'\u0012\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0002\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0002\u0010\u0007J\u000f\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00028\u00000\tH\u0096\u0002R\u001a\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0002X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\n"
    }
    aMD = {
        "Lkotlin/sequences/DropWhileSequence;",
        "T",
        "Lkotlin/sequences/Sequence;",
        "sequence",
        "predicate",
        "Lkotlin/Function1;",
        "",
        "(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)V",
        "iterator",
        "",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field private final dQC:Ldef/ccq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ccq<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final dQE:Ldef/bxp;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bxp<",
            "TT;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/ccq;Ldef/bxp;)V
    .locals 1
    .param p1    # Ldef/ccq;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Ldef/bxp;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ccq<",
            "+TT;>;",
            "Ldef/bxp<",
            "-TT;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const-string v0, "sequence"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "predicate"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 446
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/ccj;->dQC:Ldef/ccq;

    iput-object p2, p0, Ldef/ccj;->dQE:Ldef/bxp;

    return-void
.end method

.method public static final synthetic a(Ldef/ccj;)Ldef/bxp;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    .line 445
    iget-object p0, p0, Ldef/ccj;->dQE:Ldef/bxp;

    return-object p0
.end method

.method public static final synthetic b(Ldef/ccj;)Ldef/ccq;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    .line 445
    iget-object p0, p0, Ldef/ccj;->dQC:Ldef/ccq;

    return-object p0
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .line 450
    new-instance v0, Ldef/ccj$a;

    invoke-direct {v0, p0}, Ldef/ccj$a;-><init>(Ldef/ccj;)V

    check-cast v0, Ljava/util/Iterator;

    return-object v0
.end method
