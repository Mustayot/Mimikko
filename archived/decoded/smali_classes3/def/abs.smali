.class public Ldef/abs;
.super Ljava/util/AbstractList;
.source "FragmentedMp4SampleList.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Ldef/abd;",
        ">;"
    }
.end annotation


# instance fields
.field baM:Ldef/ux;

.field baN:[Ldef/sl;

.field bbF:Ldef/vw;

.field private bbG:[Ljava/lang/ref/SoftReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/ref/SoftReference<",
            "Ldef/abd;",
            ">;"
        }
    .end annotation
.end field

.field private bbH:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/vy;",
            ">;"
        }
    .end annotation
.end field

.field private bbI:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ldef/wb;",
            "Ljava/lang/ref/SoftReference<",
            "Ljava/nio/ByteBuffer;",
            ">;>;"
        }
    .end annotation
.end field

.field private bbJ:[I

.field private bbK:I

.field bbu:Ldef/tb;


# direct methods
.method public varargs constructor <init>(JLdef/tb;[Ldef/sl;)V
    .locals 4

    .line 37
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput-object v0, p0, Ldef/abs;->baM:Ldef/ux;

    .line 29
    iput-object v0, p0, Ldef/abs;->bbF:Ldef/vw;

    .line 33
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldef/abs;->bbI:Ljava/util/Map;

    const/4 v0, -0x1

    .line 35
    iput v0, p0, Ldef/abs;->bbK:I

    .line 38
    iput-object p3, p0, Ldef/abs;->bbu:Ldef/tb;

    .line 39
    iput-object p4, p0, Ldef/abs;->baN:[Ldef/sl;

    const-string p4, "moov[0]/trak"

    .line 40
    invoke-static {p3, p4}, Ldef/ahf;->b(Ldef/tb;Ljava/lang/String;)Ljava/util/List;

    move-result-object p4

    .line 41
    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :cond_0
    :goto_0
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_4

    .line 46
    iget-object p4, p0, Ldef/abs;->baM:Ldef/ux;

    if-eqz p4, :cond_3

    const-string p1, "moov[0]/mvex[0]/trex"

    .line 50
    invoke-static {p3, p1}, Ldef/ahf;->b(Ldef/tb;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 51
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_1
    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_2

    .line 56
    const-class p1, Ljava/lang/ref/SoftReference;

    invoke-virtual {p0}, Ldef/abs;->size()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/ref/SoftReference;

    iput-object p1, p0, Ldef/abs;->bbG:[Ljava/lang/ref/SoftReference;

    .line 57
    invoke-direct {p0}, Ldef/abs;->Ke()Ljava/util/List;

    return-void

    .line 51
    :cond_2
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/vw;

    .line 52
    invoke-virtual {p1}, Ldef/vw;->DK()J

    move-result-wide v0

    iget-object p2, p0, Ldef/abs;->baM:Ldef/ux;

    invoke-virtual {p2}, Ldef/ux;->DI()Ldef/uy;

    move-result-object p2

    invoke-virtual {p2}, Ldef/uy;->DK()J

    move-result-wide v2

    cmp-long p2, v0, v2

    if-nez p2, :cond_1

    .line 53
    iput-object p1, p0, Ldef/abs;->bbF:Ldef/vw;

    goto :goto_1

    .line 47
    :cond_3
    new-instance p3, Ljava/lang/RuntimeException;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "This MP4 does not contain track "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p3

    .line 41
    :cond_4
    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/ux;

    .line 42
    invoke-virtual {v0}, Ldef/ux;->DI()Ldef/uy;

    move-result-object v1

    invoke-virtual {v1}, Ldef/uy;->DK()J

    move-result-wide v1

    cmp-long v3, v1, p1

    if-nez v3, :cond_0

    .line 43
    iput-object v0, p0, Ldef/abs;->baM:Ldef/ux;

    goto :goto_0
.end method

.method private Ke()Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/vy;",
            ">;"
        }
    .end annotation

    .line 61
    iget-object v0, p0, Ldef/abs;->bbH:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 62
    iget-object v0, p0, Ldef/abs;->bbH:Ljava/util/List;

    return-object v0

    .line 64
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 65
    iget-object v1, p0, Ldef/abs;->bbu:Ldef/tb;

    const-class v2, Ldef/vq;

    invoke-interface {v1, v2}, Ldef/tb;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_7

    .line 72
    iget-object v1, p0, Ldef/abs;->baN:[Ldef/sl;

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    .line 73
    iget-object v1, p0, Ldef/abs;->baN:[Ldef/sl;

    array-length v3, v1

    const/4 v4, 0x0

    :goto_1
    if-lt v4, v3, :cond_1

    goto :goto_4

    :cond_1
    aget-object v5, v1, v4

    .line 74
    const-class v6, Ldef/vq;

    invoke-virtual {v5, v6}, Ldef/sl;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_2

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldef/vq;

    .line 75
    const-class v7, Ldef/vy;

    invoke-virtual {v6, v7}, Ldef/vq;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_3
    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_4

    goto :goto_2

    :cond_4
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldef/vy;

    .line 76
    invoke-virtual {v7}, Ldef/vy;->EA()Ldef/vz;

    move-result-object v8

    invoke-virtual {v8}, Ldef/vz;->DK()J

    move-result-wide v8

    iget-object v10, p0, Ldef/abs;->baM:Ldef/ux;

    invoke-virtual {v10}, Ldef/ux;->DI()Ldef/uy;

    move-result-object v10

    invoke-virtual {v10}, Ldef/uy;->DK()J

    move-result-wide v10

    cmp-long v12, v8, v10

    if-nez v12, :cond_3

    .line 77
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 83
    :cond_5
    :goto_4
    iput-object v0, p0, Ldef/abs;->bbH:Ljava/util/List;

    .line 85
    iget-object v1, p0, Ldef/abs;->bbH:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [I

    iput-object v1, p0, Ldef/abs;->bbJ:[I

    const/4 v1, 0x1

    .line 86
    :goto_5
    iget-object v3, p0, Ldef/abs;->bbH:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_6

    return-object v0

    .line 87
    :cond_6
    iget-object v3, p0, Ldef/abs;->bbJ:[I

    aput v1, v3, v2

    .line 88
    iget-object v3, p0, Ldef/abs;->bbH:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/vy;

    invoke-direct {p0, v3}, Ldef/abs;->a(Ldef/vy;)I

    move-result v3

    add-int/2addr v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 65
    :cond_7
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/vq;

    .line 66
    const-class v3, Ldef/vy;

    invoke-virtual {v2, v3}, Ldef/vq;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_8
    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_9

    goto/16 :goto_0

    :cond_9
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/vy;

    .line 67
    invoke-virtual {v3}, Ldef/vy;->EA()Ldef/vz;

    move-result-object v4

    invoke-virtual {v4}, Ldef/vz;->DK()J

    move-result-wide v4

    iget-object v6, p0, Ldef/abs;->baM:Ldef/ux;

    invoke-virtual {v6}, Ldef/ux;->DI()Ldef/uy;

    move-result-object v6

    invoke-virtual {v6}, Ldef/uy;->DK()J

    move-result-wide v6

    cmp-long v8, v4, v6

    if-nez v8, :cond_8

    .line 68
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6
.end method

.method private a(Ldef/vy;)I
    .locals 4

    .line 94
    invoke-virtual {p1}, Ldef/vy;->Ch()Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 96
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    return v1

    .line 97
    :cond_0
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/sv;

    .line 98
    instance-of v3, v2, Ldef/wb;

    if-eqz v3, :cond_1

    .line 99
    check-cast v2, Ldef/wb;

    invoke-virtual {v2}, Ldef/wb;->Di()J

    move-result-wide v2

    invoke-static {v2, v3}, Ldef/agv;->bA(J)I

    move-result v2

    add-int/2addr v1, v2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method public eg(I)Ldef/abd;
    .locals 16

    move-object/from16 v7, p0

    .line 109
    iget-object v1, v7, Ldef/abs;->bbG:[Ljava/lang/ref/SoftReference;

    aget-object v1, v1, p1

    if-eqz v1, :cond_0

    iget-object v1, v7, Ldef/abs;->bbG:[Ljava/lang/ref/SoftReference;

    aget-object v1, v1, p1

    invoke-virtual {v1}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/abd;

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v1, p1, 0x1

    .line 115
    iget-object v2, v7, Ldef/abs;->bbJ:[I

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    .line 116
    :goto_0
    iget-object v3, v7, Ldef/abs;->bbJ:[I

    aget v3, v3, v2

    sub-int v3, v1, v3

    if-ltz v3, :cond_10

    .line 119
    iget-object v3, v7, Ldef/abs;->bbH:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/vy;

    .line 121
    iget-object v4, v7, Ldef/abs;->bbJ:[I

    aget v2, v4, v2

    sub-int/2addr v1, v2

    .line 123
    invoke-virtual {v3}, Ldef/vy;->BV()Ldef/tb;

    move-result-object v2

    check-cast v2, Ldef/vq;

    .line 125
    invoke-virtual {v3}, Ldef/vy;->Ch()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v6, 0x0

    :cond_1
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldef/sv;

    .line 126
    instance-of v9, v8, Ldef/wb;

    if-eqz v9, :cond_1

    .line 127
    check-cast v8, Ldef/wb;

    .line 130
    invoke-virtual {v8}, Ldef/wb;->Cg()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    sub-int v10, v1, v6

    if-ge v9, v10, :cond_2

    .line 131
    invoke-virtual {v8}, Ldef/wb;->Cg()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    add-int/2addr v6, v8

    goto :goto_1

    .line 136
    :cond_2
    invoke-virtual {v8}, Ldef/wb;->Cg()Ljava/util/List;

    move-result-object v9

    .line 137
    invoke-virtual {v3}, Ldef/vy;->EA()Ldef/vz;

    move-result-object v1

    .line 138
    invoke-virtual {v8}, Ldef/wb;->EU()Z

    move-result v11

    .line 139
    invoke-virtual {v1}, Ldef/vz;->EE()Z

    move-result v3

    const-wide/16 v12, 0x0

    if-nez v11, :cond_5

    if-eqz v3, :cond_3

    .line 143
    invoke-virtual {v1}, Ldef/vz;->Ew()J

    move-result-wide v3

    :goto_2
    move-wide v14, v3

    goto :goto_3

    .line 145
    :cond_3
    iget-object v3, v7, Ldef/abs;->bbF:Ldef/vw;

    if-eqz v3, :cond_4

    .line 148
    iget-object v3, v7, Ldef/abs;->bbF:Ldef/vw;

    invoke-virtual {v3}, Ldef/vw;->Ew()J

    move-result-wide v3

    goto :goto_2

    .line 146
    :cond_4
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "File doesn\'t contain trex box but track fragments aren\'t fully self contained. Cannot determine sample size."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    move-wide v14, v12

    .line 152
    :goto_3
    iget-object v3, v7, Ldef/abs;->bbI:Ljava/util/Map;

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/SoftReference;

    if-eqz v3, :cond_6

    .line 153
    invoke-virtual {v3}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/nio/ByteBuffer;

    goto :goto_4

    :cond_6
    const/4 v3, 0x0

    :goto_4
    if-nez v3, :cond_b

    .line 157
    invoke-virtual {v1}, Ldef/vz;->EB()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 158
    invoke-virtual {v1}, Ldef/vz;->EG()J

    move-result-wide v3

    add-long/2addr v12, v3

    .line 159
    invoke-virtual {v2}, Ldef/vq;->BV()Ldef/tb;

    move-result-object v2

    .line 164
    :cond_7
    invoke-virtual {v8}, Ldef/wb;->ES()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 165
    invoke-virtual {v8}, Ldef/wb;->EY()I

    move-result v1

    int-to-long v3, v1

    add-long/2addr v12, v3

    .line 168
    :cond_8
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_9

    int-to-long v3, v3

    .line 176
    :try_start_0
    invoke-interface {v2, v12, v13, v3, v4}, Ldef/tb;->k(JJ)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 177
    iget-object v2, v7, Ldef/abs;->bbI:Ljava/util/Map;

    new-instance v3, Ljava/lang/ref/SoftReference;

    invoke-direct {v3, v1}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v2, v8, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v5, v1

    goto :goto_6

    :catch_0
    move-exception v0

    .line 179
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 168
    :cond_9
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/wb$a;

    if-eqz v11, :cond_a

    int-to-long v5, v3

    .line 170
    invoke-virtual {v4}, Ldef/wb$a;->getSampleSize()J

    move-result-wide v3

    add-long/2addr v5, v3

    long-to-int v3, v5

    goto :goto_5

    :cond_a
    int-to-long v3, v3

    add-long/2addr v3, v14

    long-to-int v3, v3

    goto :goto_5

    :cond_b
    move-object v5, v3

    :goto_6
    const/4 v1, 0x0

    const/4 v6, 0x0

    :goto_7
    if-lt v1, v10, :cond_d

    if-eqz v11, :cond_c

    .line 193
    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/wb$a;

    invoke-virtual {v1}, Ldef/wb$a;->getSampleSize()J

    move-result-wide v1

    move-wide v3, v1

    goto :goto_8

    :cond_c
    move-wide v3, v14

    .line 200
    :goto_8
    new-instance v8, Ldef/abs$1;

    move-object v1, v8

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v6}, Ldef/abs$1;-><init>(Ldef/abs;JLjava/nio/ByteBuffer;I)V

    .line 214
    iget-object v1, v7, Ldef/abs;->bbG:[Ljava/lang/ref/SoftReference;

    new-instance v2, Ljava/lang/ref/SoftReference;

    invoke-direct {v2, v8}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    aput-object v2, v1, p1

    return-object v8

    :cond_d
    if-eqz v11, :cond_e

    int-to-long v2, v6

    .line 186
    invoke-interface {v9, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/wb$a;

    invoke-virtual {v4}, Ldef/wb$a;->getSampleSize()J

    move-result-wide v12

    add-long/2addr v2, v12

    long-to-int v2, v2

    :goto_9
    move v6, v2

    goto :goto_a

    :cond_e
    int-to-long v2, v6

    add-long/2addr v2, v14

    long-to-int v2, v2

    goto :goto_9

    :goto_a
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 220
    :cond_f
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Couldn\'t find sample in the traf I was looking"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_10
    add-int/lit8 v2, v2, -0x1

    goto/16 :goto_0
.end method

.method public synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Ldef/abs;->eg(I)Ldef/abd;

    move-result-object p1

    return-object p1
.end method

.method public size()I
    .locals 13

    .line 225
    iget v0, p0, Ldef/abs;->bbK:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 226
    iget v0, p0, Ldef/abs;->bbK:I

    return v0

    .line 229
    :cond_0
    iget-object v0, p0, Ldef/abs;->bbu:Ldef/tb;

    const-class v1, Ldef/vq;

    invoke-interface {v0, v1}, Ldef/tb;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_5

    .line 236
    iget-object v3, p0, Ldef/abs;->baN:[Ldef/sl;

    array-length v4, v3

    const/4 v5, 0x0

    :goto_1
    if-lt v5, v4, :cond_1

    .line 245
    iput v2, p0, Ldef/abs;->bbK:I

    return v2

    .line 236
    :cond_1
    aget-object v0, v3, v5

    .line 237
    const-class v6, Ldef/vq;

    invoke-virtual {v0, v6}, Ldef/sl;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/vq;

    .line 238
    const-class v7, Ldef/vy;

    invoke-virtual {v0, v7}, Ldef/vq;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_3
    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/vy;

    .line 239
    invoke-virtual {v0}, Ldef/vy;->EA()Ldef/vz;

    move-result-object v8

    invoke-virtual {v8}, Ldef/vz;->DK()J

    move-result-wide v8

    iget-object v10, p0, Ldef/abs;->baM:Ldef/ux;

    invoke-virtual {v10}, Ldef/ux;->DI()Ldef/uy;

    move-result-object v10

    invoke-virtual {v10}, Ldef/uy;->DK()J

    move-result-wide v10

    cmp-long v12, v8, v10

    if-nez v12, :cond_3

    int-to-long v8, v2

    .line 240
    const-class v2, Ldef/wb;

    invoke-virtual {v0, v2}, Ldef/vy;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/wb;

    invoke-virtual {v0}, Ldef/wb;->Di()J

    move-result-wide v10

    add-long/2addr v8, v10

    long-to-int v2, v8

    goto :goto_3

    .line 229
    :cond_5
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/vq;

    .line 230
    const-class v4, Ldef/vy;

    invoke-virtual {v3, v4}, Ldef/vq;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6
    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_7

    goto/16 :goto_0

    :cond_7
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/vy;

    .line 231
    invoke-virtual {v4}, Ldef/vy;->EA()Ldef/vz;

    move-result-object v5

    invoke-virtual {v5}, Ldef/vz;->DK()J

    move-result-wide v5

    iget-object v7, p0, Ldef/abs;->baM:Ldef/ux;

    invoke-virtual {v7}, Ldef/ux;->DI()Ldef/uy;

    move-result-object v7

    invoke-virtual {v7}, Ldef/uy;->DK()J

    move-result-wide v7

    cmp-long v9, v5, v7

    if-nez v9, :cond_6

    int-to-long v5, v2

    .line 232
    const-class v2, Ldef/wb;

    invoke-virtual {v4, v2}, Ldef/vy;->G(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/wb;

    invoke-virtual {v2}, Ldef/wb;->Di()J

    move-result-wide v7

    add-long/2addr v5, v7

    long-to-int v2, v5

    goto :goto_4
.end method
