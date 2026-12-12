.class final Ldef/hn$8;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/ic;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/hn;->a(Ldef/kj;)Ldef/hm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ic<",
        "[DTT;>;"
    }
.end annotation


# instance fields
.field final synthetic apJ:Ldef/kj;


# direct methods
.method constructor <init>(Ldef/kj;)V
    .locals 0

    .line 343
    iput-object p1, p0, Ldef/hn$8;->apJ:Ldef/kj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a([DLjava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([DTT;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 346
    aget-wide v1, p1, v0

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    add-double/2addr v1, v3

    aput-wide v1, p1, v0

    const/4 v0, 0x1

    .line 347
    aget-wide v1, p1, v0

    iget-object v3, p0, Ldef/hn$8;->apJ:Ldef/kj;

    invoke-interface {v3, p2}, Ldef/kj;->applyAsDouble(Ljava/lang/Object;)D

    move-result-wide v3

    add-double/2addr v1, v3

    aput-wide v1, p1, v0

    return-void
.end method

.method public synthetic accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 343
    check-cast p1, [D

    invoke-virtual {p0, p1, p2}, Ldef/hn$8;->a([DLjava/lang/Object;)V

    return-void
.end method
