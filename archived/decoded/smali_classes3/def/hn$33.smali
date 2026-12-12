.class final Ldef/hn$33;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/is;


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
        "Ldef/is<",
        "Ldef/hn$c<",
        "TA;>;",
        "Ljava/util/Map<",
        "Ljava/lang/Boolean;",
        "TD;>;>;"
    }
.end annotation


# instance fields
.field final synthetic apS:Ldef/hm;


# direct methods
.method constructor <init>(Ldef/hm;)V
    .locals 0

    .line 813
    iput-object p1, p0, Ldef/hn$33;->apS:Ldef/hm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/hn$c;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/hn$c<",
            "TA;>;)",
            "Ljava/util/Map<",
            "Ljava/lang/Boolean;",
            "TD;>;"
        }
    .end annotation

    .line 816
    iget-object v0, p0, Ldef/hn$33;->apS:Ldef/hm;

    invoke-interface {v0}, Ldef/hm;->tG()Ldef/is;

    move-result-object v0

    if-nez v0, :cond_0

    .line 818
    invoke-static {}, Ldef/hn;->tM()Ldef/is;

    move-result-object v0

    .line 820
    :cond_0
    new-instance v1, Ljava/util/HashMap;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    .line 821
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v3, p1, Ldef/hn$c;->a:Ljava/lang/Object;

    invoke-interface {v0, v3}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 822
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object p1, p1, Ldef/hn$c;->b:Ljava/lang/Object;

    invoke-interface {v0, p1}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method

.method public synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 813
    check-cast p1, Ldef/hn$c;

    invoke-virtual {p0, p1}, Ldef/hn$33;->a(Ldef/hn$c;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method
