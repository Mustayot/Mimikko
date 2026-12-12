.class public final Lkotlin/text/f$a;
.super Ljava/lang/Object;
.source "Strings.kt"

# interfaces
.implements Ldef/cay;
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkotlin/text/f;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/cay;",
        "Ljava/util/Iterator<",
        "Ldef/cbx;",
        ">;"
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
        "\u0000\'\n\u0000\n\u0002\u0010(\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0013\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0003J\u0008\u0010\u0018\u001a\u00020\u0019H\u0002J\t\u0010\u001a\u001a\u00020\u001bH\u0096\u0002J\t\u0010\u001c\u001a\u00020\u0002H\u0096\u0002R\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u001a\u0010\n\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u0007\"\u0004\u0008\u000c\u0010\tR\u001c\u0010\r\u001a\u0004\u0018\u00010\u0002X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011R\u001a\u0010\u0012\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u0007\"\u0004\u0008\u0014\u0010\tR\u001a\u0010\u0015\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\u0007\"\u0004\u0008\u0017\u0010\t\u00a8\u0006\u001d"
    }
    aMD = {
        "kotlin/text/DelimitedRangesSequence$iterator$1",
        "",
        "Lkotlin/ranges/IntRange;",
        "(Lkotlin/text/DelimitedRangesSequence;)V",
        "counter",
        "",
        "getCounter",
        "()I",
        "setCounter",
        "(I)V",
        "currentStartIndex",
        "getCurrentStartIndex",
        "setCurrentStartIndex",
        "nextItem",
        "getNextItem",
        "()Lkotlin/ranges/IntRange;",
        "setNextItem",
        "(Lkotlin/ranges/IntRange;)V",
        "nextSearchIndex",
        "getNextSearchIndex",
        "setNextSearchIndex",
        "nextState",
        "getNextState",
        "setNextState",
        "calcNext",
        "",
        "hasNext",
        "",
        "next",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field private dQK:I

.field private dRA:Ldef/cbx;
    .annotation build Ldef/ckb;
    .end annotation
.end field

.field private dRB:I

.field final synthetic dRC:Lkotlin/text/f;

.field private dRy:I

.field private dRz:I


# direct methods
.method constructor <init>(Lkotlin/text/f;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1051
    iput-object p1, p0, Lkotlin/text/f$a;->dRC:Lkotlin/text/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 1052
    iput v0, p0, Lkotlin/text/f$a;->dQK:I

    .line 1053
    invoke-static {p1}, Lkotlin/text/f;->d(Lkotlin/text/f;)I

    move-result v0

    invoke-static {p1}, Lkotlin/text/f;->b(Lkotlin/text/f;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Ldef/ccb;->H(III)I

    move-result p1

    iput p1, p0, Lkotlin/text/f$a;->dRy:I

    .line 1054
    iget p1, p0, Lkotlin/text/f$a;->dRy:I

    iput p1, p0, Lkotlin/text/f$a;->dRz:I

    return-void
.end method

.method private final aQu()V
    .locals 6

    .line 1059
    iget v0, p0, Lkotlin/text/f$a;->dRz:I

    const/4 v1, 0x0

    if-gez v0, :cond_0

    .line 1060
    iput v1, p0, Lkotlin/text/f$a;->dQK:I

    const/4 v0, 0x0

    .line 1061
    check-cast v0, Ldef/cbx;

    iput-object v0, p0, Lkotlin/text/f$a;->dRA:Ldef/cbx;

    goto/16 :goto_1

    .line 1064
    :cond_0
    iget-object v0, p0, Lkotlin/text/f$a;->dRC:Lkotlin/text/f;

    invoke-static {v0}, Lkotlin/text/f;->a(Lkotlin/text/f;)I

    move-result v0

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-lez v0, :cond_1

    iget v0, p0, Lkotlin/text/f$a;->dRB:I

    add-int/2addr v0, v3

    iput v0, p0, Lkotlin/text/f$a;->dRB:I

    iget v0, p0, Lkotlin/text/f$a;->dRB:I

    iget-object v4, p0, Lkotlin/text/f$a;->dRC:Lkotlin/text/f;

    invoke-static {v4}, Lkotlin/text/f;->a(Lkotlin/text/f;)I

    move-result v4

    if-ge v0, v4, :cond_2

    :cond_1
    iget v0, p0, Lkotlin/text/f$a;->dRz:I

    iget-object v4, p0, Lkotlin/text/f$a;->dRC:Lkotlin/text/f;

    invoke-static {v4}, Lkotlin/text/f;->b(Lkotlin/text/f;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-le v0, v4, :cond_3

    .line 1065
    :cond_2
    iget v0, p0, Lkotlin/text/f$a;->dRy:I

    new-instance v1, Ldef/cbx;

    iget-object v4, p0, Lkotlin/text/f$a;->dRC:Lkotlin/text/f;

    invoke-static {v4}, Lkotlin/text/f;->b(Lkotlin/text/f;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Lkotlin/text/p;->E(Ljava/lang/CharSequence;)I

    move-result v4

    invoke-direct {v1, v0, v4}, Ldef/cbx;-><init>(II)V

    iput-object v1, p0, Lkotlin/text/f$a;->dRA:Ldef/cbx;

    .line 1066
    iput v2, p0, Lkotlin/text/f$a;->dRz:I

    goto :goto_0

    .line 1069
    :cond_3
    iget-object v0, p0, Lkotlin/text/f$a;->dRC:Lkotlin/text/f;

    invoke-static {v0}, Lkotlin/text/f;->c(Lkotlin/text/f;)Ldef/bya;

    move-result-object v0

    iget-object v4, p0, Lkotlin/text/f$a;->dRC:Lkotlin/text/f;

    invoke-static {v4}, Lkotlin/text/f;->b(Lkotlin/text/f;)Ljava/lang/CharSequence;

    move-result-object v4

    iget v5, p0, Lkotlin/text/f$a;->dRz:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Ldef/bya;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/v;

    if-nez v0, :cond_4

    .line 1071
    iget v0, p0, Lkotlin/text/f$a;->dRy:I

    new-instance v1, Ldef/cbx;

    iget-object v4, p0, Lkotlin/text/f$a;->dRC:Lkotlin/text/f;

    invoke-static {v4}, Lkotlin/text/f;->b(Lkotlin/text/f;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Lkotlin/text/p;->E(Ljava/lang/CharSequence;)I

    move-result v4

    invoke-direct {v1, v0, v4}, Ldef/cbx;-><init>(II)V

    iput-object v1, p0, Lkotlin/text/f$a;->dRA:Ldef/cbx;

    .line 1072
    iput v2, p0, Lkotlin/text/f$a;->dRz:I

    goto :goto_0

    .line 1075
    :cond_4
    invoke-virtual {v0}, Lkotlin/v;->component1()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v0}, Lkotlin/v;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 1076
    iget v4, p0, Lkotlin/text/f$a;->dRy:I

    invoke-static {v4, v2}, Ldef/ccb;->cA(II)Ldef/cbx;

    move-result-object v4

    iput-object v4, p0, Lkotlin/text/f$a;->dRA:Ldef/cbx;

    add-int/2addr v2, v0

    .line 1077
    iput v2, p0, Lkotlin/text/f$a;->dRy:I

    .line 1078
    iget v2, p0, Lkotlin/text/f$a;->dRy:I

    if-nez v0, :cond_5

    const/4 v1, 0x1

    :cond_5
    add-int/2addr v2, v1

    iput v2, p0, Lkotlin/text/f$a;->dRz:I

    .line 1081
    :goto_0
    iput v3, p0, Lkotlin/text/f$a;->dQK:I

    :goto_1
    return-void
.end method


# virtual methods
.method public final a(Ldef/cbx;)V
    .locals 0
    .param p1    # Ldef/cbx;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 1055
    iput-object p1, p0, Lkotlin/text/f$a;->dRA:Ldef/cbx;

    return-void
.end method

.method public final aQG()I
    .locals 1

    .line 1053
    iget v0, p0, Lkotlin/text/f$a;->dRy:I

    return v0
.end method

.method public final aQH()I
    .locals 1

    .line 1054
    iget v0, p0, Lkotlin/text/f$a;->dRz:I

    return v0
.end method

.method public final aQI()Ldef/cbx;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 1055
    iget-object v0, p0, Lkotlin/text/f$a;->dRA:Ldef/cbx;

    return-object v0
.end method

.method public final aQJ()I
    .locals 1

    .line 1056
    iget v0, p0, Lkotlin/text/f$a;->dRB:I

    return v0
.end method

.method public aQK()Ldef/cbx;
    .locals 3
    .annotation build Ldef/cka;
    .end annotation

    .line 1086
    iget v0, p0, Lkotlin/text/f$a;->dQK:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 1087
    invoke-direct {p0}, Lkotlin/text/f$a;->aQu()V

    .line 1088
    :cond_0
    iget v0, p0, Lkotlin/text/f$a;->dQK:I

    if-eqz v0, :cond_2

    .line 1090
    iget-object v0, p0, Lkotlin/text/f$a;->dRA:Ldef/cbx;

    if-eqz v0, :cond_1

    const/4 v2, 0x0

    .line 1092
    check-cast v2, Ldef/cbx;

    iput-object v2, p0, Lkotlin/text/f$a;->dRA:Ldef/cbx;

    .line 1093
    iput v1, p0, Lkotlin/text/f$a;->dQK:I

    return-object v0

    .line 1090
    :cond_1
    new-instance v0, Lkotlin/an;

    const-string v1, "null cannot be cast to non-null type kotlin.ranges.IntRange"

    invoke-direct {v0, v1}, Lkotlin/an;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1089
    :cond_2
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    check-cast v0, Ljava/lang/Throwable;

    throw v0
.end method

.method public final aQt()I
    .locals 1

    .line 1052
    iget v0, p0, Lkotlin/text/f$a;->dQK:I

    return v0
.end method

.method public hasNext()Z
    .locals 2

    .line 1098
    iget v0, p0, Lkotlin/text/f$a;->dQK:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 1099
    invoke-direct {p0}, Lkotlin/text/f$a;->aQu()V

    .line 1100
    :cond_0
    iget v0, p0, Lkotlin/text/f$a;->dQK:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public synthetic next()Ljava/lang/Object;
    .locals 1

    .line 1051
    invoke-virtual {p0}, Lkotlin/text/f$a;->aQK()Ldef/cbx;

    move-result-object v0

    return-object v0
.end method

.method public final rT(I)V
    .locals 0

    .line 1052
    iput p1, p0, Lkotlin/text/f$a;->dQK:I

    return-void
.end method

.method public final rY(I)V
    .locals 0

    .line 1053
    iput p1, p0, Lkotlin/text/f$a;->dRy:I

    return-void
.end method

.method public final rZ(I)V
    .locals 0

    .line 1054
    iput p1, p0, Lkotlin/text/f$a;->dRz:I

    return-void
.end method

.method public remove()V
    .locals 2

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Operation is not supported for read-only collection"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final sa(I)V
    .locals 0

    .line 1056
    iput p1, p0, Lkotlin/text/f$a;->dRB:I

    return-void
.end method
