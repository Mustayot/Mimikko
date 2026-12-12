.class public Ldef/abj;
.super Ljava/lang/Object;
.source "DefaultMp4Builder.java"

# interfaces
.implements Ldef/abm;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/abj$a;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z

.field private static aKc:Ljava/util/logging/Logger;


# instance fields
.field baY:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ldef/ur;",
            ">;"
        }
    .end annotation
.end field

.field baZ:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ldef/bmq;",
            ">;"
        }
    .end annotation
.end field

.field bba:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ldef/abf;",
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;>;"
        }
    .end annotation
.end field

.field bbb:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ldef/abf;",
            "[J>;"
        }
    .end annotation
.end field

.field private bbc:Ldef/abk;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 52
    const-class v0, Ldef/abj;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Ldef/abj;->aKc:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldef/abj;->baY:Ljava/util/Set;

    .line 54
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldef/abj;->baZ:Ljava/util/Set;

    .line 55
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldef/abj;->bba:Ljava/util/HashMap;

    .line 56
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldef/abj;->bbb:Ljava/util/HashMap;

    return-void
.end method

.method private static h([J)J
    .locals 6

    .line 69
    array-length v0, p0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    if-lt v3, v0, :cond_0

    return-wide v1

    :cond_0
    aget-wide v4, p0, v3

    add-long/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method private static m([I)J
    .locals 6

    .line 61
    array-length v0, p0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    if-lt v3, v0, :cond_0

    return-wide v1

    :cond_0
    aget v4, p0, v3

    int-to-long v4, v4

    add-long/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method public static o(JJ)J
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-nez v2, :cond_0

    return-wide p0

    .line 79
    :cond_0
    rem-long/2addr p0, p2

    invoke-static {p2, p3, p0, p1}, Ldef/abj;->o(JJ)J

    move-result-wide p0

    return-wide p0
.end method


# virtual methods
.method protected a(Ldef/abf;Ldef/abb;)Ldef/sv;
    .locals 12

    .line 329
    invoke-interface {p1}, Ldef/abf;->JN()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ldef/abf;->JN()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 330
    new-instance v0, Ldef/tj;

    invoke-direct {v0}, Ldef/tj;-><init>()V

    const/4 v1, 0x1

    .line 331
    invoke-virtual {v0, v1}, Ldef/tj;->setVersion(I)V

    .line 332
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 334
    invoke-interface {p1}, Ldef/abf;->JN()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 341
    invoke-virtual {v0, v9}, Ldef/tj;->D(Ljava/util/List;)V

    .line 342
    new-instance p1, Ldef/ti;

    invoke-direct {p1}, Ldef/ti;-><init>()V

    .line 343
    invoke-virtual {p1, v0}, Ldef/ti;->b(Ldef/sv;)V

    return-object p1

    .line 334
    :cond_0
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/aba;

    .line 335
    new-instance v11, Ldef/tj$a;

    .line 336
    invoke-virtual {v1}, Ldef/aba;->JW()D

    move-result-wide v2

    invoke-virtual {p2}, Ldef/abb;->CE()J

    move-result-wide v4

    long-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    .line 337
    invoke-virtual {v1}, Ldef/aba;->Ck()J

    move-result-wide v5

    invoke-interface {p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v2

    invoke-virtual {v2}, Ldef/abg;->CE()J

    move-result-wide v7

    mul-long v5, v5, v7

    invoke-virtual {v1}, Ldef/aba;->JV()J

    move-result-wide v7

    div-long/2addr v5, v7

    .line 338
    invoke-virtual {v1}, Ldef/aba;->Cl()D

    move-result-wide v7

    move-object v1, v11

    move-object v2, v0

    invoke-direct/range {v1 .. v8}, Ldef/tj$a;-><init>(Ldef/tj;JJD)V

    .line 335
    invoke-interface {v9, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public a(Ldef/abb;)Ldef/tb;
    .locals 11

    .line 90
    iget-object v0, p0, Ldef/abj;->bbc:Ldef/abk;

    if-nez v0, :cond_0

    .line 91
    new-instance v0, Ldef/abp;

    const/4 v1, 0x2

    invoke-direct {v0, p1, v1}, Ldef/abp;-><init>(Ldef/abb;I)V

    iput-object v0, p0, Ldef/abj;->bbc:Ldef/abk;

    .line 93
    :cond_0
    sget-object v0, Ldef/abj;->aKc:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Creating movie "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 94
    invoke-virtual {p1}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 107
    new-instance v1, Ldef/aao;

    invoke-direct {v1}, Ldef/aao;-><init>()V

    .line 109
    invoke-virtual {p0, p1}, Ldef/abj;->b(Ldef/abb;)Ldef/tk;

    move-result-object v0

    invoke-virtual {v1, v0}, Ldef/aao;->b(Ldef/sv;)V

    .line 111
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 112
    invoke-virtual {p1}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_9

    .line 115
    invoke-virtual {p0, p1, v6}, Ldef/abj;->a(Ldef/abb;Ljava/util/Map;)Ldef/tz;

    move-result-object v0

    .line 116
    invoke-virtual {v1, v0}, Ldef/aao;->b(Ldef/sv;)V

    const-string v3, "trak/mdia/minf/stbl/stsz"

    .line 117
    invoke-static {v0, v3}, Ldef/ahf;->c(Ldef/sv;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    const-wide/16 v3, 0x0

    .line 120
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-wide v7, v3

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_8

    .line 125
    new-instance v0, Ldef/abj$a;

    const/4 v9, 0x0

    move-object v3, v0

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v3 .. v9}, Ldef/abj$a;-><init>(Ldef/abj;Ldef/abb;Ljava/util/Map;JLdef/abj$a;)V

    .line 126
    invoke-virtual {v1, v0}, Ldef/aao;->b(Ldef/sv;)V

    .line 132
    invoke-virtual {v0}, Ldef/abj$a;->Kc()J

    move-result-wide v3

    .line 133
    iget-object p1, p0, Ldef/abj;->baY:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_6

    .line 139
    iget-object p1, p0, Ldef/abj;->baZ:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    return-object v1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bmq;

    .line 140
    invoke-virtual {v0}, Ldef/bmq;->getSize()J

    move-result-wide v3

    const-wide/16 v5, 0x2c

    add-long/2addr v3, v5

    move-object v6, v0

    .line 146
    :goto_5
    move-object v5, v6

    check-cast v5, Ldef/sv;

    invoke-interface {v5}, Ldef/sv;->BV()Ldef/tb;

    move-result-object v7

    .line 148
    move-object v5, v7

    check-cast v5, Ldef/tb;

    invoke-interface {v5}, Ldef/tb;->Ch()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_6
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_7

    :cond_2
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldef/sv;

    if-ne v5, v6, :cond_5

    .line 155
    :goto_7
    instance-of v5, v7, Ldef/sv;

    if-nez v5, :cond_4

    .line 157
    invoke-virtual {v0}, Ldef/bmq;->aDs()[J

    move-result-object v5

    const/4 v6, 0x0

    .line 158
    :goto_8
    array-length v7, v5

    if-lt v6, v7, :cond_3

    .line 162
    invoke-virtual {v0, v5}, Ldef/bmq;->i([J)V

    goto :goto_4

    .line 159
    :cond_3
    aget-wide v7, v5, v6

    add-long/2addr v7, v3

    aput-wide v7, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    :cond_4
    move-object v6, v7

    goto :goto_5

    .line 152
    :cond_5
    invoke-interface {v5}, Ldef/sv;->getSize()J

    move-result-wide v9

    add-long/2addr v3, v9

    goto :goto_6

    .line 133
    :cond_6
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/ur;

    .line 134
    invoke-virtual {p1}, Ldef/ur;->BX()[J

    move-result-object v9

    const/4 p1, 0x0

    .line 135
    :goto_9
    array-length v0, v9

    if-lt p1, v0, :cond_7

    goto :goto_3

    .line 136
    :cond_7
    aget-wide v6, v9, p1

    add-long/2addr v6, v3

    aput-wide v6, v9, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_9

    .line 120
    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/ul;

    .line 121
    invoke-virtual {v3}, Ldef/ul;->Dj()[J

    move-result-object v3

    invoke-static {v3}, Ldef/abj;->h([J)J

    move-result-wide v3

    add-long/2addr v7, v3

    goto/16 :goto_2

    .line 112
    :cond_9
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/abf;

    .line 113
    invoke-virtual {p0, v0, p1}, Ldef/abj;->b(Ldef/abf;Ldef/abb;)[I

    move-result-object v4

    invoke-interface {v6, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1

    .line 94
    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/abf;

    .line 96
    invoke-interface {v1}, Ldef/abf;->JY()Ljava/util/List;

    move-result-object v3

    .line 97
    invoke-virtual {p0, v1, v3}, Ldef/abj;->a(Ldef/abf;Ljava/util/List;)Ljava/util/List;

    .line 98
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [J

    .line 99
    :goto_a
    array-length v5, v4

    if-lt v2, v5, :cond_b

    .line 103
    iget-object v2, p0, Ldef/abj;->bbb:Ljava/util/HashMap;

    invoke-virtual {v2, v1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 100
    :cond_b
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldef/abd;

    .line 101
    invoke-interface {v5}, Ldef/abd;->getSize()J

    move-result-wide v5

    aput-wide v5, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_a
.end method

.method protected a(Ldef/abb;Ljava/util/Map;)Ldef/tz;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/abb;",
            "Ljava/util/Map<",
            "Ldef/abf;",
            "[I>;)",
            "Ldef/tz;"
        }
    .end annotation

    .line 184
    new-instance v0, Ldef/tz;

    invoke-direct {v0}, Ldef/tz;-><init>()V

    .line 185
    new-instance v1, Ldef/ua;

    invoke-direct {v1}, Ldef/ua;-><init>()V

    .line 187
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ldef/ua;->setCreationTime(Ljava/util/Date;)V

    .line 188
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ldef/ua;->b(Ljava/util/Date;)V

    .line 189
    invoke-virtual/range {p1 .. p1}, Ldef/abb;->CK()Ldef/ahe;

    move-result-object v2

    invoke-virtual {v1, v2}, Ldef/ua;->a(Ldef/ahe;)V

    .line 190
    invoke-virtual/range {p0 .. p1}, Ldef/abj;->d(Ldef/abb;)J

    move-result-wide v2

    .line 193
    invoke-virtual/range {p1 .. p1}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const-wide/16 v7, 0x0

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_5

    .line 214
    invoke-virtual {v1, v7, v8}, Ldef/ua;->setDuration(J)V

    .line 215
    invoke-virtual {v1, v2, v3}, Ldef/ua;->ai(J)V

    .line 218
    invoke-virtual/range {p1 .. p1}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    const-wide/16 v5, 0x0

    :cond_1
    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_4

    const-wide/16 v2, 0x1

    add-long/2addr v5, v2

    .line 221
    invoke-virtual {v1, v5, v6}, Ldef/ua;->aj(J)V

    .line 223
    invoke-virtual {v0, v1}, Ldef/tz;->b(Ldef/sv;)V

    .line 224
    invoke-virtual/range {p1 .. p1}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_3

    .line 228
    invoke-virtual/range {p0 .. p1}, Ldef/abj;->c(Ldef/abb;)Ldef/sv;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 230
    invoke-virtual {v0, v1}, Ldef/tz;->b(Ldef/sv;)V

    :cond_2
    return-object v0

    .line 224
    :cond_3
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/abf;

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    .line 225
    invoke-virtual {v10, v1, v11, v12}, Ldef/abj;->a(Ldef/abf;Ldef/abb;Ljava/util/Map;)Ldef/ux;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/tz;->b(Ldef/sv;)V

    goto :goto_2

    :cond_4
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    .line 218
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/abf;

    .line 219
    invoke-interface {v2}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v3

    invoke-virtual {v3}, Ldef/abg;->DK()J

    move-result-wide v3

    cmp-long v7, v5, v3

    if-gez v7, :cond_1

    invoke-interface {v2}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v2

    invoke-virtual {v2}, Ldef/abg;->DK()J

    move-result-wide v2

    move-wide v5, v2

    goto :goto_1

    :cond_5
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    .line 193
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ldef/abf;

    .line 196
    invoke-interface {v9}, Ldef/abf;->JN()Ljava/util/List;

    move-result-object v13

    if-eqz v13, :cond_8

    invoke-interface {v9}, Ldef/abf;->JN()Ljava/util/List;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_6

    goto :goto_4

    .line 200
    :cond_6
    invoke-interface {v9}, Ldef/abf;->JN()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    const-wide/16 v14, 0x0

    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_7

    .line 203
    invoke-virtual/range {p0 .. p1}, Ldef/abj;->d(Ldef/abb;)J

    move-result-wide v16

    mul-long v14, v14, v16

    goto :goto_5

    .line 200
    :cond_7
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ldef/aba;

    .line 201
    invoke-virtual {v9}, Ldef/aba;->JW()D

    move-result-wide v5

    double-to-long v5, v5

    add-long/2addr v14, v5

    goto :goto_3

    .line 197
    :cond_8
    :goto_4
    invoke-interface {v9}, Ldef/abf;->getDuration()J

    move-result-wide v5

    invoke-virtual/range {p0 .. p1}, Ldef/abj;->d(Ldef/abb;)J

    move-result-wide v13

    mul-long v5, v5, v13

    invoke-interface {v9}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v9

    invoke-virtual {v9}, Ldef/abg;->CE()J

    move-result-wide v13

    div-long/2addr v5, v13

    move-wide v14, v5

    :goto_5
    cmp-long v5, v14, v7

    if-lez v5, :cond_0

    move-wide v7, v14

    goto/16 :goto_0
.end method

.method protected a(Ldef/abf;Ldef/abb;Ljava/util/Map;)Ldef/ux;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/abf;",
            "Ldef/abb;",
            "Ljava/util/Map<",
            "Ldef/abf;",
            "[I>;)",
            "Ldef/ux;"
        }
    .end annotation

    .line 248
    new-instance v0, Ldef/ux;

    invoke-direct {v0}, Ldef/ux;-><init>()V

    .line 249
    new-instance v1, Ldef/uy;

    invoke-direct {v1}, Ldef/uy;-><init>()V

    const/4 v2, 0x1

    .line 251
    invoke-virtual {v1, v2}, Ldef/uy;->setEnabled(Z)V

    .line 252
    invoke-virtual {v1, v2}, Ldef/uy;->bq(Z)V

    .line 253
    invoke-virtual {v1, v2}, Ldef/uy;->br(Z)V

    .line 254
    invoke-virtual {v1, v2}, Ldef/uy;->bs(Z)V

    .line 255
    invoke-interface {p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v3

    invoke-virtual {v3}, Ldef/abg;->CK()Ldef/ahe;

    move-result-object v3

    invoke-virtual {v1, v3}, Ldef/uy;->a(Ldef/ahe;)V

    .line 257
    invoke-interface {p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v3

    invoke-virtual {v3}, Ldef/abg;->getGroup()I

    move-result v3

    invoke-virtual {v1, v3}, Ldef/uy;->dJ(I)V

    .line 258
    invoke-interface {p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v3

    invoke-virtual {v3}, Ldef/abg;->getCreationTime()Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v1, v3}, Ldef/uy;->setCreationTime(Ljava/util/Date;)V

    .line 260
    invoke-interface {p1}, Ldef/abf;->JN()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-interface {p1}, Ldef/abf;->JN()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    const-wide/16 v3, 0x0

    .line 264
    invoke-interface {p1}, Ldef/abf;->JN()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_1

    .line 267
    invoke-interface {p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v5

    invoke-virtual {v5}, Ldef/abg;->CE()J

    move-result-wide v5

    mul-long v3, v3, v5

    invoke-virtual {v1, v3, v4}, Ldef/uy;->setDuration(J)V

    goto :goto_2

    .line 264
    :cond_1
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldef/aba;

    .line 265
    invoke-virtual {v6}, Ldef/aba;->JW()D

    move-result-wide v6

    double-to-long v6, v6

    add-long/2addr v3, v6

    goto :goto_0

    .line 261
    :cond_2
    :goto_1
    invoke-interface {p1}, Ldef/abf;->getDuration()J

    move-result-wide v3

    invoke-virtual {p0, p2}, Ldef/abj;->d(Ldef/abb;)J

    move-result-wide v5

    mul-long v3, v3, v5

    invoke-interface {p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v5

    invoke-virtual {v5}, Ldef/abg;->CE()J

    move-result-wide v5

    div-long/2addr v3, v5

    invoke-virtual {v1, v3, v4}, Ldef/uy;->setDuration(J)V

    .line 271
    :goto_2
    invoke-interface {p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v3

    invoke-virtual {v3}, Ldef/abg;->DM()D

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ldef/uy;->m(D)V

    .line 272
    invoke-interface {p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v3

    invoke-virtual {v3}, Ldef/abg;->cw()D

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ldef/uy;->l(D)V

    .line 273
    invoke-interface {p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v3

    invoke-virtual {v3}, Ldef/abg;->getLayer()I

    move-result v3

    invoke-virtual {v1, v3}, Ldef/uy;->dI(I)V

    .line 274
    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v3}, Ldef/uy;->b(Ljava/util/Date;)V

    .line 275
    invoke-interface {p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v3

    invoke-virtual {v3}, Ldef/abg;->DK()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ldef/uy;->av(J)V

    .line 276
    invoke-interface {p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v3

    invoke-virtual {v3}, Ldef/abg;->getVolume()F

    move-result v3

    invoke-virtual {v1, v3}, Ldef/uy;->setVolume(F)V

    .line 278
    invoke-virtual {v0, v1}, Ldef/ux;->b(Ldef/sv;)V

    .line 280
    invoke-virtual {p0, p1, p2}, Ldef/abj;->a(Ldef/abf;Ldef/abb;)Ldef/sv;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/ux;->b(Ldef/sv;)V

    .line 282
    new-instance v1, Ldef/tv;

    invoke-direct {v1}, Ldef/tv;-><init>()V

    .line 283
    invoke-virtual {v0, v1}, Ldef/ux;->b(Ldef/sv;)V

    .line 284
    new-instance v3, Ldef/tw;

    invoke-direct {v3}, Ldef/tw;-><init>()V

    .line 285
    invoke-interface {p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v4

    invoke-virtual {v4}, Ldef/abg;->getCreationTime()Ljava/util/Date;

    move-result-object v4

    invoke-virtual {v3, v4}, Ldef/tw;->setCreationTime(Ljava/util/Date;)V

    .line 286
    invoke-interface {p1}, Ldef/abf;->getDuration()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ldef/tw;->setDuration(J)V

    .line 287
    invoke-interface {p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v4

    invoke-virtual {v4}, Ldef/abg;->CE()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ldef/tw;->ai(J)V

    .line 288
    invoke-interface {p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v4

    invoke-virtual {v4}, Ldef/abg;->getLanguage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ldef/tw;->setLanguage(Ljava/lang/String;)V

    .line 289
    invoke-virtual {v1, v3}, Ldef/tv;->b(Ldef/sv;)V

    .line 290
    new-instance v3, Ldef/tp;

    invoke-direct {v3}, Ldef/tp;-><init>()V

    .line 291
    invoke-virtual {v1, v3}, Ldef/tv;->b(Ldef/sv;)V

    .line 293
    invoke-interface {p1}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ldef/tp;->bt(Ljava/lang/String;)V

    .line 295
    new-instance v3, Ldef/tx;

    invoke-direct {v3}, Ldef/tx;-><init>()V

    .line 296
    invoke-interface {p1}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v4

    const-string v5, "vide"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 297
    new-instance v4, Ldef/ve;

    invoke-direct {v4}, Ldef/ve;-><init>()V

    invoke-virtual {v3, v4}, Ldef/tx;->b(Ldef/sv;)V

    goto :goto_3

    .line 298
    :cond_3
    invoke-interface {p1}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v4

    const-string v5, "soun"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 299
    new-instance v4, Ldef/uq;

    invoke-direct {v4}, Ldef/uq;-><init>()V

    invoke-virtual {v3, v4}, Ldef/tx;->b(Ldef/sv;)V

    goto :goto_3

    .line 300
    :cond_4
    invoke-interface {p1}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v4

    const-string v5, "text"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 301
    new-instance v4, Ldef/ub;

    invoke-direct {v4}, Ldef/ub;-><init>()V

    invoke-virtual {v3, v4}, Ldef/tx;->b(Ldef/sv;)V

    goto :goto_3

    .line 302
    :cond_5
    invoke-interface {p1}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v4

    const-string v5, "subt"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 303
    new-instance v4, Ldef/ut;

    invoke-direct {v4}, Ldef/ut;-><init>()V

    invoke-virtual {v3, v4}, Ldef/tx;->b(Ldef/sv;)V

    goto :goto_3

    .line 304
    :cond_6
    invoke-interface {p1}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v4

    const-string v5, "hint"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 305
    new-instance v4, Ldef/tq;

    invoke-direct {v4}, Ldef/tq;-><init>()V

    invoke-virtual {v3, v4}, Ldef/tx;->b(Ldef/sv;)V

    goto :goto_3

    .line 306
    :cond_7
    invoke-interface {p1}, Ldef/abf;->getHandler()Ljava/lang/String;

    move-result-object v4

    const-string v5, "sbtl"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 307
    new-instance v4, Ldef/ub;

    invoke-direct {v4}, Ldef/ub;-><init>()V

    invoke-virtual {v3, v4}, Ldef/tx;->b(Ldef/sv;)V

    .line 312
    :cond_8
    :goto_3
    new-instance v4, Ldef/tf;

    invoke-direct {v4}, Ldef/tf;-><init>()V

    .line 313
    new-instance v5, Ldef/tg;

    invoke-direct {v5}, Ldef/tg;-><init>()V

    .line 314
    invoke-virtual {v4, v5}, Ldef/tf;->b(Ldef/sv;)V

    .line 315
    new-instance v6, Ldef/td;

    invoke-direct {v6}, Ldef/td;-><init>()V

    .line 316
    invoke-virtual {v6, v2}, Ldef/td;->setFlags(I)V

    .line 317
    invoke-virtual {v5, v6}, Ldef/tg;->b(Ldef/sv;)V

    .line 318
    invoke-virtual {v3, v4}, Ldef/tx;->b(Ldef/sv;)V

    .line 321
    invoke-virtual {p0, p1, p2, p3}, Ldef/abj;->b(Ldef/abf;Ldef/abb;Ljava/util/Map;)Ldef/sv;

    move-result-object p1

    .line 322
    invoke-virtual {v3, p1}, Ldef/tx;->b(Ldef/sv;)V

    .line 323
    invoke-virtual {v1, v3}, Ldef/tv;->b(Ldef/sv;)V

    return-object v0
.end method

.method protected a(Ldef/abf;Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/abf;",
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;)",
            "Ljava/util/List<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation

    .line 170
    iget-object v0, p0, Ldef/abj;->bba:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method protected a(Lcom/googlecode/mp4parser/authoring/tracks/h;Ldef/um;[I)V
    .locals 16

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    .line 415
    new-instance v2, Ldef/bmr;

    invoke-direct {v2}, Ldef/bmr;-><init>()V

    const-string v3, "cenc"

    .line 417
    invoke-virtual {v2, v3}, Ldef/bmr;->lS(Ljava/lang/String;)V

    const/4 v3, 0x1

    .line 418
    invoke-virtual {v2, v3}, Ldef/bmr;->setFlags(I)V

    .line 419
    invoke-interface/range {p1 .. p1}, Lcom/googlecode/mp4parser/authoring/tracks/h;->JR()Ljava/util/List;

    move-result-object v3

    .line 420
    invoke-interface/range {p1 .. p1}, Lcom/googlecode/mp4parser/authoring/tracks/h;->JQ()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 421
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [S

    const/4 v6, 0x0

    .line 422
    :goto_0
    array-length v7, v4

    if-lt v6, v7, :cond_0

    .line 425
    invoke-virtual {v2, v4}, Ldef/bmr;->c([S)V

    goto :goto_1

    .line 423
    :cond_0
    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldef/bni;

    invoke-virtual {v7}, Ldef/bni;->getSize()I

    move-result v7

    int-to-short v7, v7

    aput-short v7, v4, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    const/16 v4, 0x8

    .line 427
    invoke-virtual {v2, v4}, Ldef/bmr;->pA(I)V

    .line 428
    invoke-interface/range {p1 .. p1}, Lcom/googlecode/mp4parser/authoring/tracks/h;->JY()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v2, v4}, Ldef/bmr;->pB(I)V

    .line 431
    :goto_1
    new-instance v4, Ldef/bmq;

    invoke-direct {v4}, Ldef/bmq;-><init>()V

    .line 432
    new-instance v6, Ldef/aeo;

    invoke-direct {v6}, Ldef/aeo;-><init>()V

    .line 433
    invoke-interface/range {p1 .. p1}, Lcom/googlecode/mp4parser/authoring/tracks/h;->JQ()Z

    move-result v7

    invoke-virtual {v6, v7}, Ldef/aeo;->bR(Z)V

    .line 434
    invoke-virtual {v6, v3}, Ldef/aeo;->D(Ljava/util/List;)V

    .line 436
    invoke-virtual {v6}, Ldef/aeo;->KO()I

    move-result v7

    int-to-long v7, v7

    .line 438
    array-length v9, v1

    new-array v9, v9, [J

    move-wide v10, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 441
    :goto_2
    array-length v12, v1

    if-lt v7, v12, :cond_2

    .line 447
    invoke-virtual {v4, v9}, Ldef/bmq;->i([J)V

    .line 449
    invoke-virtual {v0, v2}, Ldef/um;->b(Ldef/sv;)V

    .line 450
    invoke-virtual {v0, v4}, Ldef/um;->b(Ldef/sv;)V

    .line 451
    invoke-virtual {v0, v6}, Ldef/um;->b(Ldef/sv;)V

    move-object/from16 v12, p0

    .line 452
    iget-object v0, v12, Ldef/abj;->baZ:Ljava/util/Set;

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void

    :cond_2
    move-object/from16 v12, p0

    .line 442
    aput-wide v10, v9, v7

    move v13, v8

    const/4 v8, 0x0

    .line 443
    :goto_3
    aget v14, v1, v7

    if-lt v8, v14, :cond_3

    add-int/lit8 v7, v7, 0x1

    move v8, v13

    goto :goto_2

    :cond_3
    add-int/lit8 v14, v13, 0x1

    .line 444
    invoke-interface {v3, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ldef/bni;

    invoke-virtual {v13}, Ldef/bni;->getSize()I

    move-result v13

    move-object v15, v6

    int-to-long v5, v13

    add-long/2addr v10, v5

    add-int/lit8 v8, v8, 0x1

    move v13, v14

    move-object v6, v15

    goto :goto_3
.end method

.method protected a(Ldef/abf;Ldef/abb;Ljava/util/Map;Ldef/um;)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/abf;",
            "Ldef/abb;",
            "Ljava/util/Map<",
            "Ldef/abf;",
            "[I>;",
            "Ldef/um;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    .line 462
    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    .line 468
    new-instance v4, Ldef/ur;

    invoke-direct {v4}, Ldef/ur;-><init>()V

    .line 469
    iget-object v5, v0, Ldef/abj;->baY:Ljava/util/Set;

    invoke-interface {v5, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 471
    array-length v5, v3

    new-array v5, v5, [J

    .line 473
    sget-object v6, Ldef/abj;->aKc:Ljava/util/logging/Logger;

    sget-object v7, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v6, v7}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 474
    sget-object v6, Ldef/abj;->aKc:Ljava/util/logging/Logger;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Calculating chunk offsets for track_"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface/range {p1 .. p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v8

    invoke-virtual {v8}, Ldef/abg;->DK()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    :cond_0
    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    .line 478
    :goto_0
    array-length v12, v3

    if-lt v9, v12, :cond_1

    .line 502
    invoke-virtual {v4, v5}, Ldef/ur;->e([J)V

    move-object/from16 v12, p4

    .line 503
    invoke-virtual {v12, v4}, Ldef/um;->b(Ldef/sv;)V

    return-void

    :cond_1
    move-object/from16 v12, p4

    .line 482
    sget-object v13, Ldef/abj;->aKc:Ljava/util/logging/Logger;

    sget-object v14, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    invoke-virtual {v13, v14}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v13

    if-eqz v13, :cond_2

    .line 483
    sget-object v13, Ldef/abj;->aKc:Ljava/util/logging/Logger;

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "Calculating chunk offsets for track_"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface/range {p1 .. p1}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v15

    invoke-virtual {v15}, Ldef/abg;->DK()J

    move-result-wide v6

    invoke-virtual {v14, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " chunk "

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v13, v6}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    .line 485
    :cond_2
    invoke-virtual/range {p2 .. p2}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_3

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_3
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldef/abf;

    .line 486
    sget-object v8, Ldef/abj;->aKc:Ljava/util/logging/Logger;

    sget-object v13, Ljava/util/logging/Level;->FINEST:Ljava/util/logging/Level;

    invoke-virtual {v8, v13}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 487
    sget-object v8, Ldef/abj;->aKc:Ljava/util/logging/Logger;

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "Adding offsets of track_"

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v7}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v14

    invoke-virtual {v14}, Ldef/abg;->DK()J

    move-result-wide v14

    invoke-virtual {v13, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/util/logging/Logger;->finest(Ljava/lang/String;)V

    .line 489
    :cond_4
    invoke-interface {v2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [I

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    :goto_2
    if-lt v13, v9, :cond_7

    if-ne v7, v1, :cond_5

    .line 495
    aput-wide v10, v5, v9

    .line 497
    :cond_5
    invoke-static {v14, v15}, Ldef/agv;->bA(J)I

    move-result v13

    :goto_3
    int-to-long v1, v13

    move-object/from16 v16, v3

    aget v3, v8, v9

    move-object/from16 v17, v4

    int-to-long v3, v3

    add-long/2addr v3, v14

    cmp-long v18, v1, v3

    if-ltz v18, :cond_6

    move-object/from16 v3, v16

    move-object/from16 v4, v17

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    goto :goto_1

    .line 498
    :cond_6
    iget-object v1, v0, Ldef/abj;->bbb:Ljava/util/HashMap;

    invoke-virtual {v1, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    aget-wide v2, v1, v13

    add-long/2addr v10, v2

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v3, v16

    move-object/from16 v4, v17

    goto :goto_3

    :cond_7
    move-object/from16 v16, v3

    move-object/from16 v17, v4

    .line 492
    aget v1, v8, v13

    int-to-long v1, v1

    add-long/2addr v14, v1

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    goto :goto_2
.end method

.method protected a(Ldef/abf;Ldef/um;)V
    .locals 1

    .line 408
    invoke-interface {p1}, Ldef/abf;->JM()Ldef/us;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 409
    invoke-interface {p1}, Ldef/abf;->JM()Ldef/us;

    move-result-object p1

    invoke-virtual {p2, p1}, Ldef/um;->b(Ldef/sv;)V

    :cond_0
    return-void
.end method

.method protected a(Ldef/abf;Ljava/util/Map;Ldef/um;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/abf;",
            "Ljava/util/Map<",
            "Ldef/abf;",
            "[I>;",
            "Ldef/um;",
            ")V"
        }
    .end annotation

    .line 514
    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    .line 516
    new-instance p2, Ldef/un;

    invoke-direct {p2}, Ldef/un;-><init>()V

    .line 517
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {p2, v0}, Ldef/un;->D(Ljava/util/List;)V

    const-wide/32 v0, -0x80000000

    const/4 v2, 0x0

    .line 519
    :goto_0
    array-length v3, p1

    if-lt v2, v3, :cond_0

    .line 529
    invoke-virtual {p3, p2}, Ldef/um;->b(Ldef/sv;)V

    return-void

    .line 524
    :cond_0
    aget v3, p1, v2

    int-to-long v3, v3

    cmp-long v5, v0, v3

    if-eqz v5, :cond_1

    .line 525
    invoke-virtual {p2}, Ldef/un;->Cg()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ldef/un$a;

    add-int/lit8 v3, v2, 0x1

    int-to-long v4, v3

    aget v3, p1, v2

    int-to-long v6, v3

    const-wide/16 v8, 0x1

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Ldef/un$a;-><init>(JJJ)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 526
    aget v0, p1, v2

    int-to-long v0, v0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public a(Ldef/abk;)V
    .locals 0

    .line 83
    iput-object p1, p0, Ldef/abj;->bbc:Ldef/abk;

    return-void
.end method

.method protected b(Ldef/abf;Ldef/abb;Ljava/util/Map;)Ldef/sv;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/abf;",
            "Ldef/abb;",
            "Ljava/util/Map<",
            "Ldef/abf;",
            "[I>;)",
            "Ldef/sv;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    .line 351
    new-instance v3, Ldef/um;

    invoke-direct {v3}, Ldef/um;-><init>()V

    .line 353
    invoke-virtual {v0, v1, v3}, Ldef/abj;->b(Ldef/abf;Ldef/um;)V

    .line 354
    invoke-virtual {v0, v1, v3}, Ldef/abj;->g(Ldef/abf;Ldef/um;)V

    .line 355
    invoke-virtual {v0, v1, v3}, Ldef/abj;->f(Ldef/abf;Ldef/um;)V

    .line 356
    invoke-virtual {v0, v1, v3}, Ldef/abj;->e(Ldef/abf;Ldef/um;)V

    .line 357
    invoke-virtual {v0, v1, v3}, Ldef/abj;->d(Ldef/abf;Ldef/um;)V

    .line 358
    invoke-virtual {v0, v1, v2, v3}, Ldef/abj;->a(Ldef/abf;Ljava/util/Map;Ldef/um;)V

    .line 359
    invoke-virtual {v0, v1, v3}, Ldef/abj;->c(Ldef/abf;Ldef/um;)V

    move-object/from16 v4, p2

    .line 360
    invoke-virtual {v0, v1, v4, v2, v3}, Ldef/abj;->a(Ldef/abf;Ldef/abb;Ljava/util/Map;Ldef/um;)V

    .line 362
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 363
    invoke-interface/range {p1 .. p1}, Ldef/abf;->JO()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_7

    .line 372
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1

    .line 399
    instance-of v4, v1, Lcom/googlecode/mp4parser/authoring/tracks/h;

    if-eqz v4, :cond_0

    .line 400
    move-object v4, v1

    check-cast v4, Lcom/googlecode/mp4parser/authoring/tracks/h;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    invoke-virtual {v0, v4, v3, v2}, Ldef/abj;->a(Lcom/googlecode/mp4parser/authoring/tracks/h;Ldef/um;[I)V

    .line 402
    :cond_0
    invoke-virtual {v0, v1, v3}, Ldef/abj;->a(Ldef/abf;Ldef/um;)V

    return-object v3

    .line 372
    :cond_1
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Ljava/util/Map$Entry;

    .line 373
    new-instance v8, Ldef/afn;

    invoke-direct {v8}, Ldef/afn;-><init>()V

    .line 374
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 375
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-virtual {v8, v5}, Ldef/afn;->T(Ljava/util/List;)V

    .line 376
    new-instance v9, Ldef/afo;

    invoke-direct {v9}, Ldef/afo;-><init>()V

    .line 377
    invoke-virtual {v9, v4}, Ldef/afo;->cZ(Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v10, 0x0

    move-object v12, v4

    const/4 v11, 0x0

    .line 379
    :goto_2
    invoke-interface/range {p1 .. p1}, Ldef/abf;->JY()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-lt v11, v4, :cond_2

    .line 395
    invoke-virtual {v3, v8}, Ldef/um;->b(Ldef/sv;)V

    .line 396
    invoke-virtual {v3, v9}, Ldef/um;->b(Ldef/sv;)V

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 381
    :goto_3
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v13

    if-lt v4, v13, :cond_5

    const-wide/16 v13, 0x1

    if-eqz v12, :cond_4

    .line 388
    invoke-virtual {v12}, Ldef/afo$a;->NH()I

    move-result v4

    if-eq v4, v5, :cond_3

    goto :goto_4

    .line 392
    :cond_3
    invoke-virtual {v12}, Ldef/afo$a;->Di()J

    move-result-wide v4

    add-long/2addr v4, v13

    invoke-virtual {v12, v4, v5}, Ldef/afo$a;->bu(J)V

    goto :goto_5

    .line 389
    :cond_4
    :goto_4
    new-instance v4, Ldef/afo$a;

    invoke-direct {v4, v13, v14, v5}, Ldef/afo$a;-><init>(JI)V

    .line 390
    invoke-virtual {v9}, Ldef/afo;->Cg()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v12, v4

    :goto_5
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 382
    :cond_5
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    invoke-interface {v13, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ldef/afk;

    .line 383
    invoke-interface/range {p1 .. p1}, Ldef/abf;->JO()Ljava/util/Map;

    move-result-object v14

    invoke-interface {v14, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [J

    int-to-long v14, v11

    .line 384
    invoke-static {v13, v14, v15}, Ljava/util/Arrays;->binarySearch([JJ)I

    move-result v13

    if-ltz v13, :cond_6

    add-int/lit8 v5, v4, 0x1

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 363
    :cond_7
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 364
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldef/afk;

    invoke-virtual {v7}, Ldef/afk;->getType()Ljava/lang/String;

    move-result-object v7

    .line 365
    invoke-interface {v4, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    if-nez v8, :cond_8

    .line 367
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 368
    invoke-interface {v4, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 370
    :cond_8
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldef/afk;

    invoke-interface {v8, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0
.end method

.method protected b(Ldef/abb;)Ldef/tk;
    .locals 4

    .line 174
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    const-string v0, "isom"

    .line 176
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v0, "iso2"

    .line 177
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v0, "avc1"

    .line 178
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 180
    new-instance v0, Ldef/tk;

    const-string v1, "isom"

    const-wide/16 v2, 0x0

    invoke-direct {v0, v1, v2, v3, p1}, Ldef/tk;-><init>(Ljava/lang/String;JLjava/util/List;)V

    return-object v0
.end method

.method protected b(Ldef/abf;Ldef/um;)V
    .locals 0

    .line 458
    invoke-interface {p1}, Ldef/abf;->Dk()Ldef/uk;

    move-result-object p1

    invoke-virtual {p2, p1}, Ldef/um;->b(Ldef/sv;)V

    return-void
.end method

.method b(Ldef/abf;Ldef/abb;)[I
    .locals 10

    .line 585
    iget-object p2, p0, Ldef/abj;->bbc:Ldef/abk;

    invoke-interface {p2, p1}, Ldef/abk;->b(Ldef/abf;)[J

    move-result-object p2

    .line 586
    array-length v0, p2

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 589
    :goto_0
    array-length v2, p2

    if-lt v1, v2, :cond_0

    return-object v0

    .line 590
    :cond_0
    aget-wide v2, p2, v1

    const-wide/16 v4, 0x1

    sub-long/2addr v2, v4

    .line 592
    array-length v6, p2

    add-int/lit8 v7, v1, 0x1

    if-ne v6, v7, :cond_1

    .line 593
    invoke-interface {p1}, Ldef/abf;->JY()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    int-to-long v4, v4

    goto :goto_1

    .line 595
    :cond_1
    aget-wide v8, p2, v7

    sub-long v4, v8, v4

    :goto_1
    const/4 v6, 0x0

    sub-long/2addr v4, v2

    .line 598
    invoke-static {v4, v5}, Ldef/agv;->bA(J)I

    move-result v2

    aput v2, v0, v1

    move v1, v7

    goto :goto_0
.end method

.method protected c(Ldef/abb;)Ldef/sv;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method protected c(Ldef/abf;Ldef/um;)V
    .locals 2

    .line 507
    new-instance v0, Ldef/ul;

    invoke-direct {v0}, Ldef/ul;-><init>()V

    .line 508
    iget-object v1, p0, Ldef/abj;->bbb:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [J

    invoke-virtual {v0, p1}, Ldef/ul;->f([J)V

    .line 510
    invoke-virtual {p2, v0}, Ldef/um;->b(Ldef/sv;)V

    return-void
.end method

.method public d(Ldef/abb;)J
    .locals 4

    .line 608
    invoke-virtual {p1}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/abf;

    invoke-interface {v0}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v0

    invoke-virtual {v0}, Ldef/abg;->CE()J

    move-result-wide v0

    .line 609
    invoke-virtual {p1}, Ldef/abb;->JX()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    return-wide v0

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/abf;

    .line 610
    invoke-interface {v2}, Ldef/abf;->Ka()Ldef/abg;

    move-result-object v2

    invoke-virtual {v2}, Ldef/abg;->CE()J

    move-result-wide v2

    invoke-static {v2, v3, v0, v1}, Ldef/abj;->o(JJ)J

    move-result-wide v0

    goto :goto_0
.end method

.method protected d(Ldef/abf;Ldef/um;)V
    .locals 1

    .line 533
    invoke-interface {p1}, Ldef/abf;->JL()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ldef/abf;->JL()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 534
    new-instance v0, Ldef/uj;

    invoke-direct {v0}, Ldef/uj;-><init>()V

    .line 535
    invoke-interface {p1}, Ldef/abf;->JL()Ljava/util/List;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/uj;->D(Ljava/util/List;)V

    .line 536
    invoke-virtual {p2, v0}, Ldef/um;->b(Ldef/sv;)V

    :cond_0
    return-void
.end method

.method protected e(Ldef/abf;Ldef/um;)V
    .locals 1

    .line 541
    invoke-interface {p1}, Ldef/abf;->JK()[J

    move-result-object p1

    if-eqz p1, :cond_0

    .line 542
    array-length v0, p1

    if-lez v0, :cond_0

    .line 543
    new-instance v0, Ldef/uu;

    invoke-direct {v0}, Ldef/uu;-><init>()V

    .line 544
    invoke-virtual {v0, p1}, Ldef/uu;->g([J)V

    .line 545
    invoke-virtual {p2, v0}, Ldef/um;->b(Ldef/sv;)V

    :cond_0
    return-void
.end method

.method protected f(Ldef/abf;Ldef/um;)V
    .locals 1

    .line 550
    invoke-interface {p1}, Ldef/abf;->JJ()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 551
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 552
    new-instance v0, Ldef/ta;

    invoke-direct {v0}, Ldef/ta;-><init>()V

    .line 553
    invoke-virtual {v0, p1}, Ldef/ta;->D(Ljava/util/List;)V

    .line 554
    invoke-virtual {p2, v0}, Ldef/um;->b(Ldef/sv;)V

    :cond_0
    return-void
.end method

.method protected g(Ldef/abf;Ldef/um;)V
    .locals 11

    .line 560
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 562
    invoke-interface {p1}, Ldef/abf;->JZ()[J

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-lt v3, v1, :cond_0

    .line 571
    new-instance p1, Ldef/uv;

    invoke-direct {p1}, Ldef/uv;-><init>()V

    .line 572
    invoke-virtual {p1, v0}, Ldef/uv;->D(Ljava/util/List;)V

    .line 573
    invoke-virtual {p2, p1}, Ldef/um;->b(Ldef/sv;)V

    return-void

    .line 562
    :cond_0
    aget-wide v4, p1, v3

    const-wide/16 v6, 0x1

    if-eqz v2, :cond_1

    .line 563
    invoke-virtual {v2}, Ldef/uv$a;->DH()J

    move-result-wide v8

    cmp-long v10, v8, v4

    if-nez v10, :cond_1

    .line 564
    invoke-virtual {v2}, Ldef/uv$a;->getCount()J

    move-result-wide v4

    add-long/2addr v4, v6

    invoke-virtual {v2, v4, v5}, Ldef/uv$a;->at(J)V

    goto :goto_1

    .line 566
    :cond_1
    new-instance v2, Ldef/uv$a;

    invoke-direct {v2, v6, v7, v4, v5}, Ldef/uv$a;-><init>(JJ)V

    .line 567
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method
