.class public abstract Lio/requery/sql/c;
.super Ljava/lang/Object;
.source "BaseType.java"

# interfaces
.implements Lio/requery/sql/z;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/sql/z<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final dEX:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final dHC:I


# direct methods
.method protected constructor <init>(Ljava/lang/Class;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TT;>;I)V"
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lio/requery/sql/c;->dEX:Ljava/lang/Class;

    .line 46
    iput p2, p0, Lio/requery/sql/c;->dHC:I

    return-void
.end method


# virtual methods
.method public a(Ljava/sql/ResultSet;I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/sql/ResultSet;",
            "I)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lio/requery/sql/c;->dEX:Ljava/lang/Class;

    invoke-interface {p1, p2}, Ljava/sql/ResultSet;->getObject(I)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 52
    invoke-interface {p1}, Ljava/sql/ResultSet;->wasNull()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    return-object p2
.end method

.method public a(Ljava/sql/PreparedStatement;ILjava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/sql/PreparedStatement;",
            "ITT;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    if-nez p3, :cond_0

    .line 61
    iget p3, p0, Lio/requery/sql/c;->dHC:I

    invoke-interface {p1, p2, p3}, Ljava/sql/PreparedStatement;->setNull(II)V

    goto :goto_0

    .line 63
    :cond_0
    iget v0, p0, Lio/requery/sql/c;->dHC:I

    invoke-interface {p1, p2, p3, v0}, Ljava/sql/PreparedStatement;->setObject(ILjava/lang/Object;I)V

    :goto_0
    return-void
.end method

.method public aJA()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public aJB()Ljava/lang/Integer;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract aJC()Ljava/lang/Object;
.end method

.method public aJD()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public aJz()I
    .locals 1

    .line 69
    iget v0, p0, Lio/requery/sql/c;->dHC:I

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 91
    instance-of v0, p1, Lio/requery/sql/z;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 92
    check-cast p1, Lio/requery/sql/z;

    .line 93
    invoke-virtual {p0}, Lio/requery/sql/c;->aJC()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1}, Lio/requery/sql/z;->aJC()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 94
    invoke-virtual {p0}, Lio/requery/sql/c;->aJz()I

    move-result v0

    invoke-interface {p1}, Lio/requery/sql/z;->aJz()I

    move-result v2

    if-ne v0, v2, :cond_0

    .line 95
    invoke-virtual {p0}, Lio/requery/sql/c;->aJA()Z

    move-result v0

    invoke-interface {p1}, Lio/requery/sql/z;->aJA()Z

    move-result v2

    if-ne v0, v2, :cond_0

    .line 96
    invoke-virtual {p0}, Lio/requery/sql/c;->aJD()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lio/requery/sql/z;->aJD()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 97
    invoke-virtual {p0}, Lio/requery/sql/c;->aJB()Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1}, Lio/requery/sql/z;->aJB()Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v0, p1}, Lio/requery/util/i;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x4

    .line 104
    new-array v0, v0, [Ljava/lang/Object;

    .line 105
    invoke-virtual {p0}, Lio/requery/sql/c;->aJC()Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-virtual {p0}, Lio/requery/sql/c;->aJz()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-virtual {p0}, Lio/requery/sql/c;->aJB()Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    invoke-virtual {p0}, Lio/requery/sql/c;->aJD()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 104
    invoke-static {v0}, Lio/requery/util/i;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 111
    invoke-virtual {p0}, Lio/requery/sql/c;->aJC()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 112
    invoke-virtual {p0}, Lio/requery/sql/c;->aJA()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "("

    .line 113
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    invoke-virtual {p0}, Lio/requery/sql/c;->aJB()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    .line 115
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    :cond_0
    invoke-virtual {p0}, Lio/requery/sql/c;->aJD()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v1, " "

    .line 118
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    invoke-virtual {p0}, Lio/requery/sql/c;->aJD()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
