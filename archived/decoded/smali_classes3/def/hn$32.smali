.class final Ldef/hn$32;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/ic;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/hn;->b(Ldef/jr;Ldef/hm;)Ldef/hm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ic<",
        "Ldef/hn$c<",
        "TA;>;TT;>;"
    }
.end annotation


# instance fields
.field final synthetic apM:Ldef/jr;

.field final synthetic apT:Ldef/ic;


# direct methods
.method constructor <init>(Ldef/ic;Ldef/jr;)V
    .locals 0

    .line 806
    iput-object p1, p0, Ldef/hn$32;->apT:Ldef/ic;

    iput-object p2, p0, Ldef/hn$32;->apM:Ldef/jr;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/hn$c;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/hn$c<",
            "TA;>;TT;)V"
        }
    .end annotation

    .line 809
    iget-object v0, p0, Ldef/hn$32;->apT:Ldef/ic;

    iget-object v1, p0, Ldef/hn$32;->apM:Ldef/jr;

    .line 810
    invoke-interface {v1, p2}, Ldef/jr;->test(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object p1, p1, Ldef/hn$c;->a:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object p1, p1, Ldef/hn$c;->b:Ljava/lang/Object;

    .line 809
    :goto_0
    invoke-interface {v0, p1, p2}, Ldef/ic;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public synthetic accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 806
    check-cast p1, Ldef/hn$c;

    invoke-virtual {p0, p1, p2}, Ldef/hn$32;->a(Ldef/hn$c;Ljava/lang/Object;)V

    return-void
.end method
