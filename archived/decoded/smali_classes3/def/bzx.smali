.class public final Ldef/bzx;
.super Ldef/cai;
.source "PrimitiveSpreadBuilders.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/cai<",
        "[J>;"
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
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0016\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\r\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0002\u0010\u0005J\u000e\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nJ\u0006\u0010\u000b\u001a\u00020\u0002J\u000c\u0010\u000c\u001a\u00020\u0004*\u00020\u0002H\u0014R\u000e\u0010\u0006\u001a\u00020\u0002X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    aMD = {
        "Lkotlin/jvm/internal/LongSpreadBuilder;",
        "Lkotlin/jvm/internal/PrimitiveSpreadBuilder;",
        "",
        "size",
        "",
        "(I)V",
        "values",
        "add",
        "",
        "value",
        "",
        "toArray",
        "getSize",
        "kotlin-runtime"
    }
    k = 0x1
.end annotation


# instance fields
.field private final atl:[J


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 118
    invoke-direct {p0, p1}, Ldef/cai;-><init>(I)V

    .line 119
    new-array p1, p1, [J

    iput-object p1, p0, Ldef/bzx;->atl:[J

    return-void
.end method


# virtual methods
.method public synthetic L(Ljava/lang/Object;)I
    .locals 0

    .line 118
    check-cast p1, [J

    invoke-virtual {p0, p1}, Ldef/bzx;->ac([J)I

    move-result p1

    return p1
.end method

.method protected ac([J)I
    .locals 1
    .param p1    # [J
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "$receiver"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 120
    array-length p1, p1

    return p1
.end method

.method public final add(J)V
    .locals 3

    .line 123
    iget-object v0, p0, Ldef/bzx;->atl:[J

    invoke-virtual {p0}, Ldef/bzx;->getPosition()I

    move-result v1

    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p0, v2}, Ldef/bzx;->setPosition(I)V

    aput-wide p1, v0, v1

    return-void
.end method

.method public final toArray()[J
    .locals 2
    .annotation build Ldef/cka;
    .end annotation

    .line 126
    iget-object v0, p0, Ldef/bzx;->atl:[J

    invoke-virtual {p0}, Ldef/bzx;->size()I

    move-result v1

    new-array v1, v1, [J

    invoke-virtual {p0, v0, v1}, Ldef/bzx;->o(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    return-object v0
.end method
