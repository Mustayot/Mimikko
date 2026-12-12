.class final Ldef/hn$5;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/ic;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/hn;->a(Ldef/kk;)Ldef/hm;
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
.field final synthetic apH:Ldef/kk;


# direct methods
.method constructor <init>(Ldef/kk;)V
    .locals 0

    .line 286
    iput-object p1, p0, Ldef/hn$5;->apH:Ldef/kk;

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

    .line 289
    aget-wide v1, p1, v0

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    aput-wide v1, p1, v0

    const/4 v0, 0x1

    .line 290
    aget-wide v1, p1, v0

    iget-object v3, p0, Ldef/hn$5;->apH:Ldef/kk;

    invoke-interface {v3, p2}, Ldef/kk;->applyAsInt(Ljava/lang/Object;)I

    move-result p2

    int-to-long v3, p2

    add-long/2addr v1, v3

    aput-wide v1, p1, v0

    return-void
.end method

.method public synthetic accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 286
    check-cast p1, [J

    invoke-virtual {p0, p1, p2}, Ldef/hn$5;->a([JLjava/lang/Object;)V

    return-void
.end method
