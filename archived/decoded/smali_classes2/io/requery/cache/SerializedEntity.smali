.class Lio/requery/cache/SerializedEntity;
.super Ljava/lang/Object;
.source "SerializedEntity.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/io/Serializable;"
    }
.end annotation


# instance fields
.field private transient entity:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TE;"
        }
    .end annotation
.end field

.field private final entityClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TE;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TE;>;TE;)V"
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lio/requery/cache/SerializedEntity;->entityClass:Ljava/lang/Class;

    .line 36
    iput-object p2, p0, Lio/requery/cache/SerializedEntity;->entity:Ljava/lang/Object;

    return-void
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 40
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 41
    iget-object v0, p0, Lio/requery/cache/SerializedEntity;->entityClass:Ljava/lang/Class;

    invoke-static {v0}, Lio/requery/cache/e;->an(Ljava/lang/Class;)Lio/requery/meta/r;

    move-result-object v0

    .line 42
    invoke-interface {v0}, Lio/requery/meta/r;->aHi()Ldef/btu;

    move-result-object v1

    invoke-interface {v1}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lio/requery/cache/SerializedEntity;->entity:Ljava/lang/Object;

    .line 43
    invoke-interface {v0}, Lio/requery/meta/r;->aHj()Ldef/bts;

    move-result-object v1

    iget-object v2, p0, Lio/requery/cache/SerializedEntity;->entity:Ljava/lang/Object;

    invoke-interface {v1, v2}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/i;

    .line 44
    invoke-interface {v0}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/meta/a;

    .line 46
    invoke-interface {v2}, Lio/requery/meta/a;->aGO()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 47
    sget-object v3, Lio/requery/proxy/PropertyState;->FETCH:Lio/requery/proxy/PropertyState;

    invoke-virtual {v1, v2, v3}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Lio/requery/proxy/PropertyState;)V

    goto :goto_0

    .line 50
    :cond_0
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v3

    .line 51
    sget-object v4, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-virtual {v1, v2, v3, v4}, Lio/requery/proxy/i;->setObject(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    .line 57
    iget-object v0, p0, Lio/requery/cache/SerializedEntity;->entityClass:Ljava/lang/Class;

    invoke-static {v0}, Lio/requery/cache/e;->an(Ljava/lang/Class;)Lio/requery/meta/r;

    move-result-object v0

    .line 58
    invoke-interface {v0}, Lio/requery/meta/r;->aHj()Ldef/bts;

    move-result-object v1

    iget-object v2, p0, Lio/requery/cache/SerializedEntity;->entity:Ljava/lang/Object;

    invoke-interface {v1, v2}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/i;

    .line 59
    invoke-interface {v0}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/meta/a;

    .line 60
    invoke-interface {v2}, Lio/requery/meta/a;->aGO()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 63
    invoke-virtual {v1, v2, v3}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v2

    .line 64
    invoke-virtual {p1, v2}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public getEntity()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lio/requery/cache/SerializedEntity;->entity:Ljava/lang/Object;

    return-object v0
.end method
