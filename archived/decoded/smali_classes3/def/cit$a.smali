.class final Ldef/cit$a;
.super Ldef/ciq;
.source "CountQuery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/cit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T2:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/ciq<",
        "TT2;",
        "Ldef/cit<",
        "TT2;>;>;"
    }
.end annotation


# direct methods
.method private constructor <init>(Ldef/chq;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/chq<",
            "TT2;*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 30
    invoke-direct {p0, p1, p2, p3}, Ldef/ciq;-><init>(Ldef/chq;Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method synthetic constructor <init>(Ldef/chq;Ljava/lang/String;[Ljava/lang/String;Ldef/cit$1;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2, p3}, Ldef/cit$a;-><init>(Ldef/chq;Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected synthetic aYE()Ldef/cip;
    .locals 1

    .line 27
    invoke-virtual {p0}, Ldef/cit$a;->aYG()Ldef/cit;

    move-result-object v0

    return-object v0
.end method

.method protected aYG()Ldef/cit;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/cit<",
            "TT2;>;"
        }
    .end annotation

    .line 35
    new-instance v6, Ldef/cit;

    iget-object v2, p0, Ldef/cit$a;->ecv:Ldef/chq;

    iget-object v3, p0, Ldef/cit$a;->sql:Ljava/lang/String;

    iget-object v0, p0, Ldef/cit$a;->edH:[Ljava/lang/String;

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, [Ljava/lang/String;

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Ldef/cit;-><init>(Ldef/cit$a;Ldef/chq;Ljava/lang/String;[Ljava/lang/String;Ldef/cit$1;)V

    return-object v6
.end method
