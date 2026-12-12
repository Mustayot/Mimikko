.class final Ldef/ciu$a;
.super Ldef/ciq;
.source "CursorQuery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ciu;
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
        "Ldef/ciu<",
        "TT2;>;>;"
    }
.end annotation


# instance fields
.field private final edJ:I

.field private final edK:I


# direct methods
.method constructor <init>(Ldef/chq;Ljava/lang/String;[Ljava/lang/String;II)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2, p3}, Ldef/ciq;-><init>(Ldef/chq;Ljava/lang/String;[Ljava/lang/String;)V

    .line 38
    iput p4, p0, Ldef/ciu$a;->edJ:I

    .line 39
    iput p5, p0, Ldef/ciu$a;->edK:I

    return-void
.end method


# virtual methods
.method protected synthetic aYE()Ldef/cip;
    .locals 1

    .line 32
    invoke-virtual {p0}, Ldef/ciu$a;->aYJ()Ldef/ciu;

    move-result-object v0

    return-object v0
.end method

.method protected aYJ()Ldef/ciu;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/ciu<",
            "TT2;>;"
        }
    .end annotation

    .line 44
    new-instance v8, Ldef/ciu;

    iget-object v2, p0, Ldef/ciu$a;->ecv:Ldef/chq;

    iget-object v3, p0, Ldef/ciu$a;->sql:Ljava/lang/String;

    iget-object v0, p0, Ldef/ciu$a;->edH:[Ljava/lang/String;

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, [Ljava/lang/String;

    iget v5, p0, Ldef/ciu$a;->edJ:I

    iget v6, p0, Ldef/ciu$a;->edK:I

    const/4 v7, 0x0

    move-object v0, v8

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, Ldef/ciu;-><init>(Ldef/ciu$a;Ldef/chq;Ljava/lang/String;[Ljava/lang/String;IILdef/ciu$1;)V

    return-object v8
.end method
