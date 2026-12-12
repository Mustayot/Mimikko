.class final Ldef/ciy$a;
.super Ldef/ciq;
.source "Query.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ciy;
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
        "Ldef/ciy<",
        "TT2;>;>;"
    }
.end annotation


# instance fields
.field private final edJ:I

.field private final edK:I


# direct methods
.method constructor <init>(Ldef/chq;Ljava/lang/String;[Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/chq<",
            "TT2;*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "II)V"
        }
    .end annotation

    .line 43
    invoke-direct {p0, p1, p2, p3}, Ldef/ciq;-><init>(Ldef/chq;Ljava/lang/String;[Ljava/lang/String;)V

    .line 44
    iput p4, p0, Ldef/ciy$a;->edJ:I

    .line 45
    iput p5, p0, Ldef/ciy$a;->edK:I

    return-void
.end method


# virtual methods
.method protected synthetic aYE()Ldef/cip;
    .locals 1

    .line 38
    invoke-virtual {p0}, Ldef/ciy$a;->aZb()Ldef/ciy;

    move-result-object v0

    return-object v0
.end method

.method protected aZb()Ldef/ciy;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/ciy<",
            "TT2;>;"
        }
    .end annotation

    .line 50
    new-instance v8, Ldef/ciy;

    iget-object v2, p0, Ldef/ciy$a;->ecv:Ldef/chq;

    iget-object v3, p0, Ldef/ciy$a;->sql:Ljava/lang/String;

    iget-object v0, p0, Ldef/ciy$a;->edH:[Ljava/lang/String;

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, [Ljava/lang/String;

    iget v5, p0, Ldef/ciy$a;->edJ:I

    iget v6, p0, Ldef/ciy$a;->edK:I

    const/4 v7, 0x0

    move-object v0, v8

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, Ldef/ciy;-><init>(Ldef/ciy$a;Ldef/chq;Ljava/lang/String;[Ljava/lang/String;IILdef/ciy$1;)V

    return-object v8
.end method
