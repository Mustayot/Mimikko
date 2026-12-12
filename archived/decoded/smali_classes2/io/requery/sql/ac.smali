.class Lio/requery/sql/ac;
.super Ljava/util/ArrayList;
.source "GeneratedKeys.java"

# interfaces
.implements Lio/requery/proxy/ac;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/ArrayList<",
        "Ljava/lang/Object;",
        ">;",
        "Lio/requery/proxy/ac<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private proxy:Lio/requery/proxy/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/proxy/i<",
            "TE;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-void
.end method

.method constructor <init>(Lio/requery/proxy/i;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/i<",
            "TE;>;)V"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 39
    iput-object p1, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    return-void
.end method


# virtual methods
.method proxy(Lio/requery/proxy/i;)Lio/requery/sql/ac;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/i<",
            "TE;>;)",
            "Lio/requery/sql/ac<",
            "TE;>;"
        }
    .end annotation

    .line 43
    iput-object p1, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    return-object p0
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

    .line 49
    iget-object v0, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    if-eqz v0, :cond_0

    .line 50
    iget-object v0, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    invoke-virtual {v0, p1, p2}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    .line 52
    :cond_0
    invoke-virtual {p0, p2}, Lio/requery/sql/ac;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public set(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V
    .locals 1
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

    .line 57
    iget-object v0, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    if-eqz v0, :cond_0

    .line 58
    iget-object v0, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    invoke-virtual {v0, p1, p2, p3}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    .line 60
    :cond_0
    invoke-virtual {p0, p2}, Lio/requery/sql/ac;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setBoolean(Lio/requery/meta/a;ZLio/requery/proxy/PropertyState;)V
    .locals 1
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

    .line 73
    iget-object v0, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    if-eqz v0, :cond_0

    .line 74
    iget-object v0, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    invoke-virtual {v0, p1, p2, p3}, Lio/requery/proxy/i;->setBoolean(Lio/requery/meta/a;ZLio/requery/proxy/PropertyState;)V

    .line 76
    :cond_0
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/requery/sql/ac;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setByte(Lio/requery/meta/a;BLio/requery/proxy/PropertyState;)V
    .locals 1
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

    .line 97
    iget-object v0, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    if-eqz v0, :cond_0

    .line 98
    iget-object v0, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    invoke-virtual {v0, p1, p2, p3}, Lio/requery/proxy/i;->setByte(Lio/requery/meta/a;BLio/requery/proxy/PropertyState;)V

    .line 100
    :cond_0
    invoke-static {p2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/requery/sql/ac;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setDouble(Lio/requery/meta/a;DLio/requery/proxy/PropertyState;)V
    .locals 1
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

    .line 81
    iget-object v0, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    if-eqz v0, :cond_0

    .line 82
    iget-object v0, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    invoke-virtual {v0, p1, p2, p3, p4}, Lio/requery/proxy/i;->setDouble(Lio/requery/meta/a;DLio/requery/proxy/PropertyState;)V

    .line 84
    :cond_0
    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/requery/sql/ac;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setFloat(Lio/requery/meta/a;FLio/requery/proxy/PropertyState;)V
    .locals 1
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

    .line 89
    iget-object v0, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    if-eqz v0, :cond_0

    .line 90
    iget-object v0, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    invoke-virtual {v0, p1, p2, p3}, Lio/requery/proxy/i;->setFloat(Lio/requery/meta/a;FLio/requery/proxy/PropertyState;)V

    .line 92
    :cond_0
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/requery/sql/ac;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setInt(Lio/requery/meta/a;ILio/requery/proxy/PropertyState;)V
    .locals 1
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

    .line 113
    iget-object v0, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    if-eqz v0, :cond_0

    .line 114
    iget-object v0, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    invoke-virtual {v0, p1, p2, p3}, Lio/requery/proxy/i;->setInt(Lio/requery/meta/a;ILio/requery/proxy/PropertyState;)V

    .line 116
    :cond_0
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/requery/sql/ac;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setLong(Lio/requery/meta/a;JLio/requery/proxy/PropertyState;)V
    .locals 1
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

    .line 121
    iget-object v0, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    if-eqz v0, :cond_0

    .line 122
    iget-object v0, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    invoke-virtual {v0, p1, p2, p3, p4}, Lio/requery/proxy/i;->setLong(Lio/requery/meta/a;JLio/requery/proxy/PropertyState;)V

    .line 124
    :cond_0
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/requery/sql/ac;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setObject(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V
    .locals 1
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

    .line 65
    iget-object v0, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    if-eqz v0, :cond_0

    .line 66
    iget-object v0, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    invoke-virtual {v0, p1, p2, p3}, Lio/requery/proxy/i;->setObject(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    .line 68
    :cond_0
    invoke-virtual {p0, p2}, Lio/requery/sql/ac;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public setShort(Lio/requery/meta/a;SLio/requery/proxy/PropertyState;)V
    .locals 1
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

    .line 105
    iget-object v0, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    if-eqz v0, :cond_0

    .line 106
    iget-object v0, p0, Lio/requery/sql/ac;->proxy:Lio/requery/proxy/i;

    invoke-virtual {v0, p1, p2, p3}, Lio/requery/proxy/i;->setShort(Lio/requery/meta/a;SLio/requery/proxy/PropertyState;)V

    .line 108
    :cond_0
    invoke-static {p2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/requery/sql/ac;->add(Ljava/lang/Object;)Z

    return-void
.end method
