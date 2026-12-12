.class public Ldef/but;
.super Ljava/lang/Object;


# instance fields
.field a:Ljava/io/InputStream;

.field b:[B

.field d:[B

.field dMC:Ljava/nio/ByteBuffer;

.field e:I

.field f:I

.field g:I

.field h:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x8

    new-array v0, v0, [B

    iput-object v0, p0, Ldef/but;->b:[B

    iget-object v0, p0, Ldef/but;->b:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Ldef/but;->dMC:Ljava/nio/ByteBuffer;

    const/16 v0, 0x3e8

    new-array v0, v0, [B

    iput-object v0, p0, Ldef/but;->d:[B

    const/4 v0, 0x0

    iput v0, p0, Ldef/but;->e:I

    iput v0, p0, Ldef/but;->f:I

    iput v0, p0, Ldef/but;->g:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/but;->h:Ljava/util/ArrayList;

    iput-object p1, p0, Ldef/but;->a:Ljava/io/InputStream;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x8

    new-array v0, v0, [B

    iput-object v0, p0, Ldef/but;->b:[B

    iget-object v0, p0, Ldef/but;->b:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Ldef/but;->dMC:Ljava/nio/ByteBuffer;

    const/16 v0, 0x3e8

    new-array v0, v0, [B

    iput-object v0, p0, Ldef/but;->d:[B

    const/4 v0, 0x0

    iput v0, p0, Ldef/but;->e:I

    iput v0, p0, Ldef/but;->f:I

    iput v0, p0, Ldef/but;->g:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/but;->h:Ljava/util/ArrayList;

    iput p2, p0, Ldef/but;->g:I

    iput-object p1, p0, Ldef/but;->a:Ljava/io/InputStream;

    return-void
.end method

.method public static G(Ljava/io/InputStream;)I
    .locals 4

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v0

    and-int/lit16 v1, v0, 0x80

    if-nez v1, :cond_0

    and-int/lit16 p0, v0, 0xff

    return p0

    :cond_0
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v1

    and-int/lit16 v2, v1, 0x80

    if-nez v2, :cond_1

    and-int/lit8 p0, v0, 0x7f

    shl-int/lit8 p0, p0, 0x7

    and-int/lit8 v0, v1, 0x7f

    or-int/2addr p0, v0

    return p0

    :cond_1
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v2

    and-int/lit16 v3, v2, 0x80

    if-nez v3, :cond_2

    and-int/lit8 p0, v0, 0x7f

    shl-int/lit8 p0, p0, 0xe

    and-int/lit8 v0, v1, 0x7f

    shl-int/lit8 v0, v0, 0x7

    or-int/2addr p0, v0

    and-int/lit16 v0, v2, 0xff

    or-int/2addr p0, v0

    return p0

    :cond_2
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result p0

    and-int/lit16 v3, p0, 0x80

    if-nez v3, :cond_3

    and-int/lit8 v0, v0, 0x7f

    shl-int/lit8 v0, v0, 0x15

    and-int/lit8 v1, v1, 0x7f

    shl-int/lit8 v1, v1, 0xe

    or-int/2addr v0, v1

    and-int/lit8 v1, v2, 0x7f

    shl-int/lit8 v1, v1, 0x7

    or-int/2addr v0, v1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0

    :cond_3
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "Not supported  _"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private p()V
    .locals 1

    iget v0, p0, Ldef/but;->e:I

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Ldef/but;->e:I

    :cond_0
    return-void
.end method


# virtual methods
.method public Wi()F
    .locals 4

    invoke-direct {p0}, Ldef/but;->p()V

    iget-object v0, p0, Ldef/but;->a:Ljava/io/InputStream;

    iget-object v1, p0, Ldef/but;->b:[B

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    iget-object v0, p0, Ldef/but;->dMC:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v0, p0, Ldef/but;->dMC:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v0

    return v0
.end method

.method public Wx()Z
    .locals 4

    iget v0, p0, Ldef/but;->e:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Ldef/but;->a:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    iput v0, p0, Ldef/but;->f:I

    goto :goto_0

    :cond_0
    iget v0, p0, Ldef/but;->e:I

    const/16 v2, 0x8

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Ldef/but;->a:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    iput v0, p0, Ldef/but;->f:I

    iput v1, p0, Ldef/but;->e:I

    :cond_1
    :goto_0
    iget v0, p0, Ldef/but;->f:I

    iget v2, p0, Ldef/but;->e:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Ldef/but;->e:I

    rsub-int/lit8 v2, v2, 0x7

    shr-int/2addr v0, v2

    const/4 v2, 0x1

    and-int/2addr v0, v2

    if-ne v0, v2, :cond_2

    return v2

    :cond_2
    return v1
.end method

.method public a()I
    .locals 1

    iget v0, p0, Ldef/but;->g:I

    return v0
.end method

.method public a(I)V
    .locals 0

    iput p1, p0, Ldef/but;->g:I

    return-void
.end method

.method public aLI()D
    .locals 4

    invoke-direct {p0}, Ldef/but;->p()V

    iget-object v0, p0, Ldef/but;->a:Ljava/io/InputStream;

    iget-object v1, p0, Ldef/but;->b:[B

    const/4 v2, 0x0

    const/16 v3, 0x8

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    iget-object v0, p0, Ldef/but;->dMC:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v0, p0, Ldef/but;->dMC:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getDouble()D

    move-result-wide v0

    return-wide v0
.end method

.method public aLJ()B
    .locals 1

    invoke-direct {p0}, Ldef/but;->p()V

    iget-object v0, p0, Ldef/but;->a:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    int-to-byte v0, v0

    return v0
.end method

.method public aLK()S
    .locals 4

    invoke-direct {p0}, Ldef/but;->p()V

    iget-object v0, p0, Ldef/but;->a:Ljava/io/InputStream;

    iget-object v1, p0, Ldef/but;->b:[B

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    iget-object v0, p0, Ldef/but;->dMC:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v0, p0, Ldef/but;->dMC:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    return v0
.end method

.method public aLL()[I
    .locals 4

    invoke-direct {p0}, Ldef/but;->p()V

    invoke-virtual {p0}, Ldef/but;->b()I

    move-result v0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0}, Ldef/but;->e()I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public aLM()[F
    .locals 4

    invoke-direct {p0}, Ldef/but;->p()V

    invoke-virtual {p0}, Ldef/but;->b()I

    move-result v0

    new-array v1, v0, [F

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0}, Ldef/but;->Wi()F

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public aLN()[D
    .locals 5

    invoke-direct {p0}, Ldef/but;->p()V

    invoke-virtual {p0}, Ldef/but;->b()I

    move-result v0

    new-array v1, v0, [D

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p0}, Ldef/but;->aLI()D

    move-result-wide v3

    aput-wide v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public aLO()Ljava/lang/Object;
    .locals 1

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Ldef/but;->rf(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public b()I
    .locals 1

    iget-object v0, p0, Ldef/but;->a:Ljava/io/InputStream;

    invoke-static {v0}, Ldef/but;->G(Ljava/io/InputStream;)I

    move-result v0

    return v0
.end method

.method public e()I
    .locals 4

    invoke-direct {p0}, Ldef/but;->p()V

    iget-object v0, p0, Ldef/but;->a:Ljava/io/InputStream;

    iget-object v1, p0, Ldef/but;->b:[B

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    iget-object v0, p0, Ldef/but;->dMC:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v0, p0, Ldef/but;->dMC:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    return v0
.end method

.method public h()J
    .locals 4

    invoke-direct {p0}, Ldef/but;->p()V

    iget-object v0, p0, Ldef/but;->a:Ljava/io/InputStream;

    iget-object v1, p0, Ldef/but;->b:[B

    const/4 v2, 0x0

    const/16 v3, 0x8

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    iget-object v0, p0, Ldef/but;->dMC:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v0, p0, Ldef/but;->dMC:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public i()Z
    .locals 1

    invoke-direct {p0}, Ldef/but;->p()V

    iget-object v0, p0, Ldef/but;->a:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public j()Ljava/lang/String;
    .locals 5

    invoke-direct {p0}, Ldef/but;->p()V

    invoke-virtual {p0}, Ldef/but;->b()I

    move-result v0

    iget-object v1, p0, Ldef/but;->d:[B

    array-length v1, v1

    if-ge v1, v0, :cond_0

    new-array v1, v0, [B

    iput-object v1, p0, Ldef/but;->d:[B

    :cond_0
    iget-object v1, p0, Ldef/but;->a:Ljava/io/InputStream;

    iget-object v2, p0, Ldef/but;->d:[B

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v0}, Ljava/io/InputStream;->read([BII)I

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Ldef/but;->d:[B

    const-string v4, "UTF-8"

    invoke-direct {v1, v2, v3, v0, v4}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    return-object v1
.end method

.method public rf(I)Ljava/lang/Object;
    .locals 1

    invoke-direct {p0}, Ldef/but;->p()V

    if-gez p1, :cond_0

    invoke-virtual {p0}, Ldef/but;->b()I

    move-result p1

    :cond_0
    const/16 v0, 0x21

    if-ne p1, v0, :cond_2

    invoke-virtual {p0}, Ldef/but;->e()I

    move-result p1

    if-ltz p1, :cond_1

    iget-object v0, p0, Ldef/but;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_1

    iget-object v0, p0, Ldef/but;->h:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_1
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "illegal refNo @Breader"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-virtual {p0, p1}, Ldef/but;->rg(I)Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, Ldef/but;->h:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p1
.end method

.method public rg(I)Ljava/lang/Object;
    .locals 11

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    const/16 v1, 0x32

    if-ne p1, v1, :cond_1

    invoke-virtual {p0}, Ldef/but;->j()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldef/bup;->mN(Ljava/lang/String;)Ldef/bup;

    move-result-object p1

    return-object p1

    :cond_1
    const/16 v1, 0x33

    if-ne p1, v1, :cond_2

    invoke-virtual {p0}, Ldef/but;->j()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldef/buo;->mM(Ljava/lang/String;)Ldef/buo;

    move-result-object p1

    return-object p1

    :cond_2
    const/16 v1, 0x86

    if-ne p1, v1, :cond_3

    invoke-virtual {p0}, Ldef/but;->j()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldef/bus;->mP(Ljava/lang/String;)Ldef/bus;

    move-result-object p1

    return-object p1

    :cond_3
    const/16 v1, 0x3c

    if-ne p1, v1, :cond_4

    invoke-virtual {p0}, Ldef/but;->j()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldef/bur;->mO(Ljava/lang/String;)Ldef/bur;

    move-result-object p1

    return-object p1

    :cond_4
    const/16 v1, 0x30

    if-lt p1, v1, :cond_6

    invoke-static {p1}, Ldef/buu;->rf(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/buv;

    if-eqz p1, :cond_5

    invoke-interface {p1, p0}, Ldef/buv;->readV2(Ldef/but;)V

    return-object p1

    :cond_5
    return-object v0

    :cond_6
    packed-switch p1, :pswitch_data_0

    new-instance p1, Ljava/lang/Exception;

    const-string v0, "not impl : readObject() NO DEF"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-virtual {p0}, Ldef/but;->aLM()[F

    move-result-object p1

    return-object p1

    :pswitch_1
    invoke-virtual {p0}, Ldef/but;->aLN()[D

    move-result-object p1

    return-object p1

    :pswitch_2
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Not Implemented "

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_3
    new-instance p1, Ldef/bvd;

    invoke-virtual {p0}, Ldef/but;->e()I

    move-result v0

    invoke-virtual {p0}, Ldef/but;->e()I

    move-result v1

    invoke-direct {p1, v0, v1}, Ldef/bvd;-><init>(II)V

    return-object p1

    :pswitch_4
    new-instance p1, Ldef/bvf;

    invoke-virtual {p0}, Ldef/but;->e()I

    move-result v0

    invoke-virtual {p0}, Ldef/but;->e()I

    move-result v1

    invoke-virtual {p0}, Ldef/but;->e()I

    move-result v2

    invoke-virtual {p0}, Ldef/but;->e()I

    move-result v3

    invoke-direct {p1, v0, v1, v2, v3}, Ldef/bvf;-><init>(IIII)V

    return-object p1

    :pswitch_5
    new-instance p1, Ldef/bug;

    invoke-virtual {p0}, Ldef/but;->aLI()D

    move-result-wide v0

    double-to-float v5, v0

    invoke-virtual {p0}, Ldef/but;->aLI()D

    move-result-wide v0

    double-to-float v6, v0

    invoke-virtual {p0}, Ldef/but;->aLI()D

    move-result-wide v0

    double-to-float v7, v0

    invoke-virtual {p0}, Ldef/but;->aLI()D

    move-result-wide v0

    double-to-float v8, v0

    invoke-virtual {p0}, Ldef/but;->aLI()D

    move-result-wide v0

    double-to-float v9, v0

    invoke-virtual {p0}, Ldef/but;->aLI()D

    move-result-wide v0

    double-to-float v10, v0

    move-object v4, p1

    invoke-direct/range {v4 .. v10}, Ldef/bug;-><init>(FFFFFF)V

    return-object p1

    :pswitch_6
    invoke-virtual {p0}, Ldef/but;->aLL()[I

    move-result-object p1

    return-object p1

    :pswitch_7
    invoke-virtual {p0}, Ldef/but;->b()I

    move-result p1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    :goto_0
    if-lt v1, p1, :cond_7

    return-object v0

    :cond_7
    invoke-virtual {p0}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :pswitch_8
    new-instance p1, Ldef/bve;

    invoke-virtual {p0}, Ldef/but;->Wi()F

    move-result v0

    invoke-virtual {p0}, Ldef/but;->Wi()F

    move-result v1

    invoke-direct {p1, v0, v1}, Ldef/bve;-><init>(FF)V

    return-object p1

    :pswitch_9
    new-instance p1, Ldef/bve;

    invoke-virtual {p0}, Ldef/but;->aLI()D

    move-result-wide v0

    double-to-float v0, v0

    invoke-virtual {p0}, Ldef/but;->aLI()D

    move-result-wide v1

    double-to-float v1, v1

    invoke-direct {p1, v0, v1}, Ldef/bve;-><init>(FF)V

    return-object p1

    :pswitch_a
    new-instance p1, Ldef/bvg;

    invoke-virtual {p0}, Ldef/but;->Wi()F

    move-result v0

    invoke-virtual {p0}, Ldef/but;->Wi()F

    move-result v1

    invoke-virtual {p0}, Ldef/but;->Wi()F

    move-result v2

    invoke-virtual {p0}, Ldef/but;->Wi()F

    move-result v3

    invoke-direct {p1, v0, v1, v2, v3}, Ldef/bvg;-><init>(FFFF)V

    return-object p1

    :pswitch_b
    new-instance p1, Ldef/bvg;

    invoke-virtual {p0}, Ldef/but;->aLI()D

    move-result-wide v0

    double-to-float v0, v0

    invoke-virtual {p0}, Ldef/but;->aLI()D

    move-result-wide v1

    double-to-float v1, v1

    invoke-virtual {p0}, Ldef/but;->aLI()D

    move-result-wide v2

    double-to-float v2, v2

    invoke-virtual {p0}, Ldef/but;->aLI()D

    move-result-wide v3

    double-to-float v3, v3

    invoke-direct {p1, v0, v1, v2, v3}, Ldef/bvg;-><init>(FFFF)V

    return-object p1

    :pswitch_c
    invoke-virtual {p0}, Ldef/but;->e()I

    move-result p1

    new-instance v0, Ldef/bvc;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Ldef/bvc;-><init>(IZ)V

    return-object v0

    :pswitch_d
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "not impl : readObject() of 2-9 ,18,19,20,24,28"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_e
    invoke-virtual {p0}, Ldef/but;->j()Ljava/lang/String;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_e
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_d
        :pswitch_6
        :pswitch_1
        :pswitch_0
        :pswitch_d
    .end packed-switch
.end method
