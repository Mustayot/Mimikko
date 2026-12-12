.class final Ldef/hn$24;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/ic;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/hn;->a(Ljava/lang/Object;Ldef/is;Ldef/ie;)Ldef/hm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ic<",
        "Ldef/hn$b<",
        "TR;>;TT;>;"
    }
.end annotation


# instance fields
.field final synthetic apG:Ldef/is;

.field final synthetic apL:Ldef/ie;


# direct methods
.method constructor <init>(Ldef/ie;Ldef/is;)V
    .locals 0

    .line 528
    iput-object p1, p0, Ldef/hn$24;->apL:Ldef/ie;

    iput-object p2, p0, Ldef/hn$24;->apG:Ldef/is;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/hn$b;Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/hn$b<",
            "TR;>;TT;)V"
        }
    .end annotation

    .line 531
    iget-object v0, p0, Ldef/hn$24;->apL:Ldef/ie;

    iget-object v1, p1, Ldef/hn$b;->a:Ljava/lang/Object;

    iget-object v2, p0, Ldef/hn$24;->apG:Ldef/is;

    invoke-interface {v2, p2}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {v0, v1, p2}, Ldef/ie;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    iput-object p2, p1, Ldef/hn$b;->a:Ljava/lang/Object;

    return-void
.end method

.method public synthetic accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 528
    check-cast p1, Ldef/hn$b;

    invoke-virtual {p0, p1, p2}, Ldef/hn$24;->a(Ldef/hn$b;Ljava/lang/Object;)V

    return-void
.end method
