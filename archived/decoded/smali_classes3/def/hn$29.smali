.class final Ldef/hn$29;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/is;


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
        "Ldef/is<",
        "Ljava/util/Map<",
        "TK;TA;>;TM;>;"
    }
.end annotation


# instance fields
.field final synthetic apQ:Ldef/is;


# direct methods
.method constructor <init>(Ldef/is;)V
    .locals 0

    .line 725
    iput-object p1, p0, Ldef/hn$29;->apQ:Ldef/is;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 725
    check-cast p1, Ljava/util/Map;

    invoke-virtual {p0, p1}, Ldef/hn$29;->h(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method public h(Ljava/util/Map;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "TK;TA;>;)TM;"
        }
    .end annotation

    .line 729
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 730
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    .line 731
    iget-object v3, p0, Ldef/hn$29;->apQ:Ldef/is;

    invoke-interface {v3, v2}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 732
    invoke-interface {v1, v2}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object p1
.end method
