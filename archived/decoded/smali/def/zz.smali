.class public final Ldef/zz;
.super Ljava/lang/Object;
.source "CodedOutputByteBufferNano.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/zz$a;
    }
.end annotation


# static fields
.field private static final aZo:I = 0x3

.field public static final aZp:I = 0x4

.field public static final aZq:I = 0x8


# instance fields
.field private final aFQ:Ljava/nio/ByteBuffer;


# direct methods
.method private constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p1, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    .line 65
    iget-object p1, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    return-void
.end method

.method private constructor <init>([BII)V
    .locals 0

    .line 60
    invoke-static {p1, p2, p3}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-direct {p0, p1}, Ldef/zz;-><init>(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method public static F([B)Ldef/zz;
    .locals 2

    .line 75
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0}, Ldef/zz;->f([BII)Ldef/zz;

    move-result-object p0

    return-object p0
.end method

.method public static H([B)I
    .locals 1

    .line 837
    array-length v0, p0

    invoke-static {v0}, Ldef/zz;->fm(I)I

    move-result v0

    array-length p0, p0

    add-int/2addr v0, p0

    return v0
.end method

.method static a(IILjava/lang/Object;)I
    .locals 1

    packed-switch p1, :pswitch_data_0

    .line 1130
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unknown type: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1120
    :pswitch_0
    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    invoke-static {p0, p1, p2}, Ldef/zz;->k(IJ)I

    move-result p0

    return p0

    .line 1112
    :pswitch_1
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p0, p1}, Ldef/zz;->aO(II)I

    move-result p0

    return p0

    .line 1124
    :pswitch_2
    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    invoke-static {p0, p1, p2}, Ldef/zz;->j(IJ)I

    move-result p0

    return p0

    .line 1114
    :pswitch_3
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p0, p1}, Ldef/zz;->aN(II)I

    move-result p0

    return p0

    .line 1104
    :pswitch_4
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p0, p1}, Ldef/zz;->aM(II)I

    move-result p0

    return p0

    .line 1110
    :pswitch_5
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p0, p1}, Ldef/zz;->aL(II)I

    move-result p0

    return p0

    .line 1096
    :pswitch_6
    check-cast p2, [B

    invoke-static {p0, p2}, Ldef/zz;->c(I[B)I

    move-result p0

    return p0

    .line 1126
    :pswitch_7
    check-cast p2, Ldef/aah;

    invoke-static {p0, p2}, Ldef/zz;->d(ILdef/aah;)I

    move-result p0

    return p0

    .line 1128
    :pswitch_8
    check-cast p2, Ldef/aah;

    invoke-static {p0, p2}, Ldef/zz;->c(ILdef/aah;)I

    move-result p0

    return p0

    .line 1098
    :pswitch_9
    check-cast p2, Ljava/lang/String;

    invoke-static {p0, p2}, Ldef/zz;->h(ILjava/lang/String;)I

    move-result p0

    return p0

    .line 1094
    :pswitch_a
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p0, p1}, Ldef/zz;->h(IZ)I

    move-result p0

    return p0

    .line 1106
    :pswitch_b
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p0, p1}, Ldef/zz;->aK(II)I

    move-result p0

    return p0

    .line 1122
    :pswitch_c
    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    invoke-static {p0, p1, p2}, Ldef/zz;->i(IJ)I

    move-result p0

    return p0

    .line 1108
    :pswitch_d
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p0, p1}, Ldef/zz;->aJ(II)I

    move-result p0

    return p0

    .line 1118
    :pswitch_e
    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    invoke-static {p0, p1, p2}, Ldef/zz;->g(IJ)I

    move-result p0

    return p0

    .line 1116
    :pswitch_f
    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    invoke-static {p0, p1, p2}, Ldef/zz;->h(IJ)I

    move-result p0

    return p0

    .line 1100
    :pswitch_10
    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {p0, p1}, Ldef/zz;->c(IF)I

    move-result p0

    return p0

    .line 1102
    :pswitch_11
    check-cast p2, Ljava/lang/Double;

    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p1

    invoke-static {p0, p1, p2}, Ldef/zz;->b(ID)I

    move-result p0

    return p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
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
        :pswitch_0
    .end packed-switch
.end method

