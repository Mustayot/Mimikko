.class public Ldef/bqb;
.super Ljava/lang/Object;
.source "LocalDateTimeConverter.java"

# interfaces
.implements Lio/requery/d;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/d<",
        "Ljava/time/LocalDateTime;",
        "Ljava/sql/Timestamp;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/time/LocalDateTime;)Ljava/sql/Timestamp;
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 48
    :cond_0
    invoke-static {p1}, Ljava/sql/Timestamp;->valueOf(Ljava/time/LocalDateTime;)Ljava/sql/Timestamp;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Class;Ljava/sql/Timestamp;)Ljava/time/LocalDateTime;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Ljava/time/LocalDateTime;",
            ">;",
            "Ljava/sql/Timestamp;",
            ")",
            "Ljava/time/LocalDateTime;"
        }
    .end annotation

    if-nez p2, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 57
    :cond_0
    invoke-virtual {p2}, Ljava/sql/Timestamp;->toLocalDateTime()Ljava/time/LocalDateTime;

    move-result-object p1

    return-object p1
.end method

.method public synthetic convertToMapped(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 26
    check-cast p2, Ljava/sql/Timestamp;

    invoke-virtual {p0, p1, p2}, Ldef/bqb;->a(Ljava/lang/Class;Ljava/sql/Timestamp;)Ljava/time/LocalDateTime;

    move-result-object p1

    return-object p1
.end method

.method public synthetic convertToPersisted(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 26
    check-cast p1, Ljava/time/LocalDateTime;

    invoke-virtual {p0, p1}, Ldef/bqb;->a(Ljava/time/LocalDateTime;)Ljava/sql/Timestamp;

    move-result-object p1

    return-object p1
.end method

.method public getMappedType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Ljava/time/LocalDateTime;",
            ">;"
        }
    .end annotation

    .line 30
    const-class v0, Ljava/time/LocalDateTime;

    return-object v0
.end method

.method public getPersistedSize()Ljava/lang/Integer;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPersistedType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Ljava/sql/Timestamp;",
            ">;"
        }
    .end annotation

    .line 35
    const-class v0, Ljava/sql/Timestamp;

    return-object v0
.end method
