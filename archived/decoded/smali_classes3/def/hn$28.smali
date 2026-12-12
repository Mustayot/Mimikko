.class final Ldef/hn$28;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/ic;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/hn;->b(Ldef/is;Ldef/hm;)Ldef/hm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ic<",
        "TA;TT;>;"
    }
.end annotation


# instance fields
.field final synthetic apG:Ldef/is;

.field final synthetic apN:Ldef/ic;


# direct methods
.method constructor <init>(Ldef/is;Ldef/ic;)V
    .locals 0

    .line 627
    iput-object p1, p0, Ldef/hn$28;->apG:Ldef/is;

    iput-object p2, p0, Ldef/hn$28;->apN:Ldef/ic;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TA;TT;)V"
        }
    .end annotation

    .line 630
    iget-object v0, p0, Ldef/hn$28;->apG:Ldef/is;

    invoke-interface {v0, p2}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldef/ib;

    if-nez p2, :cond_0

    return-void

    .line 632
    :cond_0
    new-instance v0, Ldef/hn$28$1;

    invoke-direct {v0, p0, p1}, Ldef/hn$28$1;-><init>(Ldef/hn$28;Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Ldef/ib;->f(Ldef/ij;)V

    return-void
.end method
