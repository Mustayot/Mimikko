.class final Ldef/hn$11;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/ic;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/hn;->b(Ldef/kk;)Ldef/hm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ic<",
        "[ITT;>;"
    }
.end annotation


# instance fields
.field final synthetic apH:Ldef/kk;


# direct methods
.method constructor <init>(Ldef/kk;)V
    .locals 0

    .line 379
    iput-object p1, p0, Ldef/hn$11;->apH:Ldef/kk;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a([ILjava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([ITT;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 382
    aget v1, p1, v0

    iget-object v2, p0, Ldef/hn$11;->apH:Ldef/kk;

    invoke-interface {v2, p2}, Ldef/kk;->applyAsInt(Ljava/lang/Object;)I

    move-result p2

    add-int/2addr v1, p2

    aput v1, p1, v0

    return-void
.end method

.method public synthetic accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 379
    check-cast p1, [I

    invoke-virtual {p0, p1, p2}, Ldef/hn$11;->a([ILjava/lang/Object;)V

    return-void
.end method