.method private static a(Ljava/lang/CharSequence;I)I
    .locals 4

    .line 369
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge p1, v0, :cond_3

    .line 372
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    const/16 v3, 0x800

    if-ge v2, v3, :cond_0

    rsub-int/lit8 v2, v2, 0x7f

    ushr-int/lit8 v2, v2, 0x1f

    add-int/2addr v1, v2

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x2

    const v3, 0xd800

    if-gt v3, v2, :cond_2

    const v3, 0xdfff

    if-gt v2, v3, :cond_2

    .line 380
    invoke-static {p0, p1}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v2

    const/high16 v3, 0x10000

    if-lt v2, v3, :cond_1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 382
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unpaired surrogate at index "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method private static a(Ljava/lang/CharSequence;[BII)I
    .locals 6

    .line 457
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    add-int/2addr p3, p2

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x80

    if-ge v1, v0, :cond_0

    add-int v3, v1, p2

    if-ge v3, p3, :cond_0

    .line 463
    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    if-ge v4, v2, :cond_0

    int-to-byte v2, v4

    .line 464
    aput-byte v2, p1, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-ne v1, v0, :cond_1

    add-int/2addr p2, v0

    return p2

    :cond_1
    add-int/2addr p2, v1

    :goto_1
    if-ge v1, v0, :cond_9

    .line 471
    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    if-ge v3, v2, :cond_2

    if-ge p2, p3, :cond_2

    add-int/lit8 v4, p2, 0x1

    int-to-byte v3, v3

    .line 473
    aput-byte v3, p1, p2

    :goto_2
    move p2, v4

    goto/16 :goto_3

    :cond_2
    const/16 v4, 0x800

    if-ge v3, v4, :cond_3

    add-int/lit8 v4, p3, -0x2

    if-gt p2, v4, :cond_3

    add-int/lit8 v4, p2, 0x1

    ushr-int/lit8 v5, v3, 0x6

    or-int/lit16 v5, v5, 0x3c0

    int-to-byte v5, v5

    .line 475
    aput-byte v5, p1, p2

    add-int/lit8 p2, v4, 0x1

    and-int/lit8 v3, v3, 0x3f

    or-int/2addr v3, v2

    int-to-byte v3, v3

    .line 476
    aput-byte v3, p1, v4

    goto :goto_3

    :cond_3
    const v4, 0xd800

    if-lt v3, v4, :cond_4

    const v4, 0xdfff

    if-ge v4, v3, :cond_5

    :cond_4
    add-int/lit8 v4, p3, -0x3

    if-gt p2, v4, :cond_5

    add-int/lit8 v4, p2, 0x1

    ushr-int/lit8 v5, v3, 0xc

    or-int/lit16 v5, v5, 0x1e0

    int-to-byte v5, v5

    .line 479
    aput-byte v5, p1, p2

    add-int/lit8 p2, v4, 0x1

    ushr-int/lit8 v5, v3, 0x6

    and-int/lit8 v5, v5, 0x3f

    or-int/2addr v5, v2

    int-to-byte v5, v5

    .line 480
    aput-byte v5, p1, v4

    add-int/lit8 v4, p2, 0x1

    and-int/lit8 v3, v3, 0x3f

    or-int/2addr v3, v2

    int-to-byte v3, v3

    .line 481
    aput-byte v3, p1, p2

    goto :goto_2

    :cond_5
    add-int/lit8 v4, p3, -0x4

    if-gt p2, v4, :cond_8

    add-int/lit8 v4, v1, 0x1

    .line 485
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-eq v4, v5, :cond_7

    .line 486
    invoke-interface {p0, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Character;->isSurrogatePair(CC)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 489
    invoke-static {v3, v1}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v1

    add-int/lit8 v3, p2, 0x1

    ushr-int/lit8 v5, v1, 0x12

    or-int/lit16 v5, v5, 0xf0

    int-to-byte v5, v5

    .line 490
    aput-byte v5, p1, p2

    add-int/lit8 p2, v3, 0x1

    ushr-int/lit8 v5, v1, 0xc

    and-int/lit8 v5, v5, 0x3f

    or-int/2addr v5, v2

    int-to-byte v5, v5

    .line 491
    aput-byte v5, p1, v3

    add-int/lit8 v3, p2, 0x1

    ushr-int/lit8 v5, v1, 0x6

    and-int/lit8 v5, v5, 0x3f

    or-int/2addr v5, v2

    int-to-byte v5, v5

    .line 492
    aput-byte v5, p1, p2

    add-int/lit8 p2, v3, 0x1

    and-int/lit8 v1, v1, 0x3f

    or-int/2addr v1, v2

    int-to-byte v1, v1

    .line 493
    aput-byte v1, p1, v3

    move v1, v4

    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1

    :cond_6
    move v1, v4

    .line 487
    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Unpaired surrogate at index "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 495
    :cond_8
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Failed writing "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p3, " at index "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9
    return p2
.end method

.method private static a(Ljava/lang/CharSequence;Ljava/nio/ByteBuffer;)V
    .locals 3

    .line 408
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->isReadOnly()Z

    move-result v0

    if-nez v0, :cond_1

    .line 410
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 413
    :try_start_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    .line 414
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    add-int/2addr v1, v2

    .line 415
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    .line 412
    invoke-static {p0, v0, v1, v2}, Ldef/zz;->a(Ljava/lang/CharSequence;[BII)I

    move-result p0

    .line 416
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v0

    sub-int/2addr p0, v0

    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 418
    new-instance p1, Ljava/nio/BufferOverflowException;

    invoke-direct {p1}, Ljava/nio/BufferOverflowException;-><init>()V

    .line 419
    invoke-virtual {p1, p0}, Ljava/nio/BufferOverflowException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 420
    throw p1

    .line 423
    :cond_0
    invoke-static {p0, p1}, Ldef/zz;->b(Ljava/lang/CharSequence;Ljava/nio/ByteBuffer;)V

    :goto_0
    return-void

    .line 409
    :cond_1
    new-instance p0, Ljava/nio/ReadOnlyBufferException;

    invoke-direct {p0}, Ljava/nio/ReadOnlyBufferException;-><init>()V

    throw p0
.end method

.method public static aJ(II)I
    .locals 0

    .line 594
    invoke-static {p0}, Ldef/zz;->fk(I)I

    move-result p0

    invoke-static {p1}, Ldef/zz;->fd(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static aK(II)I
    .locals 0

    .line 612
    invoke-static {p0}, Ldef/zz;->fk(I)I

    move-result p0

    invoke-static {p1}, Ldef/zz;->fe(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static aL(II)I
    .locals 0

    .line 665
    invoke-static {p0}, Ldef/zz;->fk(I)I

    move-result p0

    invoke-static {p1}, Ldef/zz;->ff(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static aM(II)I
    .locals 0

    .line 674
    invoke-static {p0}, Ldef/zz;->fk(I)I

    move-result p0

    invoke-static {p1}, Ldef/zz;->fg(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static aN(II)I
    .locals 0

    .line 683
    invoke-static {p0}, Ldef/zz;->fk(I)I

    move-result p0

    invoke-static {p1}, Ldef/zz;->fh(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static aO(II)I
    .locals 0

    .line 700
    invoke-static {p0}, Ldef/zz;->fk(I)I

    move-result p0

    invoke-static {p1}, Ldef/zz;->fi(I)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static aY(J)I
    .locals 0

    .line 758
    invoke-static {p0, p1}, Ldef/zz;->be(J)I

    move-result p0

    return p0
.end method

.method public static aZ(J)I
    .locals 0

    .line 766
    invoke-static {p0, p1}, Ldef/zz;->be(J)I

    move-result p0

    return p0
.end method

.method public static ao(F)I
    .locals 0

    const/4 p0, 0x4

    return p0
.end method

.method public static b(ID)I
    .locals 0

    .line 562
    invoke-static {p0}, Ldef/zz;->fk(I)I

    move-result p0

    invoke-static {p1, p2}, Ldef/zz;->u(D)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method private static b(Ljava/lang/CharSequence;Ljava/nio/ByteBuffer;)V
    .locals 6

    .line 428
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_6

    .line 430
    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    const/16 v3, 0x80

    if-ge v2, v3, :cond_0

    int-to-byte v2, v2

    .line 432
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    goto/16 :goto_2

    :cond_0
    const/16 v4, 0x800

    if-ge v2, v4, :cond_1

    ushr-int/lit8 v4, v2, 0x6

    or-int/lit16 v4, v4, 0x3c0

    int-to-byte v4, v4

    .line 434
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    and-int/lit8 v2, v2, 0x3f

    or-int/2addr v2, v3

    int-to-byte v2, v2

    .line 435
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    goto/16 :goto_2

    :cond_1
    const v4, 0xd800

    if-lt v2, v4, :cond_5

    const v4, 0xdfff

    if-ge v4, v2, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v4, v1, 0x1

    .line 443
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-eq v4, v5, :cond_4

    .line 444
    invoke-interface {p0, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Character;->isSurrogatePair(CC)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 447
    invoke-static {v2, v1}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v1

    ushr-int/lit8 v2, v1, 0x12

    or-int/lit16 v2, v2, 0xf0

    int-to-byte v2, v2

    .line 448
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    ushr-int/lit8 v2, v1, 0xc

    and-int/lit8 v2, v2, 0x3f

    or-int/2addr v2, v3

    int-to-byte v2, v2

    .line 449
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    ushr-int/lit8 v2, v1, 0x6

    and-int/lit8 v2, v2, 0x3f

    or-int/2addr v2, v3

    int-to-byte v2, v2

    .line 450
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    and-int/lit8 v1, v1, 0x3f

    or-int/2addr v1, v3

    int-to-byte v1, v1

    .line 451
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move v1, v4

    goto :goto_2

    :cond_3
    move v1, v4

    .line 445
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unpaired surrogate at index "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    :goto_1
    ushr-int/lit8 v4, v2, 0xc

    or-int/lit16 v4, v4, 0x1e0

    int-to-byte v4, v4

    .line 438
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    ushr-int/lit8 v4, v2, 0x6

    and-int/lit8 v4, v4, 0x3f

    or-int/2addr v4, v3

    int-to-byte v4, v4

    .line 439
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    and-int/lit8 v2, v2, 0x3f

    or-int/2addr v2, v3

    int-to-byte v2, v2

    .line 440
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_6
    return-void
.end method

.method public static bQ(Z)I
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public static ba(J)I
    .locals 0

    const/16 p0, 0x8

    return p0
.end method

.method public static bb(J)I
    .locals 0

    const/16 p0, 0x8

    return p0
.end method

.method public static bc(J)I
    .locals 0

    .line 885
    invoke-static {p0, p1}, Ldef/zz;->bg(J)J

    move-result-wide p0

    invoke-static {p0, p1}, Ldef/zz;->be(J)I

    move-result p0

    return p0
.end method

.method public static be(J)I
    .locals 5

    const-wide/16 v0, -0x80

    and-long/2addr v0, p0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const-wide/16 v0, -0x4000

    and-long/2addr v0, p0

    cmp-long v4, v0, v2

    if-nez v4, :cond_1

    const/4 p0, 0x2

    return p0

    :cond_1
    const-wide/32 v0, -0x200000

    and-long/2addr v0, p0

    cmp-long v4, v0, v2

    if-nez v4, :cond_2

    const/4 p0, 0x3

    return p0

    :cond_2
    const-wide/32 v0, -0x10000000

    and-long/2addr v0, p0

    cmp-long v4, v0, v2

    if-nez v4, :cond_3

    const/4 p0, 0x4

    return p0

    :cond_3
    const-wide v0, -0x800000000L

    and-long/2addr v0, p0

    cmp-long v4, v0, v2

    if-nez v4, :cond_4

    const/4 p0, 0x5

    return p0

    :cond_4
    const-wide v0, -0x40000000000L

    and-long/2addr v0, p0

    cmp-long v4, v0, v2

    if-nez v4, :cond_5

    const/4 p0, 0x6

    return p0

    :cond_5
    const-wide/high16 v0, -0x2000000000000L

    and-long/2addr v0, p0

    cmp-long v4, v0, v2

    if-nez v4, :cond_6

    const/4 p0, 0x7

    return p0

    :cond_6
    const-wide/high16 v0, -0x100000000000000L

    and-long/2addr v0, p0

    cmp-long v4, v0, v2

    if-nez v4, :cond_7

    const/16 p0, 0x8

    return p0

    :cond_7
    const-wide/high16 v0, -0x8000000000000000L

    and-long/2addr p0, v0

    cmp-long v0, p0, v2

    if-nez v0, :cond_8

    const/16 p0, 0x9

    return p0

    :cond_8
    const/16 p0, 0xa

    return p0
.end method

.method public static bg(J)J
    .locals 3

    const/4 v0, 0x1

    shl-long v0, p0, v0

    const/16 v2, 0x3f

    shr-long/2addr p0, v2

    xor-long/2addr p0, v0

    return-wide p0
.end method

.method public static c(IF)I
    .locals 0

    .line 570
    invoke-static {p0}, Ldef/zz;->fk(I)I

    move-result p0

    invoke-static {p1}, Ldef/zz;->ao(F)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static c(ILdef/aah;)I
    .locals 0

    .line 639
    invoke-static {p0}, Ldef/zz;->fk(I)I

    move-result p0

    mul-int/lit8 p0, p0, 0x2

    invoke-static {p1}, Ldef/zz;->d(Ldef/aah;)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static c(I[B)I
    .locals 0

    .line 657
    invoke-static {p0}, Ldef/zz;->fk(I)I

    move-result p0

    invoke-static {p1}, Ldef/zz;->H([B)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static cx(Ljava/lang/String;)I
    .locals 1

    .line 811
    invoke-static {p0}, Ldef/zz;->g(Ljava/lang/CharSequence;)I

    move-result p0

    .line 812
    invoke-static {p0}, Ldef/zz;->fm(I)I

    move-result v0

    add-int/2addr v0, p0

    return v0
.end method

.method public static d(ILdef/aah;)I
    .locals 0

    .line 648
    invoke-static {p0}, Ldef/zz;->fk(I)I

    move-result p0

    invoke-static {p1}, Ldef/zz;->e(Ldef/aah;)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static d(Ldef/aah;)I
    .locals 0

    .line 820
    invoke-virtual {p0}, Ldef/aah;->Jx()I

    move-result p0

    return p0
.end method

.method public static e(Ldef/aah;)I
    .locals 1

    .line 828
    invoke-virtual {p0}, Ldef/aah;->Jx()I

    move-result p0

    .line 829
    invoke-static {p0}, Ldef/zz;->fm(I)I

    move-result v0

    add-int/2addr v0, p0

    return v0
.end method

.method public static f([BII)Ldef/zz;
    .locals 1

    .line 87
    new-instance v0, Ldef/zz;

    invoke-direct {v0, p0, p1, p2}, Ldef/zz;-><init>([BII)V

    return-object v0
.end method

.method public static fd(I)I
    .locals 0

    if-ltz p0, :cond_0

    .line 775
    invoke-static {p0}, Ldef/zz;->fm(I)I

    move-result p0

    return p0

    :cond_0
    const/16 p0, 0xa

    return p0
.end method

.method public static fe(I)I
    .locals 0

    const/4 p0, 0x4

    return p0
.end method

.method public static ff(I)I
    .locals 0

    .line 845
    invoke-static {p0}, Ldef/zz;->fm(I)I

    move-result p0

    return p0
.end method

.method public static fg(I)I
    .locals 0

    .line 853
    invoke-static {p0}, Ldef/zz;->fm(I)I

    move-result p0

    return p0
.end method

.method public static fh(I)I
    .locals 0

    const/4 p0, 0x4

    return p0
.end method

.method public static fi(I)I
    .locals 0

    .line 877
    invoke-static {p0}, Ldef/zz;->fo(I)I

    move-result p0

    invoke-static {p0}, Ldef/zz;->fm(I)I

    move-result p0

    return p0
.end method

.method public static fk(I)I
    .locals 1

    const/4 v0, 0x0

    .line 982
    invoke-static {p0, v0}, Ldef/aak;->aQ(II)I

    move-result p0

    invoke-static {p0}, Ldef/zz;->fm(I)I

    move-result p0

    return p0
.end method

.method public static fm(I)I
    .locals 1

    and-int/lit8 v0, p0, -0x80

    if-nez v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    and-int/lit16 v0, p0, -0x4000

    if-nez v0, :cond_1

    const/4 p0, 0x2

    return p0

    :cond_1
    const/high16 v0, -0x200000

    and-int/2addr v0, p0

    if-nez v0, :cond_2

    const/4 p0, 0x3

    return p0

    :cond_2
    const/high16 v0, -0x10000000

    and-int/2addr p0, v0

    if-nez p0, :cond_3

    const/4 p0, 0x4

    return p0

    :cond_3
    const/4 p0, 0x5

    return p0
.end method

.method public static fo(I)I
    .locals 1

    shl-int/lit8 v0, p0, 0x1

    shr-int/lit8 p0, p0, 0x1f

    xor-int/2addr p0, v0

    return p0
.end method

.method public static g(IJ)I
    .locals 0

    .line 578
    invoke-static {p0}, Ldef/zz;->fk(I)I

    move-result p0

    invoke-static {p1, p2}, Ldef/zz;->aY(J)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method private static g(Ljava/lang/CharSequence;)I
    .locals 5

    .line 340
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 345
    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    const/16 v3, 0x80

    if-ge v2, v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_1
    if-ge v1, v0, :cond_2

    .line 351
    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    const/16 v4, 0x800

    if-ge v3, v4, :cond_1

    rsub-int/lit8 v3, v3, 0x7f

    ushr-int/lit8 v3, v3, 0x1f

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 355
    :cond_1
    invoke-static {p0, v1}, Ldef/zz;->a(Ljava/lang/CharSequence;I)I

    move-result p0

    add-int/2addr v2, p0

    :cond_2
    if-lt v2, v0, :cond_3

    return v2

    .line 362
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UTF-8 length does not fit in int: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v1, v2

    const-wide v3, 0x100000000L

    add-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static h(IJ)I
    .locals 0

    .line 586
    invoke-static {p0}, Ldef/zz;->fk(I)I

    move-result p0

    invoke-static {p1, p2}, Ldef/zz;->aZ(J)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static h(ILjava/lang/String;)I
    .locals 0

    .line 630
    invoke-static {p0}, Ldef/zz;->fk(I)I

    move-result p0

    invoke-static {p1}, Ldef/zz;->cx(Ljava/lang/String;)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static h(IZ)I
    .locals 0

    .line 621
    invoke-static {p0}, Ldef/zz;->fk(I)I

    move-result p0

    invoke-static {p1}, Ldef/zz;->bQ(Z)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static i(IJ)I
    .locals 0

    .line 603
    invoke-static {p0}, Ldef/zz;->fk(I)I

    move-result p0

    invoke-static {p1, p2}, Ldef/zz;->ba(J)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static j(IJ)I
    .locals 0

    .line 692
    invoke-static {p0}, Ldef/zz;->fk(I)I

    move-result p0

    invoke-static {p1, p2}, Ldef/zz;->bb(J)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static k(IJ)I
    .locals 0

    .line 708
    invoke-static {p0}, Ldef/zz;->fk(I)I

    move-result p0

    invoke-static {p1, p2}, Ldef/zz;->bc(J)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method public static u(D)I
    .locals 0

    const/16 p0, 0x8

    return p0
.end method


# virtual methods
.method public G([B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 517
    array-length v0, p1

    invoke-virtual {p0, v0}, Ldef/zz;->fl(I)V

    .line 518
    invoke-virtual {p0, p1}, Ldef/zz;->I([B)V

    return-void
.end method

.method public I([B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 960
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Ldef/zz;->g([BII)V

    return-void
.end method

.method public Jo()I
    .locals 1

    .line 895
    iget-object v0, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    return v0
.end method

.method public Jp()V
    .locals 2

    .line 906
    invoke-virtual {p0}, Ldef/zz;->Jo()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 907
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Did not write as much data as expected."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public a(ID)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 95
    invoke-virtual {p0, p1, v0}, Ldef/zz;->aP(II)V

    .line 96
    invoke-virtual {p0, p2, p3}, Ldef/zz;->t(D)V

    return-void
.end method

.method public a(ILdef/aah;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x3

    .line 158
    invoke-virtual {p0, p1, v0}, Ldef/zz;->aP(II)V

    .line 159
    invoke-virtual {p0, p2}, Ldef/zz;->b(Ldef/aah;)V

    const/4 p2, 0x4

    .line 160
    invoke-virtual {p0, p1, p2}, Ldef/zz;->aP(II)V

    return-void
.end method

.method public aD(II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 123
    invoke-virtual {p0, p1, v0}, Ldef/zz;->aP(II)V

    .line 124
    invoke-virtual {p0, p2}, Ldef/zz;->eX(I)V

    return-void
.end method

.method public aE(II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x5

    .line 137
    invoke-virtual {p0, p1, v0}, Ldef/zz;->aP(II)V

    .line 138
    invoke-virtual {p0, p2}, Ldef/zz;->eY(I)V

    return-void
.end method

.method public aF(II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 180
    invoke-virtual {p0, p1, v0}, Ldef/zz;->aP(II)V

    .line 181
    invoke-virtual {p0, p2}, Ldef/zz;->eZ(I)V

    return-void
.end method

.method public aG(II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 190
    invoke-virtual {p0, p1, v0}, Ldef/zz;->aP(II)V

    .line 191
    invoke-virtual {p0, p2}, Ldef/zz;->fa(I)V

    return-void
.end method

.method public aH(II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x5

    .line 197
    invoke-virtual {p0, p1, v0}, Ldef/zz;->aP(II)V

    .line 198
    invoke-virtual {p0, p2}, Ldef/zz;->fb(I)V

    return-void
.end method

.method public aI(II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 211
    invoke-virtual {p0, p1, v0}, Ldef/zz;->aP(II)V

    .line 212
    invoke-virtual {p0, p2}, Ldef/zz;->fc(I)V

    return-void
.end method

.method public aP(II)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 977
    invoke-static {p1, p2}, Ldef/aak;->aQ(II)I

    move-result p1

    invoke-virtual {p0, p1}, Ldef/zz;->fl(I)V

    return-void
.end method

.method public aT(J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 262
    invoke-virtual {p0, p1, p2}, Ldef/zz;->bd(J)V

    return-void
.end method

.method public aU(J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 267
    invoke-virtual {p0, p1, p2}, Ldef/zz;->bd(J)V

    return-void
.end method

.method public aV(J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 282
    invoke-virtual {p0, p1, p2}, Ldef/zz;->bf(J)V

    return-void
.end method

.method public aW(J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 541
    invoke-virtual {p0, p1, p2}, Ldef/zz;->bf(J)V

    return-void
.end method

.method public aX(J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 551
    invoke-static {p1, p2}, Ldef/zz;->bg(J)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Ldef/zz;->bd(J)V

    return-void
.end method

.method public an(F)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 257
    invoke-static {p1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p1

    invoke-virtual {p0, p1}, Ldef/zz;->fn(I)V

    return-void
.end method

.method public b(IF)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x5

    .line 102
    invoke-virtual {p0, p1, v0}, Ldef/zz;->aP(II)V

    .line 103
    invoke-virtual {p0, p2}, Ldef/zz;->an(F)V

    return-void
.end method

.method b(IILjava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    packed-switch p2, :pswitch_data_0

    .line 1210
    new-instance p1, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unknown type: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1198
    :pswitch_0
    check-cast p3, Ljava/lang/Long;

    .line 1199
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Ldef/zz;->f(IJ)V

    goto/16 :goto_0

    .line 1194
    :pswitch_1
    check-cast p3, Ljava/lang/Integer;

    .line 1195
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Ldef/zz;->aI(II)V

    goto/16 :goto_0

    .line 1190
    :pswitch_2
    check-cast p3, Ljava/lang/Long;

    .line 1191
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Ldef/zz;->e(IJ)V

    goto/16 :goto_0

    .line 1186
    :pswitch_3
    check-cast p3, Ljava/lang/Integer;

    .line 1187
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Ldef/zz;->aH(II)V

    goto/16 :goto_0

    .line 1182
    :pswitch_4
    check-cast p3, Ljava/lang/Integer;

    .line 1183
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Ldef/zz;->aG(II)V

    goto/16 :goto_0

    .line 1178
    :pswitch_5
    check-cast p3, Ljava/lang/Integer;

    .line 1179
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Ldef/zz;->aF(II)V

    goto/16 :goto_0

    .line 1174
    :pswitch_6
    check-cast p3, [B

    .line 1175
    invoke-virtual {p0, p1, p3}, Ldef/zz;->b(I[B)V

    goto :goto_0

    .line 1202
    :pswitch_7
    check-cast p3, Ldef/aah;

    .line 1203
    invoke-virtual {p0, p1, p3}, Ldef/zz;->b(ILdef/aah;)V

    goto :goto_0

    .line 1206
    :pswitch_8
    check-cast p3, Ldef/aah;

    .line 1207
    invoke-virtual {p0, p1, p3}, Ldef/zz;->a(ILdef/aah;)V

    goto :goto_0

    .line 1170
    :pswitch_9
    check-cast p3, Ljava/lang/String;

    .line 1171
    invoke-virtual {p0, p1, p3}, Ldef/zz;->g(ILjava/lang/String;)V

    goto :goto_0

    .line 1166
    :pswitch_a
    check-cast p3, Ljava/lang/Boolean;

    .line 1167
    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {p0, p1, p2}, Ldef/zz;->g(IZ)V

    goto :goto_0

    .line 1162
    :pswitch_b
    check-cast p3, Ljava/lang/Integer;

    .line 1163
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Ldef/zz;->aE(II)V

    goto :goto_0

    .line 1158
    :pswitch_c
    check-cast p3, Ljava/lang/Long;

    .line 1159
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Ldef/zz;->d(IJ)V

    goto :goto_0

    .line 1154
    :pswitch_d
    check-cast p3, Ljava/lang/Integer;

    .line 1155
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Ldef/zz;->aD(II)V

    goto :goto_0

    .line 1150
    :pswitch_e
    check-cast p3, Ljava/lang/Long;

    .line 1151
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Ldef/zz;->b(IJ)V

    goto :goto_0

    .line 1146
    :pswitch_f
    check-cast p3, Ljava/lang/Long;

    .line 1147
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Ldef/zz;->c(IJ)V

    goto :goto_0

    .line 1142
    :pswitch_10
    check-cast p3, Ljava/lang/Float;

    .line 1143
    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-virtual {p0, p1, p2}, Ldef/zz;->b(IF)V

    goto :goto_0

    .line 1138
    :pswitch_11
    check-cast p3, Ljava/lang/Double;

    .line 1139
    invoke-virtual {p3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Ldef/zz;->a(ID)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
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
        :pswitch_0
    .end packed-switch
.end method

.method public b(IJ)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 109
    invoke-virtual {p0, p1, v0}, Ldef/zz;->aP(II)V

    .line 110
    invoke-virtual {p0, p2, p3}, Ldef/zz;->aT(J)V

    return-void
.end method

.method public b(ILdef/aah;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 166
    invoke-virtual {p0, p1, v0}, Ldef/zz;->aP(II)V

    .line 167
    invoke-virtual {p0, p2}, Ldef/zz;->c(Ldef/aah;)V

    return-void
.end method

.method public b(I[B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 173
    invoke-virtual {p0, p1, v0}, Ldef/zz;->aP(II)V

    .line 174
    invoke-virtual {p0, p2}, Ldef/zz;->G([B)V

    return-void
.end method

.method public b(Ldef/aah;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 506
    invoke-virtual {p1, p0}, Ldef/aah;->a(Ldef/zz;)V

    return-void
.end method

.method public bP(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 292
    invoke-virtual {p0, p1}, Ldef/zz;->fj(I)V

    return-void
.end method

.method public bd(J)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    const-wide/16 v0, -0x80

    and-long/2addr v0, p1

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    long-to-int p1, p1

    .line 1018
    invoke-virtual {p0, p1}, Ldef/zz;->fj(I)V

    return-void

    :cond_0
    long-to-int v0, p1

    and-int/lit8 v0, v0, 0x7f

    or-int/lit16 v0, v0, 0x80

    .line 1021
    invoke-virtual {p0, v0}, Ldef/zz;->fj(I)V

    const/4 v0, 0x7

    ushr-long/2addr p1, v0

    goto :goto_0
.end method

.method public bf(J)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1053
    iget-object v0, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v1, 0x8

    if-lt v0, v1, :cond_0

    .line 1056
    iget-object v0, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    return-void

    .line 1054
    :cond_0
    new-instance p1, Ldef/zz$a;

    iget-object p2, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->position()I

    move-result p2

    iget-object v0, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    invoke-direct {p1, p2, v0}, Ldef/zz$a;-><init>(II)V

    throw p1
.end method

.method public c(IJ)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 116
    invoke-virtual {p0, p1, v0}, Ldef/zz;->aP(II)V

    .line 117
    invoke-virtual {p0, p2, p3}, Ldef/zz;->aU(J)V

    return-void
.end method

.method public c(Ldef/aah;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 511
    invoke-virtual {p1}, Ldef/aah;->Jw()I

    move-result v0

    invoke-virtual {p0, v0}, Ldef/zz;->fl(I)V

    .line 512
    invoke-virtual {p1, p0}, Ldef/aah;->a(Ldef/zz;)V

    return-void
.end method

.method public cw(Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 301
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {v0}, Ldef/zz;->fm(I)I

    move-result v0

    .line 302
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    mul-int/lit8 v1, v1, 0x3

    invoke-static {v1}, Ldef/zz;->fm(I)I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 304
    iget-object v1, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    .line 308
    iget-object v2, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    if-lt v2, v0, :cond_0

    .line 311
    iget-object v2, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    add-int v3, v1, v0

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 312
    iget-object v2, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-static {p1, v2}, Ldef/zz;->a(Ljava/lang/CharSequence;Ljava/nio/ByteBuffer;)V

    .line 313
    iget-object p1, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    .line 314
    iget-object v2, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    sub-int v1, p1, v1

    sub-int/2addr v1, v0

    .line 315
    invoke-virtual {p0, v1}, Ldef/zz;->fl(I)V

    .line 316
    iget-object v0, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_0

    .line 309
    :cond_0
    new-instance p1, Ldef/zz$a;

    add-int/2addr v1, v0

    iget-object v0, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    invoke-direct {p1, v1, v0}, Ldef/zz$a;-><init>(II)V

    throw p1

    .line 318
    :cond_1
    invoke-static {p1}, Ldef/zz;->g(Ljava/lang/CharSequence;)I

    move-result v0

    invoke-virtual {p0, v0}, Ldef/zz;->fl(I)V

    .line 319
    iget-object v0, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-static {p1, v0}, Ldef/zz;->a(Ljava/lang/CharSequence;Ljava/nio/ByteBuffer;)V
    :try_end_0
    .catch Ljava/nio/BufferOverflowException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception p1

    .line 322
    new-instance v0, Ldef/zz$a;

    iget-object v1, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    iget-object v2, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    .line 323
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    invoke-direct {v0, v1, v2}, Ldef/zz$a;-><init>(II)V

    .line 324
    invoke-virtual {v0, p1}, Ldef/zz$a;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 325
    throw v0
.end method

.method public d(IJ)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 130
    invoke-virtual {p0, p1, v0}, Ldef/zz;->aP(II)V

    .line 131
    invoke-virtual {p0, p2, p3}, Ldef/zz;->aV(J)V

    return-void
.end method

.method public e(IJ)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 204
    invoke-virtual {p0, p1, v0}, Ldef/zz;->aP(II)V

    .line 205
    invoke-virtual {p0, p2, p3}, Ldef/zz;->aW(J)V

    return-void
.end method

.method public eX(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p1, :cond_0

    .line 273
    invoke-virtual {p0, p1}, Ldef/zz;->fl(I)V

    goto :goto_0

    :cond_0
    int-to-long v0, p1

    .line 276
    invoke-virtual {p0, v0, v1}, Ldef/zz;->bd(J)V

    :goto_0
    return-void
.end method

.method public eY(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 287
    invoke-virtual {p0, p1}, Ldef/zz;->fn(I)V

    return-void
.end method

.method public eZ(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 523
    invoke-virtual {p0, p1}, Ldef/zz;->fl(I)V

    return-void
.end method

.method public f(IJ)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 218
    invoke-virtual {p0, p1, v0}, Ldef/zz;->aP(II)V

    .line 219
    invoke-virtual {p0, p2, p3}, Ldef/zz;->aX(J)V

    return-void
.end method

.method public fa(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 531
    invoke-virtual {p0, p1}, Ldef/zz;->fl(I)V

    return-void
.end method

.method public fb(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 536
    invoke-virtual {p0, p1}, Ldef/zz;->fn(I)V

    return-void
.end method

.method public fc(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 546
    invoke-static {p1}, Ldef/zz;->fo(I)I

    move-result p1

    invoke-virtual {p0, p1}, Ldef/zz;->fl(I)V

    return-void
.end method

.method public fj(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    int-to-byte p1, p1

    .line 955
    invoke-virtual {p0, p1}, Ldef/zz;->h(B)V

    return-void
.end method

.method public fl(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    and-int/lit8 v0, p1, -0x80

    if-nez v0, :cond_0

    .line 992
    invoke-virtual {p0, p1}, Ldef/zz;->fj(I)V

    return-void

    :cond_0
    and-int/lit8 v0, p1, 0x7f

    or-int/lit16 v0, v0, 0x80

    .line 995
    invoke-virtual {p0, v0}, Ldef/zz;->fj(I)V

    ushr-int/lit8 p1, p1, 0x7

    goto :goto_0
.end method

.method public fn(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1043
    iget-object v0, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    .line 1046
    iget-object v0, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    return-void

    .line 1044
    :cond_0
    new-instance p1, Ldef/zz$a;

    iget-object v0, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iget-object v1, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    invoke-direct {p1, v0, v1}, Ldef/zz$a;-><init>(II)V

    throw p1
.end method

.method public g(ILjava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 151
    invoke-virtual {p0, p1, v0}, Ldef/zz;->aP(II)V

    .line 152
    invoke-virtual {p0, p2}, Ldef/zz;->cw(Ljava/lang/String;)V

    return-void
.end method

.method public g(IZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 144
    invoke-virtual {p0, p1, v0}, Ldef/zz;->aP(II)V

    .line 145
    invoke-virtual {p0, p2}, Ldef/zz;->bP(Z)V

    return-void
.end method

.method public g([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 966
    iget-object v0, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    if-lt v0, p3, :cond_0

    .line 967
    iget-object v0, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    return-void

    .line 970
    :cond_0
    new-instance p1, Ldef/zz$a;

    iget-object p2, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->position()I

    move-result p2

    iget-object p3, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->limit()I

    move-result p3

    invoke-direct {p1, p2, p3}, Ldef/zz$a;-><init>(II)V

    throw p1
.end method

.method public h(B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 945
    iget-object v0, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 950
    iget-object v0, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-void

    .line 947
    :cond_0
    new-instance p1, Ldef/zz$a;

    iget-object v0, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iget-object v1, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    invoke-direct {p1, v0, v1}, Ldef/zz$a;-><init>(II)V

    throw p1
.end method

.method public position()I
    .locals 1

    .line 916
    iget-object v0, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    return v0
.end method

.method public reset()V
    .locals 1

    .line 926
    iget-object v0, p0, Ldef/zz;->aFQ:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    return-void
.end method

.method public t(D)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 252
    invoke-static {p1, p2}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Ldef/zz;->bf(J)V

    return-void
.end method
