.class public Ldef/cej;
.super Ljava/lang/Object;
.source "State.java"


# instance fields
.field private final aOA:I

.field private final dZo:Ldef/cej;

.field private dZp:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Character;",
            "Ldef/cej;",
            ">;"
        }
    .end annotation
.end field

.field private dZq:Ldef/cej;

.field private dZr:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 47
    invoke-direct {p0, v0}, Ldef/cej;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldef/cej;->dZp:Ljava/util/Map;

    const/4 v0, 0x0

    .line 41
    iput-object v0, p0, Ldef/cej;->dZq:Ldef/cej;

    .line 44
    iput-object v0, p0, Ldef/cej;->dZr:Ljava/util/Set;

    .line 51
    iput p1, p0, Ldef/cej;->aOA:I

    if-nez p1, :cond_0

    move-object v0, p0

    .line 52
    :cond_0
    iput-object v0, p0, Ldef/cej;->dZo:Ldef/cej;

    return-void
.end method

.method private a(Ljava/lang/Character;Z)Ldef/cej;
    .locals 1

    .line 56
    iget-object v0, p0, Ldef/cej;->dZp:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/cej;

    if-nez p2, :cond_0

    if-nez p1, :cond_0

    .line 57
    iget-object p2, p0, Ldef/cej;->dZo:Ldef/cej;

    if-eqz p2, :cond_0

    .line 58
    iget-object p1, p0, Ldef/cej;->dZo:Ldef/cej;

    :cond_0
    return-object p1
.end method


# virtual methods
.method public G(Ljava/util/Collection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 92
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 93
    invoke-virtual {p0, v0}, Ldef/cej;->oY(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public a(Ldef/cej;)V
    .locals 0

    .line 106
    iput-object p1, p0, Ldef/cej;->dZq:Ldef/cej;

    return-void
.end method

.method public aUO()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 98
    iget-object v0, p0, Ldef/cej;->dZr:Ljava/util/Set;

    if-nez v0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/cej;->dZr:Ljava/util/Set;

    :goto_0
    return-object v0
.end method

.method public aUP()Ldef/cej;
    .locals 1

    .line 102
    iget-object v0, p0, Ldef/cej;->dZq:Ldef/cej;

    return-object v0
.end method

.method public aUQ()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ldef/cej;",
            ">;"
        }
    .end annotation

    .line 110
    iget-object v0, p0, Ldef/cej;->dZp:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public aUR()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/Character;",
            ">;"
        }
    .end annotation

    .line 114
    iget-object v0, p0, Ldef/cej;->dZp:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public b(Ljava/lang/Character;)Ldef/cej;
    .locals 1

    const/4 v0, 0x0

    .line 64
    invoke-direct {p0, p1, v0}, Ldef/cej;->a(Ljava/lang/Character;Z)Ldef/cej;

    move-result-object p1

    return-object p1
.end method

.method public c(Ljava/lang/Character;)Ldef/cej;
    .locals 1

    const/4 v0, 0x1

    .line 68
    invoke-direct {p0, p1, v0}, Ldef/cej;->a(Ljava/lang/Character;Z)Ldef/cej;

    move-result-object p1

    return-object p1
.end method

.method public d(Ljava/lang/Character;)Ldef/cej;
    .locals 2

    .line 72
    invoke-virtual {p0, p1}, Ldef/cej;->c(Ljava/lang/Character;)Ldef/cej;

    move-result-object v0

    if-nez v0, :cond_0

    .line 74
    new-instance v0, Ldef/cej;

    iget v1, p0, Ldef/cej;->aOA:I

    add-int/lit8 v1, v1, 0x1

    invoke-direct {v0, v1}, Ldef/cej;-><init>(I)V

    .line 75
    iget-object v1, p0, Ldef/cej;->dZp:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method public getDepth()I
    .locals 1

    .line 81
    iget v0, p0, Ldef/cej;->aOA:I

    return v0
.end method

.method public oY(Ljava/lang/String;)V
    .locals 1

    .line 85
    iget-object v0, p0, Ldef/cej;->dZr:Ljava/util/Set;

    if-nez v0, :cond_0

    .line 86
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iput-object v0, p0, Ldef/cej;->dZr:Ljava/util/Set;

    .line 88
    :cond_0
    iget-object v0, p0, Ldef/cej;->dZr:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method
