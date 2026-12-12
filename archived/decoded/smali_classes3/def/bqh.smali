.class public Ldef/bqh;
.super Ljava/lang/Object;
.source "ZonedDateTimeConverter.java"

# interfaces
.implements Lio/requery/d;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/d<",
        "Ljava/time/ZonedDateTime;",
        "Ljava/sql/Timestamp;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/time/ZonedDateTime;)Ljava/sql/Timestamp;
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 54
    :cond_0
    invoke-virtual {p1}, Ljava/time/ZonedDateTime;->toInstant()Ljava/time/Instant;

    move-result-object p1

    .line 55
    invoke-static {p1}, Ljava/sql/Timestamp;->from(Ljava/time/Instant;)Ljava/sql/Timestamp;

    move-result-object p1

    return-object p1
.end method

.method public c(Ljava/lang/Class;Ljava/sql/Timestamp;)Ljava/time/ZonedDateTime;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Ljava/time/ZonedDateTime;",
            ">;",
            "Ljava/sql/Timestamp;",
            ")",
            "Ljava/time/ZonedDateTime;"
        }
    .end annotation

    if-nez p2, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 63
    :cond_0
    invoke-virtual {p2}, Ljava/sql/Timestamp;->toInstant()Ljava/time/Instant;

    move-result-object p1

    .line 64
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/time/ZonedDateTime;->ofInstant(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object p1

    return-object p1
.end method

.method public synthetic convertToMapped(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 32
    check-cast p2, Ljava/sql/Timestamp;

    invoke-virtual {p0, p1, p2}, Ldef/bqh;->c(Ljava/lang/Class;Ljava/sql/Timestamp;)Ljava/time/ZonedDateTime;

    move-result-object p1

    return-object p1
.end method

.method public synthetic convertToPersisted(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 32
    check-cast p1, Ljava/time/ZonedDateTime;

    invoke-virtual {p0, p1}, Ldef/bqh;->a(Ljava/time/ZonedDateTime;)Ljava/sql/Timestamp;

    move-result-object p1

    return-object p1
.end method

.method public getMappedType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Ljava/time/ZonedDateTime;",
            ">;"
        }
    .end annotation

    .line 36
    const-class v0, Ljava/time/ZonedDateTime;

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

    .line 41
    const-class v0, Ljava/sql/Timestamp;

    return-object v0
.end method
