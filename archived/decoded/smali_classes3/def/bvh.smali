.class public Ldef/bvh;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bvh$a;
    }
.end annotation


# instance fields
.field a:[B

.field b:I

.field c:I

.field dMV:Ldef/bvh$a;


# direct methods
.method public constructor <init>([B)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Ldef/bvh;->c:I

    iput-object p1, p0, Ldef/bvh;->a:[B

    array-length p1, p1

    iput p1, p0, Ldef/bvh;->b:I

    return-void
.end method

.method private static a([BII[I)Ljava/lang/String;
    .locals 7

    const/4 v0, 0x0

    move v2, p2

    move-object v1, v0

    move v0, v2

    :goto_0
    if-ge v0, p1, :cond_e

    aget-byte v3, p0, v0

    and-int/lit16 v3, v3, 0xff

    int-to-char v3, v3

    const/16 v4, 0x22

    if-eq v3, v4, :cond_b

    const/16 v5, 0x5c

    if-eq v3, v5, :cond_0

    goto :goto_3

    :cond_0
    if-nez v1, :cond_1

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    :cond_1
    if-le v0, v2, :cond_2

    new-instance v3, Ljava/lang/String;

    sub-int v6, v0, v2

    invoke-direct {v3, p0, v2, v6}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_2
    add-int/lit8 v0, v0, 0x1

    if-ge v0, p1, :cond_a

    aget-byte v2, p0, v0

    and-int/lit16 v2, v2, 0xff

    int-to-char v2, v2

    if-eq v2, v4, :cond_9

    const/16 v3, 0x2f

    if-eq v2, v3, :cond_8

    if-eq v2, v5, :cond_7

    const/16 v3, 0x62

    if-eq v2, v3, :cond_6

    const/16 v3, 0x66

    if-eq v2, v3, :cond_5

    const/16 v3, 0x6e

    if-eq v2, v3, :cond_4

    const/16 v3, 0x72

    if-eq v2, v3, :cond_3

    packed-switch v2, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "parse string/unicode escape not supported"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_1
    const/16 v2, 0x9

    goto :goto_1

    :cond_3
    const/16 v2, 0xd

    goto :goto_1

    :cond_4
    const/16 v2, 0xa

    goto :goto_1

    :cond_5
    const/16 v2, 0xc

    goto :goto_1

    :cond_6
    const/16 v2, 0x8

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_2

    :cond_7
    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_2

    :cond_8
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_2

    :cond_9
    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :goto_2
    add-int/lit8 v2, v0, 0x1

    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_a
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "parse string/escape error"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_b
    const/4 p1, 0x0

    add-int/lit8 v3, v0, 0x1

    aput v3, p3, p1

    if-eqz v1, :cond_d

    add-int/lit8 v0, v0, -0x1

    if-le v0, v2, :cond_c

    new-instance p1, Ljava/lang/String;

    sub-int/2addr v0, v2

    invoke-direct {p1, p0, v2, v0}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_c
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_d
    new-instance p1, Ljava/lang/String;

    sub-int/2addr v0, p2

    invoke-direct {p1, p0, p2, v0}, Ljava/lang/String;-><init>([BII)V

    return-object p1

    :cond_e
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "parse string/illegal end"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_data_0
    .packed-switch 0x74
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static aj([B)Ldef/bvh$a;
    .locals 1

    new-instance v0, Ldef/bvh;

    invoke-direct {v0, p0}, Ldef/bvh;-><init>([B)V

    invoke-virtual {v0}, Ldef/bvh;->aMh()Ldef/bvh$a;

    move-result-object p0

    return-object p0
.end method

.method private b([BII[I)Ldef/bvh$a;
    .locals 11

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x1

    new-array v2, v1, [I

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v5, v4

    const/4 v4, 0x0

    :goto_0
    if-ge p3, p2, :cond_e

    :goto_1
    const/16 v6, 0x3a

    const/16 v7, 0x7d

    if-lt p3, p2, :cond_0

    goto :goto_2

    :cond_0
    aget-byte v8, p1, p3

    and-int/lit16 v8, v8, 0xff

    int-to-char v8, v8

    const/16 v9, 0x22

    if-eq v8, v9, :cond_3

    if-eq v8, v6, :cond_2

    if-eq v8, v7, :cond_1

    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_1
    add-int/2addr p3, v1

    aput p3, p4, v3

    new-instance p1, Ldef/bvh$a;

    invoke-direct {p1, v0}, Ldef/bvh$a;-><init>(Ljava/lang/Object;)V

    return-object p1

    :cond_2
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "illegal \':\' position"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    add-int/lit8 p3, p3, 0x1

    invoke-static {p1, p2, p3, v2}, Ldef/bvh;->a([BII[I)Ljava/lang/String;

    move-result-object p3

    aget v4, v2, v3

    move-object v5, p3

    move p3, v4

    const/4 v4, 0x1

    :goto_2
    if-eqz v4, :cond_d

    :goto_3
    const/16 v4, 0xa

    if-lt p3, p2, :cond_4

    move v6, p3

    const/4 p3, 0x0

    goto :goto_4

    :cond_4
    aget-byte v8, p1, p3

    and-int/lit16 v8, v8, 0xff

    int-to-char v8, v8

    if-eq v8, v4, :cond_c

    if-eq v8, v6, :cond_6

    if-eq v8, v7, :cond_5

    goto :goto_8

    :cond_5
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "illegal \'}\' position"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    add-int/lit8 p3, p3, 0x1

    move v6, p3

    const/4 p3, 0x1

    :goto_4
    if-eqz p3, :cond_b

    invoke-direct {p0, p1, p2, v6, v2}, Ldef/bvh;->d([BII[I)Ldef/bvh$a;

    move-result-object v6

    aget v8, v2, v3

    invoke-virtual {v0, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_5
    if-lt v8, p2, :cond_7

    goto :goto_6

    :cond_7
    aget-byte v6, p1, v8

    and-int/lit16 v6, v6, 0xff

    int-to-char v6, v6

    if-eq v6, v4, :cond_a

    const/16 v9, 0x2c

    if-eq v6, v9, :cond_9

    if-eq v6, v7, :cond_8

    goto :goto_7

    :cond_8
    add-int/2addr v8, v1

    aput v8, p4, v3

    new-instance p1, Ldef/bvh$a;

    invoke-direct {p1, v0}, Ldef/bvh$a;-><init>(Ljava/lang/Object;)V

    return-object p1

    :cond_9
    :goto_6
    add-int/lit8 v4, v8, 0x1

    move v10, v4

    move v4, p3

    move p3, v10

    goto/16 :goto_0

    :cond_a
    iget v6, p0, Ldef/bvh;->c:I

    add-int/2addr v6, v1

    iput v6, p0, Ldef/bvh;->c:I

    :goto_7
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    :cond_b
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "\':\' not found"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_c
    iget v4, p0, Ldef/bvh;->c:I

    add-int/2addr v4, v1

    iput v4, p0, Ldef/bvh;->c:I

    :goto_8
    add-int/lit8 p3, p3, 0x1

    goto :goto_3

    :cond_d
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "key not found"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_e
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "illegal end of parseObject"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private c([BII[I)Ldef/bvh$a;
    .locals 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x1

    new-array v2, v1, [I

    :goto_0
    if-ge p3, p2, :cond_4

    invoke-direct {p0, p1, p2, p3, v2}, Ldef/bvh;->d([BII[I)Ldef/bvh$a;

    move-result-object p3

    const/4 v3, 0x0

    aget v4, v2, v3

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    if-lt v4, p2, :cond_0

    goto :goto_2

    :cond_0
    aget-byte p3, p1, v4

    and-int/lit16 p3, p3, 0xff

    int-to-char p3, p3

    const/16 v5, 0xa

    if-eq p3, v5, :cond_3

    const/16 v5, 0x2c

    if-eq p3, v5, :cond_2

    const/16 v5, 0x5d

    if-eq p3, v5, :cond_1

    goto :goto_3

    :cond_1
    add-int/2addr v4, v1

    aput v4, p4, v3

    new-instance p1, Ldef/bvh$a;

    invoke-direct {p1, v0}, Ldef/bvh$a;-><init>(Ljava/lang/Object;)V

    return-object p1

    :cond_2
    :goto_2
    add-int/lit8 p3, v4, 0x1

    goto :goto_0

    :cond_3
    iget p3, p0, Ldef/bvh;->c:I

    add-int/2addr p3, v1

    iput p3, p0, Ldef/bvh;->c:I

    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_4
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "illegal end of parseObject"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private d([BII[I)Ldef/bvh$a;
    .locals 2

    :goto_0
    if-ge p3, p2, :cond_a

    aget-byte v0, p1, p3

    and-int/lit16 v0, v0, 0xff

    int-to-char v0, v0

    const/16 v1, 0xa

    if-eq v0, v1, :cond_9

    const/16 v1, 0x22

    if-eq v0, v1, :cond_8

    const/16 v1, 0x5b

    if-eq v0, v1, :cond_7

    const/16 v1, 0x66

    if-eq v0, v1, :cond_5

    const/16 v1, 0x6e

    if-eq v0, v1, :cond_3

    const/16 v1, 0x74

    if-eq v0, v1, :cond_1

    const/16 v1, 0x7b

    if-eq v0, v1, :cond_0

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    goto/16 :goto_1

    :pswitch_0
    invoke-static {p1, p2, p3, p4}, Ldef/bvp;->e([BII[I)D

    move-result-wide p1

    new-instance p3, Ldef/bvh$a;

    new-instance p4, Ljava/lang/Double;

    invoke-direct {p4, p1, p2}, Ljava/lang/Double;-><init>(D)V

    invoke-direct {p3, p4}, Ldef/bvh$a;-><init>(Ljava/lang/Object;)V

    return-object p3

    :pswitch_1
    new-instance p4, Ljava/lang/Exception;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "illegal \',\' position / "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Ldef/bvh;->i([BII)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p4

    :cond_0
    add-int/lit8 p3, p3, 0x1

    invoke-direct {p0, p1, p2, p3, p4}, Ldef/bvh;->b([BII[I)Ldef/bvh$a;

    move-result-object p1

    return-object p1

    :cond_1
    add-int/lit8 p4, p3, 0x3

    if-ge p4, p2, :cond_2

    new-instance p1, Ldef/bvh$a;

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-direct {p1, p2}, Ldef/bvh$a;-><init>(Ljava/lang/Object;)V

    return-object p1

    :cond_2
    new-instance p4, Ljava/lang/Exception;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "parse true / "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Ldef/bvh;->i([BII)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p4

    :cond_3
    add-int/lit8 p4, p3, 0x3

    if-ge p4, p2, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    new-instance p4, Ljava/lang/Exception;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "parse null / "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Ldef/bvh;->i([BII)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p4

    :cond_5
    add-int/lit8 p4, p3, 0x4

    if-ge p4, p2, :cond_6

    new-instance p1, Ldef/bvh$a;

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {p1, p2}, Ldef/bvh$a;-><init>(Ljava/lang/Object;)V

    return-object p1

    :cond_6
    new-instance p4, Ljava/lang/Exception;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "parse false / "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Ldef/bvh;->i([BII)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p4

    :cond_7
    add-int/lit8 p3, p3, 0x1

    invoke-direct {p0, p1, p2, p3, p4}, Ldef/bvh;->c([BII[I)Ldef/bvh$a;

    move-result-object p1

    return-object p1

    :cond_8
    new-instance v0, Ldef/bvh$a;

    add-int/lit8 p3, p3, 0x1

    invoke-static {p1, p2, p3, p4}, Ldef/bvh;->a([BII[I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ldef/bvh$a;-><init>(Ljava/lang/Object;)V

    return-object v0

    :cond_9
    iget v0, p0, Ldef/bvh;->c:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ldef/bvh;->c:I

    :goto_1
    add-int/lit8 p3, p3, 0x1

    goto/16 :goto_0

    :cond_a
    new-instance p4, Ljava/lang/Exception;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "illegal end of value / "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Ldef/bvh;->i([BII)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p4

    :pswitch_data_0
    .packed-switch 0x2c
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x30
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private i([BII)Ljava/lang/String;
    .locals 5

    const/4 p2, 0x0

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    array-length v2, p1

    const/16 v3, 0xa

    if-lt p2, v2, :cond_0

    :goto_1
    move v4, v0

    move v2, v1

    goto :goto_2

    :cond_0
    aget-byte v2, p1, p2

    if-ne v2, v3, :cond_1

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v1, p2, 0x1

    :cond_1
    if-ne p2, p3, :cond_4

    goto :goto_1

    :goto_2
    move p2, v2

    :goto_3
    array-length p3, p1

    if-lt p2, p3, :cond_2

    move p2, v2

    goto :goto_4

    :cond_2
    aget-byte p3, p1, p2

    if-ne p3, v3, :cond_3

    :goto_4
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "line : "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " ("

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v0, Ljava/lang/String;

    sub-int/2addr p2, v2

    invoke-direct {v0, p1, v2, p2}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    add-int/lit8 p2, p2, 0x1

    goto :goto_3

    :cond_4
    add-int/lit8 p2, p2, 0x1

    goto :goto_0
.end method

.method public static mS(Ljava/lang/String;)Ldef/bvh$a;
    .locals 1

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    new-instance v0, Ldef/bvh;

    invoke-direct {v0, p0}, Ldef/bvh;-><init>([B)V

    invoke-virtual {v0}, Ldef/bvh;->aMh()Ldef/bvh$a;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public aMh()Ldef/bvh$a;
    .locals 4

    const/4 v0, 0x1

    :try_start_0
    new-array v0, v0, [I

    iget-object v1, p0, Ldef/bvh;->a:[B

    iget v2, p0, Ldef/bvh;->b:I

    const/4 v3, 0x0

    invoke-direct {p0, v1, v2, v3, v0}, Ldef/bvh;->d([BII[I)Ldef/bvh$a;

    move-result-object v0

    iput-object v0, p0, Ldef/bvh;->dMV:Ldef/bvh$a;

    iget-object v0, p0, Ldef/bvh;->dMV:Ldef/bvh$a;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "JSON error @line:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Ldef/bvh;->c:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " / "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method
