.class public Ldef/bqd;
.super Ljava/lang/Object;
.source "OffsetDateTimeConverter.java"

# interfaces
.implements Lio/requery/d;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/d<",
        "Ljava/time/OffsetDateTime;",
        "Ljava/sql/Timestamp;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/time/OffsetDateTime;)Ljava/sql/Timestamp;
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 53
    :cond_0
    invoke-virtual {p1}, Ljava/time/OffsetDateTime;->toInstant()Ljava/time/Instant;

    move-result-object p1

    .line 54
    invoke-static {p1}, Ljava/sql/Timestamp;->from(Ljava/time/Instant;)Ljava/sql/Timestamp;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/lang/Class;Ljava/sql/Timestamp;)Ljava/time/OffsetDateTime;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Ljava/time/OffsetDateTime;",
            ">;",
            "Ljava/sql/Timestamp;",
            ")",
            "Ljava/time/OffsetDateTime;"
        }
    .end annotation

    if-nez p2, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 62
    :cond_0
    invoke-virtual {p2}, Ljava/sql/Timestamp;->toInstant()Ljava/time/Instant;

    move-result-object p1

    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/time/OffsetDateTime;->ofInstant(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/time/OffsetDateTime;

    move-result-object p1

    return-object p1
.end method

.method public synthetic convertToMapped(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 31
    check-cast p2, Ljava/sql/Timestamp;

    invoke-virtual {p0, p1, p2}, Ldef/bqd;->b(Ljava/lang/Class;Ljava/sql/Timestamp;)Ljava/time/OffsetDateTime;

    move-result-object p1

    return-object p1
.end method

.method public synthetic convertToPersisted(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 31
    check-cast p1, Ljava/time/OffsetDateTime;

    invoke-virtual {p0, p1}, Ldef/bqd;->a(Ljava/time/OffsetDateTime;)Ljava/sql/Timestamp;

    move-result-object p1

    return-object p1
.end method

.method public getMappedType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Ljava/time/OffsetDateTime;",
            ">;"
        }
    .end annotation

    .line 35
    const-class v0, Ljava/time/OffsetDateTime;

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

    .line 40
    const-class v0, Ljava/sql/Timestamp;

    return-object v0
.end method
