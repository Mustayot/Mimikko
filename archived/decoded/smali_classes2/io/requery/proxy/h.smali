.class public Lio/requery/proxy/h;
.super Ljava/lang/Object;
.source "EntityBuilderProxy.java"

# interfaces
.implements Lio/requery/proxy/ac;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<B:",
        "Ljava/lang/Object;",
        "E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/proxy/ac<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private final dCW:Lio/requery/meta/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/r<",
            "TE;>;"
        }
    .end annotation
.end field

.field private final dFx:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TB;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lio/requery/meta/r;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/r<",
            "TE;>;)V"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    invoke-interface {p1}, Lio/requery/meta/r;->aHg()Ldef/btu;

    move-result-object v0

    .line 40
    invoke-interface {v0}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lio/requery/proxy/h;->dFx:Ljava/lang/Object;

    .line 41
    iput-object p1, p0, Lio/requery/proxy/h;->dCW:Lio/requery/meta/r;

    return-void
.end method


# virtual methods
.method public aHy()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 103
    iget-object v0, p0, Lio/requery/proxy/h;->dCW:Lio/requery/meta/r;

    invoke-interface {v0}, Lio/requery/meta/r;->aHh()Ldef/bts;

    move-result-object v0

    iget-object v1, p0, Lio/requery/proxy/h;->dFx:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public set(Lio/requery/meta/a;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/meta/a<",
            "TE;TV;>;TV;)V"
        }
    .end annotation

    .line 46
    sget-object v0, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-virtual {p0, p1, p2, v0}, Lio/requery/proxy/h;->set(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    return-void
.end method

.method public set(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/meta/a<",
            "TE;TV;>;TV;",
            "Lio/requery/proxy/PropertyState;",
            ")V"
        }
    .end annotation

    .line 51
    invoke-virtual {p0, p1, p2, p3}, Lio/requery/proxy/h;->setObject(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    return-void
.end method

.method public setBoolean(Lio/requery/meta/a;ZLio/requery/proxy/PropertyState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Boolean;",
            ">;Z",
            "Lio/requery/proxy/PropertyState;",
            ")V"
        }
    .end annotation

    .line 62
    invoke-interface {p1}, Lio/requery/meta/a;->aGq()Lio/requery/proxy/y;

    move-result-object p1

    check-cast p1, Lio/requery/proxy/a;

    .line 63
    iget-object p3, p0, Lio/requery/proxy/h;->dFx:Ljava/lang/Object;

    invoke-interface {p1, p3, p2}, Lio/requery/proxy/a;->setBoolean(Ljava/lang/Object;Z)V

    return-void
.end method

.method public setByte(Lio/requery/meta/a;BLio/requery/proxy/PropertyState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Byte;",
            ">;B",
            "Lio/requery/proxy/PropertyState;",
            ")V"
        }
    .end annotation

    .line 80
    invoke-interface {p1}, Lio/requery/meta/a;->aGq()Lio/requery/proxy/y;

    move-result-object p1

    check-cast p1, Lio/requery/proxy/b;

    .line 81
    iget-object p3, p0, Lio/requery/proxy/h;->dFx:Ljava/lang/Object;

    invoke-interface {p1, p3, p2}, Lio/requery/proxy/b;->setByte(Ljava/lang/Object;B)V

    return-void
.end method

.method public setDouble(Lio/requery/meta/a;DLio/requery/proxy/PropertyState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Double;",
            ">;D",
            "Lio/requery/proxy/PropertyState;",
            ")V"
        }
    .end annotation

    .line 68
    invoke-interface {p1}, Lio/requery/meta/a;->aGq()Lio/requery/proxy/y;

    move-result-object p1

    check-cast p1, Lio/requery/proxy/g;

    .line 69
    iget-object p4, p0, Lio/requery/proxy/h;->dFx:Ljava/lang/Object;

    invoke-interface {p1, p4, p2, p3}, Lio/requery/proxy/g;->setDouble(Ljava/lang/Object;D)V

    return-void
.end method

.method public setFloat(Lio/requery/meta/a;FLio/requery/proxy/PropertyState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Float;",
            ">;F",
            "Lio/requery/proxy/PropertyState;",
            ")V"
        }
    .end annotation

    .line 74
    invoke-interface {p1}, Lio/requery/meta/a;->aGq()Lio/requery/proxy/y;

    move-result-object p1

    check-cast p1, Lio/requery/proxy/m;

    .line 75
    iget-object p3, p0, Lio/requery/proxy/h;->dFx:Ljava/lang/Object;

    invoke-interface {p1, p3, p2}, Lio/requery/proxy/m;->setFloat(Ljava/lang/Object;F)V

    return-void
.end method

.method public setInt(Lio/requery/meta/a;ILio/requery/proxy/PropertyState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Integer;",
            ">;I",
            "Lio/requery/proxy/PropertyState;",
            ")V"
        }
    .end annotation

    .line 92
    invoke-interface {p1}, Lio/requery/meta/a;->aGq()Lio/requery/proxy/y;

    move-result-object p1

    check-cast p1, Lio/requery/proxy/p;

    .line 93
    iget-object p3, p0, Lio/requery/proxy/h;->dFx:Ljava/lang/Object;

    invoke-interface {p1, p3, p2}, Lio/requery/proxy/p;->setInt(Ljava/lang/Object;I)V

    return-void
.end method

.method public setLong(Lio/requery/meta/a;JLio/requery/proxy/PropertyState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Long;",
            ">;J",
            "Lio/requery/proxy/PropertyState;",
            ")V"
        }
    .end annotation

    .line 98
    invoke-interface {p1}, Lio/requery/meta/a;->aGq()Lio/requery/proxy/y;

    move-result-object p1

    check-cast p1, Lio/requery/proxy/q;

    .line 99
    iget-object p4, p0, Lio/requery/proxy/h;->dFx:Ljava/lang/Object;

    invoke-interface {p1, p4, p2, p3}, Lio/requery/proxy/q;->setLong(Ljava/lang/Object;J)V

    return-void
.end method

.method public setObject(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;*>;",
            "Ljava/lang/Object;",
            "Lio/requery/proxy/PropertyState;",
            ")V"
        }
    .end annotation

    .line 56
    invoke-interface {p1}, Lio/requery/meta/a;->aGq()Lio/requery/proxy/y;

    move-result-object p1

    .line 57
    iget-object p3, p0, Lio/requery/proxy/h;->dFx:Ljava/lang/Object;

    invoke-interface {p1, p3, p2}, Lio/requery/proxy/y;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public setShort(Lio/requery/meta/a;SLio/requery/proxy/PropertyState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;",
            "Ljava/lang/Short;",
            ">;S",
            "Lio/requery/proxy/PropertyState;",
            ")V"
        }
    .end annotation

    .line 86
    invoke-interface {p1}, Lio/requery/meta/a;->aGq()Lio/requery/proxy/y;

    move-result-object p1

    check-cast p1, Lio/requery/proxy/ad;

    .line 87
    iget-object p3, p0, Lio/requery/proxy/h;->dFx:Ljava/lang/Object;

    invoke-interface {p1, p3, p2}, Lio/requery/proxy/ad;->setShort(Ljava/lang/Object;S)V

    return-void
.end method
