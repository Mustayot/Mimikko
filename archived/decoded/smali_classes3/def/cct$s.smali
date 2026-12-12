.class final Ldef/cct$s;
.super Ldef/bzt;
.source "_Sequences.kt"

# interfaces
.implements Ldef/bya;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/cct;->c(Ldef/ccq;Ldef/ccq;)Ldef/ccq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bzt;",
        "Ldef/bya<",
        "TT;TR;",
        "Lkotlin/v<",
        "+TT;+TR;>;>;"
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
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0010\u0000\u001a\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\u00030\u0001\"\u0004\u0008\u0000\u0010\u0002\"\u0004\u0008\u0001\u0010\u00032\u0006\u0010\u0004\u001a\u0002H\u00022\u0006\u0010\u0005\u001a\u0002H\u0003H\n\u00a2\u0006\u0004\u0008\u0006\u0010\u0007"
    }
    aMD = {
        "<anonymous>",
        "Lkotlin/Pair;",
        "T",
        "R",
        "t1",
        "t2",
        "invoke",
        "(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;"
    }
    k = 0x3
.end annotation


# static fields
.field public static final INSTANCE:Ldef/cct$s;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ldef/cct$s;

    invoke-direct {v0}, Ldef/cct$s;-><init>()V

    sput-object v0, Ldef/cct$s;->INSTANCE:Ldef/cct$s;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Ldef/bzt;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0, p1, p2}, Ldef/cct$s;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/v;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/v;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TR;)",
            "Lkotlin/v<",
            "TT;TR;>;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .line 1606
    invoke-static {p1, p2}, Lkotlin/al;->m(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/v;

    move-result-object p1

    return-object p1
.end method
