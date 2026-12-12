.class public final Ldef/ccp;
.super Ljava/lang/Object;
.source "Sequences.kt"

# interfaces
.implements Ldef/ccq;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T1:",
        "Ljava/lang/Object;",
        "T2:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/ccq<",
        "TV;>;"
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
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010(\n\u0000\u0008\u0000\u0018\u0000*\u0004\u0008\u0000\u0010\u0001*\u0004\u0008\u0001\u0010\u0002*\u0004\u0008\u0002\u0010\u00032\u0008\u0012\u0004\u0012\u0002H\u00030\u0004B;\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0004\u0012\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00028\u00010\u0004\u0012\u0018\u0010\u0007\u001a\u0014\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u0001\u0012\u0004\u0012\u00028\u00020\u0008\u00a2\u0006\u0002\u0010\tJ\u000f\u0010\n\u001a\u0008\u0012\u0004\u0012\u00028\u00020\u000bH\u0096\u0002R\u0014\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00028\u00010\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\u0007\u001a\u0014\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u0001\u0012\u0004\u0012\u00028\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000c"
    }
    aMD = {
        "Lkotlin/sequences/MergingSequence;",
        "T1",
        "T2",
        "V",
        "Lkotlin/sequences/Sequence;",
        "sequence1",
        "sequence2",
        "transform",
        "Lkotlin/Function2;",
        "(Lkotlin/sequences/Sequence;Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function2;)V",
        "iterator",
        "",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field private final dQU:Ldef/ccq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ccq<",
            "TT1;>;"
        }
    .end annotation
.end field

.field private final dQV:Ldef/ccq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ccq<",
            "TT2;>;"
        }
    .end annotation
.end field

.field private final dQW:Ldef/bya;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bya<",
            "TT1;TT2;TV;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/ccq;Ldef/ccq;Ldef/bya;)V
    .locals 1
    .param p1    # Ldef/ccq;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Ldef/ccq;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p3    # Ldef/bya;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ccq<",
            "+TT1;>;",
            "Ldef/ccq<",
            "+TT2;>;",
            "Ldef/bya<",
            "-TT1;-TT2;+TV;>;)V"
        }
    .end annotation

    const-string v0, "sequence1"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sequence2"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transform"

    invoke-static {p3, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 207
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/ccp;->dQU:Ldef/ccq;

    iput-object p2, p0, Ldef/ccp;->dQV:Ldef/ccq;

    iput-object p3, p0, Ldef/ccp;->dQW:Ldef/bya;

    return-void
.end method

.method public static final synthetic a(Ldef/ccp;)Ldef/bya;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    .line 206
    iget-object p0, p0, Ldef/ccp;->dQW:Ldef/bya;

    return-object p0
.end method

.method public static final synthetic b(Ldef/ccp;)Ldef/ccq;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    .line 206
    iget-object p0, p0, Ldef/ccp;->dQU:Ldef/ccq;

    return-object p0
.end method

.method public static final synthetic c(Ldef/ccp;)Ldef/ccq;
    .locals 0
    .annotation build Ldef/cka;
    .end annotation

    .line 206
    iget-object p0, p0, Ldef/ccp;->dQV:Ldef/ccq;

    return-object p0
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TV;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .line 211
    new-instance v0, Ldef/ccp$a;

    invoke-direct {v0, p0}, Ldef/ccp$a;-><init>(Ldef/ccp;)V

    check-cast v0, Ljava/util/Iterator;

    return-object v0
.end method
