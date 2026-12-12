.class public final Lcom/google/gson/n;
.super Lcom/google/gson/k;
.source "JsonObject.java"


# instance fields
.field private final aUX:Lcom/google/gson/internal/g;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/gson/internal/g<",
            "Ljava/lang/String;",
            "Lcom/google/gson/k;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Lcom/google/gson/k;-><init>()V

    .line 33
    new-instance v0, Lcom/google/gson/internal/g;

    invoke-direct {v0}, Lcom/google/gson/internal/g;-><init>()V

    iput-object v0, p0, Lcom/google/gson/n;->aUX:Lcom/google/gson/internal/g;

    return-void
.end method

.method private X(Ljava/lang/Object;)Lcom/google/gson/k;
    .locals 1

    if-nez p1, :cond_0

    .line 122
    sget-object p1, Lcom/google/gson/m;->aUW:Lcom/google/gson/m;

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/google/gson/q;

    invoke-direct {v0, p1}, Lcom/google/gson/q;-><init>(Ljava/lang/Object;)V

    move-object p1, v0

    :goto_0
    return-object p1
.end method


# virtual methods
.method public D(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 79
    invoke-direct {p0, p2}, Lcom/google/gson/n;->X(Ljava/lang/Object;)Lcom/google/gson/k;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/google/gson/n;->a(Ljava/lang/String;Lcom/google/gson/k;)V

    return-void
.end method

.method synthetic HD()Lcom/google/gson/k;
    .locals 1

    .line 32
    invoke-virtual {p0}, Lcom/google/gson/n;->HO()Lcom/google/gson/n;

    move-result-object v0

    return-object v0
.end method

.method HO()Lcom/google/gson/n;
    .locals 4

    .line 38
    new-instance v0, Lcom/google/gson/n;

    invoke-direct {v0}, Lcom/google/gson/n;-><init>()V

    .line 39
    iget-object v1, p0, Lcom/google/gson/n;->aUX:Lcom/google/gson/internal/g;

    invoke-virtual {v1}, Lcom/google/gson/internal/g;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 40
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/gson/k;

    invoke-virtual {v2}, Lcom/google/gson/k;->HD()Lcom/google/gson/k;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lcom/google/gson/n;->a(Ljava/lang/String;Lcom/google/gson/k;)V

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public a(Ljava/lang/String;Lcom/google/gson/k;)V
    .locals 1

    if-nez p2, :cond_0

    .line 55
    sget-object p2, Lcom/google/gson/m;->aUW:Lcom/google/gson/m;

    .line 57
    :cond_0
    iget-object v0, p0, Lcom/google/gson/n;->aUX:Lcom/google/gson/internal/g;

    invoke-virtual {v0, p1, p2}, Lcom/google/gson/internal/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/Character;)V
    .locals 0

    .line 112
    invoke-direct {p0, p2}, Lcom/google/gson/n;->X(Ljava/lang/Object;)Lcom/google/gson/k;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/google/gson/n;->a(Ljava/lang/String;Lcom/google/gson/k;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/Number;)V
    .locals 0

    .line 90
    invoke-direct {p0, p2}, Lcom/google/gson/n;->X(Ljava/lang/Object;)Lcom/google/gson/k;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/google/gson/n;->a(Ljava/lang/String;Lcom/google/gson/k;)V

    return-void
.end method

.method public b(Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 0

    .line 101
    invoke-direct {p0, p2}, Lcom/google/gson/n;->X(Ljava/lang/Object;)Lcom/google/gson/k;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/google/gson/n;->a(Ljava/lang/String;Lcom/google/gson/k;)V

    return-void
.end method

.method public cj(Ljava/lang/String;)Lcom/google/gson/k;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/google/gson/n;->aUX:Lcom/google/gson/internal/g;

    invoke-virtual {v0, p1}, Lcom/google/gson/internal/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/gson/k;

    return-object p1
.end method

.method public ck(Ljava/lang/String;)Lcom/google/gson/k;
    .locals 1

    .line 171
    iget-object v0, p0, Lcom/google/gson/n;->aUX:Lcom/google/gson/internal/g;

    invoke-virtual {v0, p1}, Lcom/google/gson/internal/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/gson/k;

    return-object p1
.end method

.method public cl(Ljava/lang/String;)Lcom/google/gson/q;
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/google/gson/n;->aUX:Lcom/google/gson/internal/g;

    invoke-virtual {v0, p1}, Lcom/google/gson/internal/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/gson/q;

    return-object p1
.end method

.method public cm(Ljava/lang/String;)Lcom/google/gson/h;
    .locals 1

    .line 191
    iget-object v0, p0, Lcom/google/gson/n;->aUX:Lcom/google/gson/internal/g;

    invoke-virtual {v0, p1}, Lcom/google/gson/internal/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/gson/h;

    return-object p1
.end method

.method public cn(Ljava/lang/String;)Lcom/google/gson/n;
    .locals 1

    .line 201
    iget-object v0, p0, Lcom/google/gson/n;->aUX:Lcom/google/gson/internal/g;

    invoke-virtual {v0, p1}, Lcom/google/gson/internal/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/gson/n;

    return-object p1
.end method

.method public entrySet()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Lcom/google/gson/k;",
            ">;>;"
        }
    .end annotation

    .line 132
    iget-object v0, p0, Lcom/google/gson/n;->aUX:Lcom/google/gson/internal/g;

    invoke-virtual {v0}, Lcom/google/gson/internal/g;->entrySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-eq p1, p0, :cond_1

    .line 206
    instance-of v0, p1, Lcom/google/gson/n;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/google/gson/n;

    iget-object p1, p1, Lcom/google/gson/n;->aUX:Lcom/google/gson/internal/g;

    iget-object v0, p0, Lcom/google/gson/n;->aUX:Lcom/google/gson/internal/g;

    .line 207
    invoke-virtual {p1, v0}, Lcom/google/gson/internal/g;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public has(Ljava/lang/String;)Z
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/google/gson/n;->aUX:Lcom/google/gson/internal/g;

    invoke-virtual {v0, p1}, Lcom/google/gson/internal/g;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public hashCode()I
    .locals 1

    .line 212
    iget-object v0, p0, Lcom/google/gson/n;->aUX:Lcom/google/gson/internal/g;

    invoke-virtual {v0}, Lcom/google/gson/internal/g;->hashCode()I

    move-result v0

    return v0
.end method

.method public keySet()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 142
    iget-object v0, p0, Lcom/google/gson/n;->aUX:Lcom/google/gson/internal/g;

    invoke-virtual {v0}, Lcom/google/gson/internal/g;->keySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public size()I
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/google/gson/n;->aUX:Lcom/google/gson/internal/g;

    invoke-virtual {v0}, Lcom/google/gson/internal/g;->size()I

    move-result v0

    return v0
.end method
