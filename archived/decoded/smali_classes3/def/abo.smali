.class public Ldef/abo;
.super Ljava/lang/Object;
.source "SyncSampleIntersectFinderImpl.java"

# interfaces
.implements Ldef/abk;


# static fields
.field private static aKc:Ljava/util/logging/Logger;


# instance fields
.field private final bbp:I

.field private bbq:Ldef/abb;

.field private bbr:Ldef/abf;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 38
    const-class v0, Ldef/abo;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Ldef/abo;->aKc:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>(Ldef/abb;Ldef/abf;I)V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Ldef/abo;->bbq:Ldef/abb;

    .line 54
    iput-object p2, p0, Ldef/abo;->bbr:Ldef/abf;

    .line 55
    iput p3, p0, Ldef/abo;->bbp:I

    return-void
.end method

.method static c(Ldef/abf;)Ljava/lang/String;
    .locals 2

    .line 59
    invoke-interface {p0}, Ldef/abf;->Dk()Ldef/uk;

    move-result-object p0

    invoke-virtual {p0}, Ldef/uk;->Dh()Ldef/we;

    move-result-object p0

    .line 60
    invoke-interface {p0}, Ldef/wj;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "encv"

    .line 61
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "enca"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "encv"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const-string v0, "sinf/frma"

    .line 62
    invoke-static {p0, v0}, Ldef/ahf;->b(Ldef/sv;Ljava/lang/String;)Ldef/sv;

    move-result-object p0

    check-cast p0, Ldef/ud;

    .line 63
    invoke-virtual {p0}, Ldef/ud;->CV()Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public static g(Ldef/abb;Ldef/abf;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/abb;",
            "Ldef/abf;",
            ")",
            "Ljava/util/List<",
            "[J>;"
        }
    .end annotation

    .line 167
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 168
    invoke-virtual {p0}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    return-object v0

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/abf;

    .line 169
    invoke-interface {v2}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 170
    invoke-interface {v2}, Ldef/abf;->JK()[J

    move-result-object v3

    if-eqz v3, :cond_0

    .line 171
    array-length v3, v3

    if-lez v3, :cond_0

    .line 172
    invoke-static {v2, p0}, Ldef/abo;->g(Ldef/abf;Ldef/abb;)[J

    move-result-object v2

    .line 173
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method private static g(Ldef/abf;Ldef/abb;)[J
    .locals 13

    .line 262
    invoke-interface {p0}, Ldef/abf;->JK()[J

    move-result-object v0

    .line 263
    array-length v1, v0

    new-array v1, v1, [J

    .line 269
    invoke-static {p1, p0}, Ldef/abo;->h(Ldef/abb;Ldef/abf;)J

    move-result-wide v2

    const/4 p1, 0x1

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    move-wide v7, v4

    const/4 v4, 0x1

    :goto_0
    int-to-long v9, v4

    .line 271
    array-length v5, v0

    sub-int/2addr v5, p1

    aget-wide v11, v0, v5

    cmp-long v5, v9, v11

    if-lez v5, :cond_0

    return-object v1

    .line 272
    :cond_0
    aget-wide v11, v0, v6

    cmp-long v5, v9, v11

    if-nez v5, :cond_1

    add-int/lit8 v5, v6, 0x1

    mul-long v9, v7, v2

    .line 273
    aput-wide v9, v1, v6

    move v6, v5

    .line 275
    :cond_1
    invoke-interface {p0}, Ldef/abf;->JZ()[J

    move-result-object v5

    add-int/lit8 v9, v4, 0x1

    add-int/lit8 v4, v4, -0x1

    aget-wide v4, v5, v4

    add-long/2addr v7, v4

    move v4, v9

    goto :goto_0
.end method

.method private static h(Ldef/abb;Ldef/abf;)J
    .locals 8

    .line 282
    invoke-virtual {p0}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v0, 0x1

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    return-wide v0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/abf;

    .line 283
    invoke-interface {v2}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 284
    invoke-interface {v2}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v3

    invoke-virtual {v3}, Ldef/abg;->CE()J

    move-result-wide v3

    invoke-interface {p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v5

    invoke-virtual {v5}, Ldef/abg;->CE()J

    move-result-wide v5

    cmp-long v7, v3, v5

    if-eqz v7, :cond_0

    .line 285
    invoke-interface {v2}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v2

    invoke-virtual {v2}, Ldef/abg;->CE()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ldef/ahd;->p(JJ)J

    move-result-wide v0

    goto :goto_0
.end method


# virtual methods
.method public varargs a([J[JJ[[J)[J
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p5

    .line 181
    new-instance v4, Ljava/util/LinkedList;

    invoke-direct {v4}, Ljava/util/LinkedList;-><init>()V

    .line 182
    new-instance v5, Ljava/util/LinkedList;

    invoke-direct {v5}, Ljava/util/LinkedList;-><init>()V

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 185
    :goto_0
    array-length v8, v2

    const/4 v9, 0x1

    if-lt v7, v8, :cond_b

    .line 202
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v2

    int-to-double v2, v2

    array-length v7, v1

    int-to-double v7, v7

    const-wide/high16 v10, 0x3fd0000000000000L    # 0.25

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v10

    cmpg-double v10, v2, v7

    if-gez v10, :cond_2

    const-string v2, ""

    .line 204
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "%5d - Common:  ["

    new-array v5, v9, [Ljava/lang/Object;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v5, v6

    invoke-static {v2, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 205
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1

    .line 208
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "]"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 209
    sget-object v3, Ldef/abo;->aKc:Ljava/util/logging/Logger;

    invoke-virtual {v3, v2}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    const-string v2, ""

    .line 212
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "%5d - In    :  ["

    new-array v4, v9, [Ljava/lang/Object;

    array-length v5, v1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v6

    invoke-static {v2, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 213
    array-length v3, v1

    move-object v4, v2

    const/4 v2, 0x0

    :goto_2
    if-ge v2, v3, :cond_0

    aget-wide v7, v1, v2

    .line 214
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "%10d,"

    new-array v10, v9, [Ljava/lang/Object;

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    aput-object v7, v10, v6

    invoke-static {v4, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 216
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 217
    sget-object v2, Ldef/abo;->aKc:Ljava/util/logging/Logger;

    invoke-virtual {v2, v1}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    .line 218
    sget-object v1, Ldef/abo;->aKc:Ljava/util/logging/Logger;

    const-string v2, "There are less than 25% of common sync samples in the given track."

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    .line 219
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "There are less than 25% of common sync samples in the given track."

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 205
    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 206
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "%10d,"

    new-array v8, v9, [Ljava/lang/Object;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v8, v6

    invoke-static {v2, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_1

    .line 220
    :cond_2
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v2

    int-to-double v2, v2

    array-length v7, v1

    int-to-double v7, v7

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v9

    cmpg-double v9, v2, v7

    if-gez v9, :cond_3

    .line 221
    sget-object v1, Ldef/abo;->aKc:Ljava/util/logging/Logger;

    const-string v2, "There are less than 50% of common sync samples in the given track. This is implausible but I\'m ok to continue."

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    goto :goto_3

    .line 222
    :cond_3
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v2

    array-length v3, v1

    if-ge v2, v3, :cond_4

    .line 223
    sget-object v2, Ldef/abo;->aKc:Ljava/util/logging/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "Common SyncSample positions vs. this tracks SyncSample positions: "

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " vs. "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v1, v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/logging/Logger;->finest(Ljava/lang/String;)V

    .line 228
    :cond_4
    :goto_3
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    .line 230
    iget v2, v0, Ldef/abo;->bbp:I

    if-lez v2, :cond_9

    .line 234
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 235
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const-wide/16 v4, -0x1

    move-wide v7, v4

    .line 236
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_5

    goto :goto_7

    .line 237
    :cond_5
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    .line 238
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Long;

    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    cmp-long v13, v7, v4

    if-eqz v13, :cond_7

    sub-long v13, v11, v7

    .line 239
    div-long v13, v13, p3

    iget v4, v0, Ldef/abo;->bbp:I

    int-to-long v4, v4

    cmp-long v15, v13, v4

    if-ltz v15, :cond_6

    goto :goto_6

    :cond_6
    :goto_5
    const-wide/16 v4, -0x1

    goto :goto_4

    .line 240
    :cond_7
    :goto_6
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-wide v7, v11

    goto :goto_5

    :cond_8
    :goto_7
    move-object v8, v1

    goto :goto_8

    :cond_9
    move-object v8, v4

    .line 252
    :goto_8
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v1

    new-array v10, v1, [J

    .line 253
    :goto_9
    array-length v1, v10

    if-lt v6, v1, :cond_a

    return-object v10

    .line 254
    :cond_a
    invoke-interface {v8, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    aput-wide v1, v10, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_9

    .line 187
    :cond_b
    array-length v8, v3

    const/4 v10, 0x0

    const/4 v11, 0x1

    :goto_a
    if-lt v10, v8, :cond_d

    if-eqz v11, :cond_c

    .line 193
    aget-wide v8, v1, v7

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 194
    aget-wide v8, v2, v7

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_c
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    .line 187
    :cond_d
    aget-object v12, v3, v10

    .line 188
    aget-wide v13, v2, v7

    invoke-static {v12, v13, v14}, Ljava/util/Arrays;->binarySearch([JJ)I

    move-result v12

    if-ltz v12, :cond_e

    const/4 v12, 0x1

    goto :goto_b

    :cond_e
    const/4 v12, 0x0

    :goto_b
    and-int/2addr v11, v12

    add-int/lit8 v10, v10, 0x1

    goto :goto_a
.end method

.method public b(Ldef/abf;)[J
    .locals 16

    move-object/from16 v6, p0

    move-object/from16 v0, p1

    const-string v1, "vide"

    .line 78
    invoke-interface/range {p1 .. p1}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 79
    invoke-interface/range {p1 .. p1}, Ldef/abf;->JK()[J

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface/range {p1 .. p1}, Ldef/abf;->JK()[J

    move-result-object v1

    array-length v1, v1

    if-lez v1, :cond_0

    .line 80
    iget-object v1, v6, Ldef/abo;->bbq:Ldef/abb;

    invoke-static {v1, v0}, Ldef/abo;->g(Ldef/abb;Ldef/abf;)Ljava/util/List;

    move-result-object v1

    .line 81
    invoke-interface/range {p1 .. p1}, Ldef/abf;->JK()[J

    move-result-object v2

    iget-object v3, v6, Ldef/abo;->bbq:Ldef/abb;

    invoke-static {v0, v3}, Ldef/abo;->g(Ldef/abf;Ldef/abb;)[J

    move-result-object v3

    invoke-interface/range {p1 .. p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    invoke-virtual {v0}, Ldef/abg;->CE()J

    move-result-wide v4

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [[J

    invoke-interface {v1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, [[J

    move-object/from16 v0, p0

    move-object v1, v2

    move-object v2, v3

    move-wide v3, v4

    move-object v5, v7

    invoke-virtual/range {v0 .. v5}, Ldef/abo;->a([J[JJ[[J)[J

    move-result-object v0

    return-object v0

    .line 83
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Video Tracks need sync samples. Only tracks other than video may have no sync samples."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    const-string v1, "soun"

    .line 85
    invoke-interface/range {p1 .. p1}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-wide/16 v2, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_b

    .line 86
    iget-object v1, v6, Ldef/abo;->bbr:Ldef/abf;

    if-nez v1, :cond_4

    .line 87
    iget-object v1, v6, Ldef/abo;->bbq:Ldef/abb;

    invoke-virtual {v1}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_3

    goto :goto_1

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldef/abf;

    .line 88
    invoke-interface {v5}, Ldef/abf;->JK()[J

    move-result-object v7

    if-eqz v7, :cond_2

    const-string v7, "vide"

    invoke-interface {v5}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v5}, Ldef/abf;->JK()[J

    move-result-object v7

    array-length v7, v7

    if-lez v7, :cond_2

    .line 89
    iput-object v5, v6, Ldef/abo;->bbr:Ldef/abf;

    goto :goto_0

    .line 93
    :cond_4
    :goto_1
    iget-object v1, v6, Ldef/abo;->bbr:Ldef/abf;

    if-eqz v1, :cond_a

    .line 96
    iget-object v1, v6, Ldef/abo;->bbr:Ldef/abf;

    invoke-virtual {v6, v1}, Ldef/abo;->b(Ldef/abf;)[J

    move-result-object v1

    .line 98
    iget-object v5, v6, Ldef/abo;->bbr:Ldef/abf;

    invoke-interface {v5}, Ldef/abf;->JY()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    .line 100
    array-length v7, v1

    new-array v7, v7, [J

    const-wide/32 v8, 0x2ee00

    .line 102
    iget-object v10, v6, Ldef/abo;->bbq:Ldef/abb;

    invoke-virtual {v10}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_5
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-nez v11, :cond_6

    goto :goto_3

    :cond_6
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ldef/abf;

    .line 103
    invoke-static/range {p1 .. p1}, Ldef/abo;->c(Ldef/abf;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11}, Ldef/abo;->c(Ldef/abf;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_5

    .line 104
    invoke-interface {v11}, Ldef/abf;->Dk()Ldef/uk;

    move-result-object v12

    invoke-virtual {v12}, Ldef/uk;->Dh()Ldef/we;

    move-result-object v12

    check-cast v12, Ldef/wg;

    .line 105
    invoke-virtual {v12}, Ldef/wg;->Ei()J

    move-result-wide v13

    cmp-long v15, v13, v8

    if-gez v15, :cond_5

    .line 106
    invoke-virtual {v12}, Ldef/wg;->Ei()J

    move-result-wide v12

    .line 107
    invoke-interface {v11}, Ldef/abf;->JY()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    int-to-long v8, v8

    long-to-double v8, v8

    int-to-double v14, v5

    .line 108
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    div-double v14, v8, v14

    .line 110
    invoke-interface {v11}, Ldef/abf;->JZ()[J

    move-result-object v5

    aget-wide v8, v5, v4

    const/4 v5, 0x0

    .line 112
    :goto_2
    array-length v10, v7

    if-lt v5, v10, :cond_9

    move-wide v8, v12

    .line 121
    :goto_3
    invoke-interface/range {p1 .. p1}, Ldef/abf;->Dk()Ldef/uk;

    move-result-object v1

    invoke-virtual {v1}, Ldef/uk;->Dh()Ldef/we;

    move-result-object v1

    check-cast v1, Ldef/wg;

    .line 123
    invoke-interface/range {p1 .. p1}, Ldef/abf;->JZ()[J

    move-result-object v0

    aget-wide v2, v0, v4

    .line 124
    invoke-virtual {v1}, Ldef/wg;->Ei()J

    move-result-wide v0

    long-to-double v0, v0

    long-to-double v8, v8

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v8

    .line 125
    invoke-static {v0, v1}, Ljava/lang/Math;->rint(D)D

    move-result-wide v8

    cmpl-double v5, v0, v8

    if-nez v5, :cond_8

    .line 128
    :goto_4
    array-length v5, v7

    if-lt v4, v5, :cond_7

    return-object v7

    :cond_7
    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    .line 129
    aget-wide v10, v7, v4

    long-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v10, v10, v0

    long-to-double v12, v2

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v10, v12

    add-double/2addr v10, v8

    double-to-long v8, v10

    aput-wide v8, v7, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 126
    :cond_8
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Sample rates must be a multiple of the lowest sample rate to create a correct file!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 113
    :cond_9
    aget-wide v10, v1, v5

    sub-long/2addr v10, v2

    long-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v10, v10, v14

    long-to-double v2, v8

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v10, v10, v2

    invoke-static {v10, v11}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-long v2, v2

    .line 114
    aput-wide v2, v7, v5

    add-int/lit8 v5, v5, 0x1

    const-wide/16 v2, 0x1

    goto :goto_2

    .line 133
    :cond_a
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "There was absolutely no Track with sync samples. I can\'t work with that!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 136
    :cond_b
    iget-object v1, v6, Ldef/abo;->bbq:Ldef/abb;

    invoke-virtual {v1}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/abf;

    .line 137
    invoke-interface {v2}, Ldef/abf;->JK()[J

    move-result-object v3

    if-eqz v3, :cond_c

    invoke-interface {v2}, Ldef/abf;->JK()[J

    move-result-object v3

    array-length v3, v3

    if-lez v3, :cond_c

    .line 138
    invoke-virtual {v6, v2}, Ldef/abo;->b(Ldef/abf;)[J

    move-result-object v3

    .line 139
    invoke-interface {v2}, Ldef/abf;->JY()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 141
    array-length v2, v3

    new-array v2, v2, [J

    .line 142
    invoke-interface/range {p1 .. p1}, Ldef/abf;->JY()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v7, v0

    long-to-double v7, v7

    int-to-double v0, v1

    .line 143
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v7, v0

    .line 145
    :goto_5
    array-length v0, v2

    if-lt v4, v0, :cond_d

    return-object v2

    .line 146
    :cond_d
    aget-wide v0, v3, v4

    const-wide/16 v9, 0x1

    sub-long/2addr v0, v9

    long-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v7

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-long v0, v0

    add-long/2addr v0, v9

    .line 147
    aput-wide v0, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 153
    :cond_e
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "There was absolutely no Track with sync samples. I can\'t work with that!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
