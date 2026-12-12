.class public Lio/requery/sql/ba;
.super Lio/requery/w;
.source "RowCountException.java"


# instance fields
.field private final actual:J

.field private final expected:J


# direct methods
.method constructor <init>(JJ)V
    .locals 2

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Expected "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " row affected actual "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lio/requery/w;-><init>(Ljava/lang/String;)V

    .line 32
    iput-wide p1, p0, Lio/requery/sql/ba;->expected:J

    .line 33
    iput-wide p3, p0, Lio/requery/sql/ba;->actual:J

    return-void
.end method


# virtual methods
.method public getActual()J
    .locals 2

    .line 47
    iget-wide v0, p0, Lio/requery/sql/ba;->actual:J

    return-wide v0
.end method

.method public getExpected()J
    .locals 2

    .line 40
    iget-wide v0, p0, Lio/requery/sql/ba;->expected:J

    return-wide v0
.end method
