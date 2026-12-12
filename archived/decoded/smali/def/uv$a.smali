.class public Ldef/uv$a;
.super Ljava/lang/Object;
.source "TimeToSampleBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/uv;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field aMw:J

.field count:J


# direct methods
.method public constructor <init>(JJ)V
    .locals 0

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput-wide p1, p0, Ldef/uv$a;->count:J

    .line 97
    iput-wide p3, p0, Ldef/uv$a;->aMw:J

    return-void
.end method


# virtual methods
.method public DH()J
    .locals 2

    .line 105
    iget-wide v0, p0, Ldef/uv$a;->aMw:J

    return-wide v0
.end method

.method public at(J)V
    .locals 0

    .line 109
    iput-wide p1, p0, Ldef/uv$a;->count:J

    return-void
.end method

.method public au(J)V
    .locals 0

    .line 113
    iput-wide p1, p0, Ldef/uv$a;->aMw:J

    return-void
.end method

.method public getCount()J
    .locals 2

    .line 101
    iget-wide v0, p0, Ldef/uv$a;->count:J

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Entry{count="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 119
    iget-wide v1, p0, Ldef/uv$a;->count:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", delta="

    .line 120
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/uv$a;->aMw:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 121
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 118
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
