.class public Ldef/bor;
.super Ljava/lang/Object;
.source "EntityParceler.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final dCW:Lio/requery/meta/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/r<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lio/requery/meta/r;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/r<",
            "TT;>;)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Ldef/bor;->dCW:Lio/requery/meta/r;

    return-void
.end method


# virtual methods
.method public M(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Parcel;",
            ")TT;"
        }
    .end annotation

    .line 42
    iget-object v0, p0, Ldef/bor;->dCW:Lio/requery/meta/r;

    invoke-interface {v0}, Lio/requery/meta/r;->aHi()Ldef/btu;

    move-result-object v0

    invoke-interface {v0}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object v0

    .line 43
    iget-object v1, p0, Ldef/bor;->dCW:Lio/requery/meta/r;

    invoke-interface {v1}, Lio/requery/meta/r;->aHj()Ldef/bts;

    move-result-object v1

    invoke-interface {v1, v0}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/i;

    .line 44
    iget-object v2, p0, Ldef/bor;->dCW:Lio/requery/meta/r;

    invoke-interface {v2}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/requery/meta/a;

    .line 45
    invoke-interface {v3}, Lio/requery/meta/a;->aGO()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    .line 48
    :cond_0
    invoke-interface {v3}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object v4

    .line 50
    invoke-virtual {v4}, Ljava/lang/Class;->isEnum()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_2

    .line 51
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v5

    invoke-virtual {p1, v5}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_1

    goto :goto_1

    .line 57
    :cond_1
    invoke-static {v4, v5}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v6

    goto :goto_1

    .line 59
    :cond_2
    invoke-virtual {v4}, Ljava/lang/Class;->isArray()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 60
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    if-ltz v5, :cond_4

    :try_start_0
    const-string v7, "CREATOR"

    .line 64
    invoke-virtual {v4, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Parcelable$Creator;

    .line 65
    invoke-interface {v4, v5}, Landroid/os/Parcelable$Creator;->newArray(I)[Ljava/lang/Object;

    move-result-object v6

    .line 66
    invoke-virtual {p1, v6, v4}, Landroid/os/Parcel;->readTypedArray([Ljava/lang/Object;Landroid/os/Parcelable$Creator;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 69
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 73
    :cond_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v6

    .line 75
    :cond_4
    :goto_1
    sget-object v4, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    .line 76
    iget-object v5, p0, Ldef/bor;->dCW:Lio/requery/meta/r;

    invoke-interface {v5}, Lio/requery/meta/r;->aHc()Z

    move-result v5

    if-nez v5, :cond_5

    .line 77
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lio/requery/proxy/PropertyState;->valueOf(Ljava/lang/String;)Lio/requery/proxy/PropertyState;

    move-result-object v4

    .line 79
    :cond_5
    invoke-virtual {v1, v3, v6, v4}, Lio/requery/proxy/i;->setObject(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    goto :goto_0

    :cond_6
    return-object v0
.end method

.method public a(Ljava/lang/Object;Landroid/os/Parcel;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Landroid/os/Parcel;",
            ")V"
        }
    .end annotation

    .line 85
    iget-object v0, p0, Ldef/bor;->dCW:Lio/requery/meta/r;

    invoke-interface {v0}, Lio/requery/meta/r;->aHj()Ldef/bts;

    move-result-object v0

    invoke-interface {v0, p1}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/proxy/i;

    .line 86
    iget-object v0, p0, Ldef/bor;->dCW:Lio/requery/meta/r;

    invoke-interface {v0}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/meta/a;

    .line 87
    invoke-interface {v1}, Lio/requery/meta/a;->aGO()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 90
    invoke-virtual {p1, v1, v2}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v3

    .line 91
    invoke-interface {v1}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object v4

    .line 92
    invoke-virtual {v4}, Ljava/lang/Class;->isArray()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 93
    check-cast v3, [Landroid/os/Parcelable;

    if-nez v3, :cond_2

    const/4 v2, -0x1

    .line 95
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_1

    .line 97
    :cond_2
    array-length v4, v3

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 98
    invoke-virtual {p2, v3, v2}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    goto :goto_1

    .line 101
    :cond_3
    invoke-virtual {v4}, Ljava/lang/Class;->isEnum()Z

    move-result v2

    if-eqz v2, :cond_4

    if-eqz v3, :cond_4

    .line 103
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 106
    :cond_4
    invoke-virtual {p2, v3}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 108
    :goto_1
    iget-object v2, p0, Ldef/bor;->dCW:Lio/requery/meta/r;

    invoke-interface {v2}, Lio/requery/meta/r;->aHc()Z

    move-result v2

    if-nez v2, :cond_0

    .line 109
    invoke-virtual {p1, v1}, Lio/requery/proxy/i;->l(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    move-result-object v1

    .line 110
    invoke-virtual {v1}, Lio/requery/proxy/PropertyState;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    return-void
.end method
