.class public final Ldef/ccy;
.super Ljava/lang/Object;
.source "Sequences.kt"

# interfaces
.implements Ldef/ccq;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/ccq<",
        "TR;>;"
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
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010(\n\u0002\u0008\u0002\u0008\u0000\u0018\u0000*\u0004\u0008\u0000\u0010\u0001*\u0004\u0008\u0001\u0010\u00022\u0008\u0012\u0004\u0012\u0002H\u00020\u0003B\'\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0003\u0012\u0012\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010\u0006\u00a2\u0006\u0002\u0010\u0007J3\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u0002H\t0\u0003\"\u0004\u0008\u0002\u0010\t2\u0018\u0010\n\u001a\u0014\u0012\u0004\u0012\u00028\u0001\u0012\n\u0012\u0008\u0012\u0004\u0012\u0002H\t0\u000b0\u0006H\u0000\u00a2\u0006\u0002\u0008\u000cJ\u000f\u0010\n\u001a\u0008\u0012\u0004\u0012\u00028\u00010\u000bH\u0096\u0002R\u0014\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    aMD = {
        "Lkotlin/sequences/TransformingSequence;",
        "T",
        "R",
        "Lkotlin/sequences/Sequence;",
        "sequence",
        "transformer",
        "Lkotlin/Function1;",
        "(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)V",
        "flatten",
        "E",
        "iterator",
        "",
        "flatten$kotlin_stdlib",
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

.field private final dQM:Ldef/bxp;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bxp<",
            "TT;TR;>;"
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
            "-TT;+TR;>;)V"
        }
    .end annotation

    const-string v0, "sequence"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transformer"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 145
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/ccy;->dQC:Ldef/ccq;

    iput-object p2, p0, Ldef/ccy;->dQM:Ldef/bxp;

    return-void
.end method

.method public static final synthetic a(Ldef/ccy;)Ldef/bxp;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    .line 144
    iget-object p0, p0, Ldef/ccy;->dQM:Ldef/bxp;

    return-object p0
.end method

.method public static final synthetic b(Ldef/ccy;)Ldef/ccq;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    .line 144
    iget-object p0, p0, Ldef/ccy;->dQC:Ldef/ccq;

    return-object p0
.end method


# virtual methods
.method public final h(Ldef/bxp;)Ldef/ccq;
    .locals 3
    .param p1    # Ldef/bxp;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/bxp<",
            "-TR;+",
            "Ljava/util/Iterator<",
            "+TE;>;>;)",
            "Ldef/ccq<",
            "TE;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "iterator"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 158
    new-instance v0, Ldef/ccm;

    iget-object v1, p0, Ldef/ccy;->dQC:Ldef/ccq;

    iget-object v2, p0, Ldef/ccy;->dQM:Ldef/bxp;

    invoke-direct {v0, v1, v2, p1}, Ldef/ccm;-><init>(Ldef/ccq;Ldef/bxp;Ldef/bxp;)V

    check-cast v0, Ldef/ccq;

    return-object v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TR;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .line 146
    new-instance v0, Ldef/ccy$a;

    invoke-direct {v0, p0}, Ldef/ccy$a;-><init>(Ldef/ccy;)V

    check-cast v0, Ljava/util/Iterator;

    return-object v0
.end method
