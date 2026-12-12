.class final Ldef/hn$30;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/ic;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/hn;->a(Ldef/is;Ldef/js;Ldef/hm;)Ldef/hm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ic<",
        "Ljava/util/Map<",
        "TK;TA;>;TT;>;"
    }
.end annotation


# instance fields
.field final synthetic apR:Ldef/is;

.field final synthetic apS:Ldef/hm;


# direct methods
.method constructor <init>(Ldef/is;Ldef/hm;)V
    .locals 0

    .line 746
    iput-object p1, p0, Ldef/hn$30;->apR:Ldef/is;

    iput-object p2, p0, Ldef/hn$30;->apS:Ldef/hm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 746
    check-cast p1, Ljava/util/Map;

    invoke-virtual {p0, p1, p2}, Ldef/hn$30;->accept(Ljava/util/Map;Ljava/lang/Object;)V

    return-void
.end method

.method public accept(Ljava/util/Map;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "TK;TA;>;TT;)V"
        }
    .end annotation

    .line 749
    iget-object v0, p0, Ldef/hn$30;->apR:Ldef/is;

    invoke-interface {v0, p2}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "element cannot be mapped to a null key"

    invoke-static {v0, v1}, Ldef/hu;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 751
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    .line 754
    iget-object v1, p0, Ldef/hn$30;->apS:Ldef/hm;

    invoke-interface {v1}, Ldef/hm;->tE()Ldef/js;

    move-result-object v1

    invoke-interface {v1}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object v1

    .line 755
    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 758
    :cond_0
    iget-object p1, p0, Ldef/hn$30;->apS:Ldef/hm;

    invoke-interface {p1}, Ldef/hm;->tF()Ldef/ic;

    move-result-object p1

    invoke-interface {p1, v1, p2}, Ldef/ic;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method
