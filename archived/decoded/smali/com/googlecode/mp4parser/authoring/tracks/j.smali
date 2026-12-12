.class public Lcom/googlecode/mp4parser/authoring/tracks/j;
.super Ljava/lang/Object;
.source "ChangeTimeScaleTrack.java"

# interfaces
.implements Ldef/abf;


# static fields
.field private static final aKc:Ljava/util/logging/Logger;


# instance fields
.field baJ:J

.field baP:[J

.field bcG:Ldef/abf;

.field bcn:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/ta$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 39
    const-class v0, Lcom/googlecode/mp4parser/authoring/tracks/j;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lcom/googlecode/mp4parser/authoring/tracks/j;->aKc:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>(Ldef/abf;J[J)V
    .locals 4

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/j;->bcG:Ldef/abf;

    .line 56
    iput-wide p2, p0, Lcom/googlecode/mp4parser/authoring/tracks/j;->baJ:J

    long-to-double v0, p2

    .line 57
    invoke-interface {p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v2

    invoke-virtual {v2}, Ldef/abg;->CE()J

    move-result-wide v2

    long-to-double v2, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    .line 58
    invoke-interface {p1}, Ldef/abf;->JJ()Ljava/util/List;

    move-result-object v2

    invoke-static {v2, v0, v1}, Lcom/googlecode/mp4parser/authoring/tracks/j;->a(Ljava/util/List;D)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/googlecode/mp4parser/authoring/tracks/j;->bcn:Ljava/util/List;

    .line 59
    invoke-interface {p1}, Ldef/abf;->JZ()[J

    move-result-object v2

    invoke-static {p1, p4, p2, p3}, Lcom/googlecode/mp4parser/authoring/tracks/j;->a(Ldef/abf;[JJ)[J

    move-result-object p1

    invoke-static {v2, v0, v1, p4, p1}, Lcom/googlecode/mp4parser/authoring/tracks/j;->a([JD[J[J)[J

    move-result-object p1

    iput-object p1, p0, Lcom/googlecode/mp4parser/authoring/tracks/j;->baP:[J

    return-void
.end method

.method static a(Ljava/util/List;D)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/ta$a;",
            ">;D)",
            "Ljava/util/List<",
            "Ldef/ta$a;",
            ">;"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 91
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 92
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/ta$a;

    .line 93
    new-instance v2, Ldef/ta$a;

    invoke-virtual {v1}, Ldef/ta$a;->getCount()I

    move-result v3

    invoke-virtual {v1}, Ldef/ta$a;->getOffset()I

    move-result v1

    int-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, p1

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-int v1, v4

    invoke-direct {v2, v3, v1}, Ldef/ta$a;-><init>(II)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static a(Ldef/abf;[JJ)[J
    .locals 11

    .line 63
    array-length v0, p1

    new-array v0, v0, [J

    const/4 v1, 0x1

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    move-wide v5, v2

    const/4 v2, 0x1

    :goto_0
    int-to-long v7, v2

    .line 70
    array-length v3, p1

    sub-int/2addr v3, v1

    aget-wide v9, p1, v3

    cmp-long v3, v7, v9

    if-lez v3, :cond_0

    return-object v0

    .line 71
    :cond_0
    aget-wide v9, p1, v4

    cmp-long v3, v7, v9

    if-nez v3, :cond_1

    add-int/lit8 v3, v4, 0x1

    mul-long v7, v5, p2

    .line 72
    invoke-interface {p0}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v9

    invoke-virtual {v9}, Ldef/abg;->CE()J

    move-result-wide v9

    div-long/2addr v7, v9

    aput-wide v7, v0, v4

    move v4, v3

    .line 74
    :cond_1
    invoke-interface {p0}, Ldef/abf;->JZ()[J

    move-result-object v3

    add-int/lit8 v7, v2, -0x1

    aget-wide v7, v3, v7

    add-long/2addr v5, v7

    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method static a([JD[J[J)[J
    .locals 18

    move-object/from16 v0, p0

    .line 106
    array-length v1, v0

    new-array v1, v1, [J

    const-wide/16 v3, 0x0

    move-wide v4, v3

    const/4 v3, 0x1

    .line 108
    :goto_0
    array-length v6, v0

    if-le v3, v6, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v6, v3, -0x1

    .line 109
    aget-wide v7, v0, v6

    long-to-double v7, v7

    .line 111
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, p1

    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide v7

    add-int/lit8 v9, v3, 0x1

    int-to-long v10, v9

    move-object/from16 v12, p3

    .line 114
    invoke-static {v12, v10, v11}, Ljava/util/Arrays;->binarySearch([JJ)I

    move-result v10

    if-ltz v10, :cond_1

    .line 116
    aget-wide v13, p4, v10

    cmp-long v11, v13, v4

    if-eqz v11, :cond_1

    .line 117
    aget-wide v13, p4, v10

    add-long v15, v4, v7

    sub-long/2addr v13, v15

    .line 118
    sget-object v11, Lcom/googlecode/mp4parser/authoring/tracks/j;->aKc:Ljava/util/logging/Logger;

    const-string v2, "Sample %d %d / %d - correct by %d"

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v15, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v15

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v15, 0x1

    aput-object v3, v0, v15

    const/4 v3, 0x2

    aget-wide v16, p4, v10

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    aput-object v10, v0, v3

    const/4 v3, 0x3

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    aput-object v10, v0, v3

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/util/logging/Logger;->finest(Ljava/lang/String;)V

    add-long/2addr v7, v13

    goto :goto_1

    :cond_1
    const/4 v15, 0x1

    :goto_1
    const/4 v0, 0x0

    add-long/2addr v4, v7

    .line 123
    aput-wide v7, v1, v6

    move v3, v9

    move-object/from16 v0, p0

    goto :goto_0
.end method


# virtual methods
.method public Dk()Ldef/uk;
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/j;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->Dk()Ldef/uk;

    move-result-object v0

    return-object v0
.end method

.method public JJ()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/ta$a;",
            ">;"
        }
    .end annotation

    .line 141
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/j;->bcn:Ljava/util/List;

    return-object v0
.end method

.method public JK()[J
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/j;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JK()[J

    move-result-object v0

    return-object v0
.end method

.method public JL()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/uj$a;",
            ">;"
        }
    .end annotation

    .line 149
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/j;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JL()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public JM()Ldef/us;
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/j;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JM()Ldef/us;

    move-result-object v0

    return-object v0
.end method

.method public JN()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/aba;",
            ">;"
        }
    .end annotation

    .line 190
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/j;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JN()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public JO()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ldef/afk;",
            "[J>;"
        }
    .end annotation

    .line 194
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/j;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JO()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public JY()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation

    .line 163
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/j;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->JY()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public JZ()[J
    .locals 1

    .line 137
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/j;->baP:[J

    return-object v0
.end method

.method public Ka()Ldef/abg;
    .locals 3

    .line 153
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/j;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    invoke-virtual {v0}, Ldef/abg;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/abg;

    .line 154
    iget-wide v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/j;->baJ:J

    invoke-virtual {v0, v1, v2}, Ldef/abg;->ai(J)V

    return-object v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 129
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/j;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->close()V

    return-void
.end method

.method public getDuration()J
    .locals 7

    .line 172
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/j;->baP:[J

    array-length v1, v0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    :goto_0
    if-lt v4, v1, :cond_0

    return-wide v2

    :cond_0
    aget-wide v5, v0, v4

    add-long/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0
.end method

.method public getHandler()Ljava/lang/String;
    .locals 1

    .line 159
    iget-object v0, p0, Lcom/googlecode/mp4parser/authoring/tracks/j;->bcG:Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 2

    .line 186
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "timeScale("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/j;->bcG:Ldef/abf;

    invoke-interface {v1}, Ldef/abf;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 180
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ChangeTimeScaleTrack{source="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 181
    iget-object v1, p0, Lcom/googlecode/mp4parser/authoring/tracks/j;->bcG:Ldef/abf;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 182
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 180
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
