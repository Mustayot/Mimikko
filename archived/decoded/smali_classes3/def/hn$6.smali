.class final Ldef/hn$6;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/ic;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/hn;->a(Ldef/kl;)Ldef/hm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ic<",
        "[JTT;>;"
    }
.end annotation


# instance fields
.field final synthetic apI:Ldef/kl;


# direct methods
.method constructor <init>(Ldef/kl;)V
    .locals 0

    .line 304
    iput-object p1, p0, Ldef/hn$6;->apI:Ldef/kl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a([JLjava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([JTT;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 307
    aget-wide v1, p1, v0

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    aput-wide v1, p1, v0

    const/4 v0, 0x1

    .line 308
    aget-wide v1, p1, v0

    iget-object v3, p0, Ldef/hn$6;->apI:Ldef/kl;

    invoke-interface {v3, p2}, Ldef/kl;->applyAsLong(Ljava/lang/Object;)J

    move-result-wide v3

    add-long/2addr v1, v3

    aput-wide v1, p1, v0

    return-void
.end method

.method public synthetic accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 304
    check-cast p1, [J

    invoke-virtual {p0, p1, p2}, Ldef/hn$6;->a([JLjava/lang/Object;)V

    return-void
.end method
