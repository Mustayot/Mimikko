.class public final Lkotlin/text/k$b;
.super Ljava/lang/Object;
.source "MatchResult.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkotlin/text/k;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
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
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0002\u0008\n\n\u0002\u0010 \n\u0000\u0018\u00002\u00020\u0001B\u000f\u0008\u0000\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\t\u0010\u0007\u001a\u00020\u0008H\u0087\nJ\t\u0010\t\u001a\u00020\u0008H\u0087\nJ\t\u0010\n\u001a\u00020\u0008H\u0087\nJ\t\u0010\u000b\u001a\u00020\u0008H\u0087\nJ\t\u0010\u000c\u001a\u00020\u0008H\u0087\nJ\t\u0010\r\u001a\u00020\u0008H\u0087\nJ\t\u0010\u000e\u001a\u00020\u0008H\u0087\nJ\t\u0010\u000f\u001a\u00020\u0008H\u0087\nJ\t\u0010\u0010\u001a\u00020\u0008H\u0087\nJ\t\u0010\u0011\u001a\u00020\u0008H\u0087\nJ\u000c\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0013R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0014"
    }
    aMD = {
        "Lkotlin/text/MatchResult$Destructured;",
        "",
        "match",
        "Lkotlin/text/MatchResult;",
        "(Lkotlin/text/MatchResult;)V",
        "getMatch",
        "()Lkotlin/text/MatchResult;",
        "component1",
        "",
        "component10",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "toList",
        "",
        "kotlin-stdlib"
    }
    k = 0x1
.end annotation


# instance fields
.field private final dRE:Lkotlin/text/k;
    .annotation build Ldef/cka;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lkotlin/text/k;)V
    .locals 1
    .param p1    # Lkotlin/text/k;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "match"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkotlin/text/k$b;->dRE:Lkotlin/text/k;

    return-void
.end method

.method private final aQM()Ljava/lang/String;
    .locals 2
    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 107
    invoke-virtual {p0}, Lkotlin/text/k$b;->aRb()Lkotlin/text/k;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/text/k;->aQP()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private final aQS()Ljava/lang/String;
    .locals 2
    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 109
    invoke-virtual {p0}, Lkotlin/text/k$b;->aRb()Lkotlin/text/k;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/text/k;->aQP()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private final aQT()Ljava/lang/String;
    .locals 2
    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 111
    invoke-virtual {p0}, Lkotlin/text/k$b;->aRb()Lkotlin/text/k;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/text/k;->aQP()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x3

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private final aQU()Ljava/lang/String;
    .locals 2
    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 113
    invoke-virtual {p0}, Lkotlin/text/k$b;->aRb()Lkotlin/text/k;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/text/k;->aQP()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x4

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private final aQV()Ljava/lang/String;
    .locals 2
    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 115
    invoke-virtual {p0}, Lkotlin/text/k$b;->aRb()Lkotlin/text/k;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/text/k;->aQP()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x5

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private final aQW()Ljava/lang/String;
    .locals 2
    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 117
    invoke-virtual {p0}, Lkotlin/text/k$b;->aRb()Lkotlin/text/k;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/text/k;->aQP()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x6

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private final aQX()Ljava/lang/String;
    .locals 2
    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 119
    invoke-virtual {p0}, Lkotlin/text/k$b;->aRb()Lkotlin/text/k;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/text/k;->aQP()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x7

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private final aQY()Ljava/lang/String;
    .locals 2
    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 121
    invoke-virtual {p0}, Lkotlin/text/k$b;->aRb()Lkotlin/text/k;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/text/k;->aQP()Ljava/util/List;

    move-result-object v0

    const/16 v1, 0x8

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private final aQZ()Ljava/lang/String;
    .locals 2
    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 123
    invoke-virtual {p0}, Lkotlin/text/k$b;->aRb()Lkotlin/text/k;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/text/k;->aQP()Ljava/util/List;

    move-result-object v0

    const/16 v1, 0x9

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private final aRa()Ljava/lang/String;
    .locals 2
    .annotation build Lkotlin/internal/f;
    .end annotation

    .line 125
    invoke-virtual {p0}, Lkotlin/text/k$b;->aRb()Lkotlin/text/k;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/text/k;->aQP()Ljava/util/List;

    move-result-object v0

    const/16 v1, 0xa

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public final aRb()Lkotlin/text/k;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 105
    iget-object v0, p0, Lkotlin/text/k$b;->dRE:Lkotlin/text/k;

    return-object v0
.end method

.method public final ve()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation build Ldef/cka;
    .end annotation

    .line 132
    iget-object v0, p0, Lkotlin/text/k$b;->dRE:Lkotlin/text/k;

    invoke-interface {v0}, Lkotlin/text/k;->aQP()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lkotlin/text/k$b;->dRE:Lkotlin/text/k;

    invoke-interface {v1}, Lkotlin/text/k;->aQP()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    invoke-interface {v0, v2, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
