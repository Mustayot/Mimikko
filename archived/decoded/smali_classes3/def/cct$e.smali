.class final Ldef/cct$e;
.super Ldef/bzt;
.source "_Sequences.kt"

# interfaces
.implements Ldef/bxp;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/cct;->a(Ldef/ccq;Ldef/bya;)Ldef/ccq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bzt;",
        "Ldef/bxp<",
        "Lkotlin/collections/ai<",
        "+TT;>;TT;>;"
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
        "\u0000\u000c\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u0002H\u0001\"\u0004\u0008\u0000\u0010\u00012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u0002H\u00010\u0003H\n\u00a2\u0006\u0004\u0008\u0004\u0010\u0005"
    }
    aMD = {
        "<anonymous>",
        "T",
        "it",
        "Lkotlin/collections/IndexedValue;",
        "invoke",
        "(Lkotlin/collections/IndexedValue;)Ljava/lang/Object;"
    }
    k = 0x3
.end annotation


# static fields
.field public static final INSTANCE:Ldef/cct$e;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ldef/cct$e;

    invoke-direct {v0}, Ldef/cct$e;-><init>()V

    sput-object v0, Ldef/cct$e;->INSTANCE:Ldef/cct$e;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ldef/bzt;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlin/collections/ai;

    invoke-virtual {p0, p1}, Ldef/cct$e;->invoke(Lkotlin/collections/ai;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlin/collections/ai;)Ljava/lang/Object;
    .locals 1
    .param p1    # Lkotlin/collections/ai;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/collections/ai<",
            "+TT;>;)TT;"
        }
    .end annotation

    const-string v0, "it"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 373
    invoke-virtual {p1}, Lkotlin/collections/ai;->getValue()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
