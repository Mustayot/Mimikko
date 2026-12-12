.class public Ldef/bvp;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static c([BILjava/lang/String;)Z
    .locals 5

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, p1

    array-length v1, p0

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    return v2

    :cond_0
    move v1, p1

    :goto_0
    if-lt v1, v0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    aget-byte v3, p0, v1

    sub-int v4, v1, p1

    invoke-virtual {p2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public static e([BII[I)D
    .locals 31

    move/from16 v0, p1

    aget-byte v2, p0, p2

    and-int/lit16 v2, v2, 0xff

    int-to-char v2, v2

    const/4 v3, 0x0

    const-wide/16 v5, 0x0

    const/16 v7, 0x2d

    if-ne v2, v7, :cond_0

    add-int/lit8 v1, p2, 0x1

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move/from16 v1, p2

    const/4 v2, 0x0

    :goto_0
    const-wide/high16 v7, 0x4022000000000000L    # 9.0

    const-wide/high16 v9, 0x4020000000000000L    # 8.0

    const-wide/high16 v11, 0x401c000000000000L    # 7.0

    const-wide/high16 v13, 0x4018000000000000L    # 6.0

    const-wide/high16 v15, 0x4014000000000000L    # 5.0

    const-wide/high16 v17, 0x4010000000000000L    # 4.0

    const-wide/high16 v19, 0x4008000000000000L    # 3.0

    const-wide/high16 v21, 0x4000000000000000L    # 2.0

    const-wide/high16 v23, 0x3ff0000000000000L    # 1.0

    if-lt v1, v0, :cond_1

    goto :goto_2

    :cond_1
    aget-byte v4, p0, v1

    and-int/lit16 v4, v4, 0xff

    int-to-char v4, v4

    const-wide/high16 v26, 0x4024000000000000L    # 10.0

    packed-switch v4, :pswitch_data_0

    :pswitch_0
    goto :goto_2

    :pswitch_1
    mul-double v5, v5, v26

    const/4 v4, 0x0

    add-double/2addr v5, v7

    goto :goto_1

    :pswitch_2
    mul-double v5, v5, v26

    const/4 v4, 0x0

    add-double/2addr v5, v9

    goto :goto_1

    :pswitch_3
    mul-double v5, v5, v26

    const/4 v4, 0x0

    add-double/2addr v5, v11

    goto :goto_1

    :pswitch_4
    mul-double v5, v5, v26

    const/4 v4, 0x0

    add-double/2addr v5, v13

    goto :goto_1

    :pswitch_5
    mul-double v5, v5, v26

    const/4 v4, 0x0

    add-double/2addr v5, v15

    goto :goto_1

    :pswitch_6
    mul-double v5, v5, v26

    const/4 v4, 0x0

    add-double v5, v5, v17

    goto :goto_1

    :pswitch_7
    mul-double v5, v5, v26

    const/4 v4, 0x0

    add-double v5, v5, v19

    goto :goto_1

    :pswitch_8
    mul-double v5, v5, v26

    const/4 v4, 0x0

    add-double v5, v5, v21

    goto :goto_1

    :pswitch_9
    mul-double v5, v5, v26

    const/4 v4, 0x0

    add-double v5, v5, v23

    goto :goto_1

    :pswitch_a
    mul-double v5, v5, v26

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :pswitch_b
    add-int/lit8 v1, v1, 0x1

    const/16 v25, 0x1

    goto :goto_3

    :goto_2
    const/16 v25, 0x0

    :goto_3
    if-eqz v25, :cond_3

    const-wide v25, 0x3fb999999999999aL    # 0.1

    move-wide/from16 v27, v25

    :goto_4
    if-lt v1, v0, :cond_2

    goto :goto_6

    :cond_2
    aget-byte v4, p0, v1

    and-int/lit16 v4, v4, 0xff

    int-to-char v4, v4

    packed-switch v4, :pswitch_data_1

    goto :goto_6

    :pswitch_c
    mul-double v29, v27, v7

    const/4 v4, 0x0

    goto :goto_5

    :pswitch_d
    mul-double v29, v27, v9

    const/4 v4, 0x0

    goto :goto_5

    :pswitch_e
    mul-double v29, v27, v11

    const/4 v4, 0x0

    goto :goto_5

    :pswitch_f
    mul-double v29, v27, v13

    const/4 v4, 0x0

    goto :goto_5

    :pswitch_10
    mul-double v29, v27, v15

    const/4 v4, 0x0

    goto :goto_5

    :pswitch_11
    mul-double v29, v27, v17

    const/4 v4, 0x0

    goto :goto_5

    :pswitch_12
    mul-double v29, v27, v19

    const/4 v4, 0x0

    goto :goto_5

    :pswitch_13
    mul-double v29, v27, v21

    const/4 v4, 0x0

    goto :goto_5

    :pswitch_14
    mul-double v29, v27, v23

    const/4 v4, 0x0

    :goto_5
    add-double v5, v5, v29

    :pswitch_15
    mul-double v27, v27, v25

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_3
    :goto_6
    if-eqz v2, :cond_4

    neg-double v5, v5

    :cond_4
    aput v1, p3, v3

    return-wide v5

    nop

    :pswitch_data_0
    .packed-switch 0x2e
        :pswitch_b
        :pswitch_0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x30
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
    .end packed-switch
.end method
