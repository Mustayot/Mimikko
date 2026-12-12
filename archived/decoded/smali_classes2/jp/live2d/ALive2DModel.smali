.class public abstract Ljp/live2d/ALive2DModel;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;
    }
.end annotation


# static fields
.field public static final a:I = 0x1

.field public static final b:I = 0x2

.field protected static c:I


# instance fields
.field protected dLn:Ldef/buw;

.field protected dLo:Ljp/live2d/b;

.field dLp:Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

.field protected f:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/live2d/ALive2DModel;->dLn:Ldef/buw;

    iput-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    const/4 v0, 0x0

    iput v0, p0, Ljp/live2d/ALive2DModel;->f:I

    sget-object v0, Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;->NOT_SPECIFIED:Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    iput-object v0, p0, Ljp/live2d/ALive2DModel;->dLp:Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    sget v0, Ljp/live2d/ALive2DModel;->c:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ljp/live2d/ALive2DModel;->c:I

    new-instance v0, Ljp/live2d/b;

    invoke-direct {v0, p0}, Ljp/live2d/b;-><init>(Ljp/live2d/ALive2DModel;)V

    iput-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    return-void
.end method

.method public static a(Ljp/live2d/ALive2DModel;Ljava/io/InputStream;)V
    .locals 4

    :try_start_0
    new-instance v0, Ldef/but;

    invoke-direct {v0, p1}, Ldef/but;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v0}, Ldef/but;->aLJ()B

    move-result p1

    invoke-virtual {v0}, Ldef/but;->aLJ()B

    move-result v1

    invoke-virtual {v0}, Ldef/but;->aLJ()B

    move-result v2

    const/16 v3, 0x6d

    if-ne p1, v3, :cond_3

    const/16 p1, 0x6f

    if-ne v1, p1, :cond_3

    const/16 p1, 0x63

    if-ne v2, p1, :cond_3

    invoke-virtual {v0}, Ldef/but;->aLJ()B

    move-result p1

    invoke-virtual {v0, p1}, Ldef/but;->a(I)V

    const/4 v1, 0x1

    const/16 v2, 0xb

    if-gt p1, v2, :cond_2

    invoke-virtual {v0}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/buw;

    const/16 v3, 0x8

    if-lt p1, v3, :cond_1

    invoke-virtual {v0}, Ldef/but;->e()I

    move-result p1

    const v0, -0x77777778

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget p1, p0, Ljp/live2d/ALive2DModel;->f:I

    or-int/2addr p1, v1

    iput p1, p0, Ljp/live2d/ALive2DModel;->f:I

    new-instance p0, Ldef/bum;

    const-string p1, "Model load error , EOF not found."

    invoke-direct {p0, p1}, Ldef/bum;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    invoke-virtual {p0, v2}, Ljp/live2d/ALive2DModel;->a(Ldef/buw;)V

    invoke-virtual {p0}, Ljp/live2d/ALive2DModel;->aLj()Ljp/live2d/b;

    move-result-object p0

    invoke-virtual {p0}, Ljp/live2d/b;->init()V

    return-void

    :cond_2
    iget v0, p0, Ljp/live2d/ALive2DModel;->f:I

    const/4 v3, 0x2

    or-int/2addr v0, v3

    iput v0, p0, Ljp/live2d/ALive2DModel;->f:I

    const-string p0, "Model load error , Illegal data version error ( available : %d < loaded . %d )@ALive2DModel#loadModel()\n"

    new-array v0, v3, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v1

    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ldef/bum;

    invoke-direct {p1, p0}, Ldef/bum;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    new-instance p0, Ldef/bum;

    const-string p1, "Model load error , Unknown fomart."

    invoke-direct {p0, p1}, Ldef/bum;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p0

    new-instance p1, Ldef/bum;

    const-string v0, "Model load error , Unknown error "

    invoke-direct {p1, p0, v0}, Ldef/bum;-><init>(Ljava/lang/Exception;Ljava/lang/String;)V

    throw p1
.end method

.method public static a(Ljp/live2d/ALive2DModel;Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/io/BufferedInputStream;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    const/16 p1, 0x2000

    invoke-direct {v0, v1, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-static {p0, v0}, Ljp/live2d/ALive2DModel;->a(Ljp/live2d/ALive2DModel;Ljava/io/InputStream;)V

    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->close()V

    return-void
.end method


# virtual methods
.method public a(Ldef/bus;)I
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-virtual {v0, p1}, Ljp/live2d/b;->a(Ldef/bus;)I

    move-result p1

    return p1
.end method

.method public a(IFF)V
    .locals 3

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    iget-object v1, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-virtual {v1, p1}, Ljp/live2d/b;->qQ(I)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, p3

    mul-float v1, v1, v2

    mul-float p2, p2, p3

    add-float/2addr v1, p2

    invoke-virtual {v0, p1, v1}, Ljp/live2d/b;->o(IF)V

    return-void
.end method

.method public a(Ldef/buw;)V
    .locals 0

    iput-object p1, p0, Ljp/live2d/ALive2DModel;->dLn:Ldef/buw;

    return-void
.end method

.method public a(Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;)V
    .locals 0

    iput-object p1, p0, Ljp/live2d/ALive2DModel;->dLp:Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    return-void
.end method

.method public a([Ljava/lang/String;[Ljava/lang/String;FF)V
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    cmpl-float v3, p3, v0

    if-nez v3, :cond_2

    const/4 p3, 0x0

    :goto_0
    array-length p4, p1

    if-lt p3, p4, :cond_0

    return-void

    :cond_0
    aget-object p4, p1, p3

    aget-object v3, p2, p3

    invoke-virtual {p0, p4}, Ljp/live2d/ALive2DModel;->mG(Ljava/lang/String;)F

    move-result p4

    cmpl-float p4, p4, v0

    if-eqz p4, :cond_1

    const/4 p4, 0x1

    goto :goto_1

    :cond_1
    const/4 p4, 0x0

    :goto_1
    int-to-float p4, p4

    invoke-virtual {p0, v3, p4}, Ljp/live2d/ALive2DModel;->g(Ljava/lang/String;F)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_2
    array-length v3, p1

    const/high16 v4, 0x3f800000    # 1.0f

    if-ne v3, v1, :cond_7

    aget-object p1, p1, v2

    invoke-virtual {p0, p1}, Ljp/live2d/ALive2DModel;->mG(Ljava/lang/String;)F

    move-result p1

    cmpl-float p1, p1, v0

    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    :goto_2
    aget-object p1, p2, v2

    invoke-virtual {p0, p1}, Ljp/live2d/ALive2DModel;->mJ(Ljava/lang/String;)F

    move-result p2

    div-float/2addr p3, p4

    if-eqz v1, :cond_4

    add-float v0, p2, p3

    cmpl-float p2, v0, v4

    if-lez p2, :cond_6

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_3

    :cond_4
    sub-float/2addr p2, p3

    cmpg-float p3, p2, v0

    if-gez p3, :cond_5

    goto :goto_3

    :cond_5
    move v0, p2

    :cond_6
    :goto_3
    invoke-virtual {p0, p1, v0}, Ljp/live2d/ALive2DModel;->g(Ljava/lang/String;F)V

    goto :goto_8

    :cond_7
    const/4 v3, -0x1

    const/4 v3, 0x0

    const/4 v5, -0x1

    const/4 v6, 0x0

    :goto_4
    array-length v7, p1

    if-lt v3, v7, :cond_8

    goto :goto_6

    :cond_8
    aget-object v7, p1, v3

    invoke-virtual {p0, v7}, Ljp/live2d/ALive2DModel;->mG(Ljava/lang/String;)F

    move-result v7

    cmpl-float v7, v7, v0

    if-eqz v7, :cond_9

    const/4 v7, 0x1

    goto :goto_5

    :cond_9
    const/4 v7, 0x0

    :goto_5
    if-eqz v7, :cond_12

    if-ltz v5, :cond_10

    :goto_6
    if-gez v5, :cond_a

    sget-object p3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string p4, "No Parts Visible/ use default[%s]"

    new-array v0, v1, [Ljava/lang/Object;

    aget-object v1, p1, v2

    aput-object v1, v0, v2

    invoke-virtual {p3, p4, v0}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    invoke-virtual {p0}, Ljp/live2d/ALive2DModel;->aLe()V

    aget-object p3, p1, v2

    invoke-virtual {p0, p3, v4}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;F)V

    invoke-virtual {p0}, Ljp/live2d/ALive2DModel;->aLf()V

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    :cond_a
    :goto_7
    array-length p3, p1

    if-lt v2, p3, :cond_b

    :goto_8
    return-void

    :cond_b
    aget-object p3, p2, v2

    if-ne v5, v2, :cond_c

    invoke-virtual {p0, p3, v6}, Ljp/live2d/ALive2DModel;->g(Ljava/lang/String;F)V

    goto :goto_b

    :cond_c
    invoke-virtual {p0, p3}, Ljp/live2d/ALive2DModel;->mJ(Ljava/lang/String;)F

    move-result p4

    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v1, v6, v0

    if-gez v1, :cond_d

    const/high16 v1, -0x41000000    # -0.5f

    mul-float v1, v1, v6

    div-float/2addr v1, v0

    add-float/2addr v1, v4

    goto :goto_9

    :cond_d
    sub-float v1, v4, v6

    mul-float v1, v1, v0

    div-float/2addr v1, v0

    :goto_9
    sub-float v0, v4, v1

    sub-float v3, v4, v6

    mul-float v0, v0, v3

    const v7, 0x3e19999a    # 0.15f

    cmpl-float v0, v0, v7

    if-lez v0, :cond_e

    div-float/2addr v7, v3

    sub-float v0, v4, v7

    goto :goto_a

    :cond_e
    move v0, v1

    :goto_a
    cmpl-float v1, p4, v0

    if-lez v1, :cond_f

    move p4, v0

    :cond_f
    invoke-virtual {p0, p3, p4}, Ljp/live2d/ALive2DModel;->g(Ljava/lang/String;F)V

    :goto_b
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_10
    aget-object v5, p2, v3

    invoke-virtual {p0, v5}, Ljp/live2d/ALive2DModel;->mJ(Ljava/lang/String;)F

    move-result v5

    div-float v6, p3, p4

    add-float/2addr v5, v6

    cmpl-float v6, v5, v4

    if-lez v6, :cond_11

    move v5, v3

    const/high16 v6, 0x3f800000    # 1.0f

    goto :goto_c

    :cond_11
    move v6, v5

    move v5, v3

    :cond_12
    :goto_c
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_4
.end method

.method public aLd()Ldef/buw;
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLn:Ldef/buw;

    if-nez v0, :cond_0

    new-instance v0, Ldef/buw;

    invoke-direct {v0}, Ldef/buw;-><init>()V

    iput-object v0, p0, Ljp/live2d/ALive2DModel;->dLn:Ldef/buw;

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLn:Ldef/buw;

    invoke-virtual {v0}, Ldef/buw;->initDirect()V

    :cond_0
    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLn:Ldef/buw;

    return-object v0
.end method

.method public aLe()V
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-virtual {v0}, Ljp/live2d/b;->aLe()V

    return-void
.end method

.method public aLf()V
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-virtual {v0}, Ljp/live2d/b;->aLf()V

    return-void
.end method

.method public aLg()I
    .locals 2

    const-string v0, "please override generateModelTextureNo()"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ldef/bvi;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, -0x1

    return v0
.end method

.method public abstract aLh()V
.end method

.method public abstract aLi()V
.end method

.method public aLj()Ljp/live2d/b;
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    return-object v0
.end method

.method public aLk()I
    .locals 1

    iget v0, p0, Ljp/live2d/ALive2DModel;->f:I

    return v0
.end method

.method public abstract aLl()Ldef/bun;
.end method

.method public aLm()Z
    .locals 1

    invoke-virtual {p0}, Ljp/live2d/ALive2DModel;->aLl()Ldef/bun;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bun;->aLm()Z

    move-result v0

    return v0
.end method

.method public aLn()Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLp:Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    return-object v0
.end method

.method public b(IFF)V
    .locals 2

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    iget-object v1, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-virtual {v1, p1}, Ljp/live2d/b;->qQ(I)F

    move-result v1

    mul-float p2, p2, p3

    add-float/2addr v1, p2

    invoke-virtual {v0, p1, v1}, Ljp/live2d/b;->o(IF)V

    return-void
.end method

.method public c(IFF)V
    .locals 3

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    iget-object v1, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-virtual {v1, p1}, Ljp/live2d/b;->qQ(I)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr p2, v2

    mul-float p2, p2, p3

    add-float/2addr p2, v2

    mul-float v1, v1, p2

    invoke-virtual {v0, p1, v1}, Ljp/live2d/b;->o(IF)V

    return-void
.end method

.method public c(Ljava/lang/String;FF)V
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-static {p1}, Ldef/bur;->mO(Ljava/lang/String;)Ldef/bur;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljp/live2d/b;->b(Ldef/bur;)I

    move-result p1

    invoke-virtual {p0, p1, p2, p3}, Ljp/live2d/ALive2DModel;->a(IFF)V

    return-void
.end method

.method public d(Ljava/lang/String;F)V
    .locals 2

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    iget-object v1, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-static {p1}, Ldef/bur;->mO(Ljava/lang/String;)Ldef/bur;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljp/live2d/b;->b(Ldef/bur;)I

    move-result p1

    invoke-virtual {v0, p1, p2}, Ljp/live2d/b;->o(IF)V

    return-void
.end method

.method public d(Ljava/lang/String;FF)V
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-static {p1}, Ldef/bur;->mO(Ljava/lang/String;)Ldef/bur;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljp/live2d/b;->b(Ldef/bur;)I

    move-result p1

    invoke-virtual {p0, p1, p2, p3}, Ljp/live2d/ALive2DModel;->b(IFF)V

    return-void
.end method

.method public e(Ljava/lang/String;F)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1, p2, v0}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;FF)V

    return-void
.end method

.method public e(Ljava/lang/String;FF)V
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-static {p1}, Ldef/bur;->mO(Ljava/lang/String;)Ldef/bur;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljp/live2d/b;->b(Ldef/bur;)I

    move-result p1

    invoke-virtual {p0, p1, p2, p3}, Ljp/live2d/ALive2DModel;->c(IFF)V

    return-void
.end method

.method public f(Ljava/lang/String;F)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1, p2, v0}, Ljp/live2d/ALive2DModel;->e(Ljava/lang/String;FF)V

    return-void
.end method

.method public g(Ljava/lang/String;F)V
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-static {p1}, Ldef/bus;->mP(Ljava/lang/String;)Ldef/bus;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljp/live2d/b;->a(Ldef/bus;)I

    move-result p1

    if-gez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1, p2}, Ljp/live2d/ALive2DModel;->r(IF)V

    return-void
.end method

.method public getCanvasHeight()F
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLn:Ldef/buw;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLn:Ldef/buw;

    invoke-virtual {v0}, Ldef/buw;->getCanvasHeight()F

    move-result v0

    return v0
.end method

.method public getCanvasWidth()F
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLn:Ldef/buw;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLn:Ldef/buw;

    invoke-virtual {v0}, Ldef/buw;->getCanvasWidth()F

    move-result v0

    return v0
.end method

.method public gs(Z)V
    .locals 1

    invoke-virtual {p0}, Ljp/live2d/ALive2DModel;->aLl()Ldef/bun;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bun;->gs(Z)V

    return-void
.end method

.method public init()V
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-virtual {v0}, Ljp/live2d/b;->init()V

    return-void
.end method

.method public mG(Ljava/lang/String;)F
    .locals 2

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    iget-object v1, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-static {p1}, Ldef/bur;->mO(Ljava/lang/String;)Ldef/bur;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljp/live2d/b;->b(Ldef/bur;)I

    move-result p1

    invoke-virtual {v0, p1}, Ljp/live2d/b;->qQ(I)F

    move-result p1

    return p1
.end method

.method public mH(Ljava/lang/String;)I
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-static {p1}, Ldef/bur;->mO(Ljava/lang/String;)Ldef/bur;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljp/live2d/b;->b(Ldef/bur;)I

    move-result p1

    return p1
.end method

.method public mI(Ljava/lang/String;)I
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-static {p1}, Ldef/bus;->mP(Ljava/lang/String;)Ldef/bus;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljp/live2d/b;->a(Ldef/bus;)I

    move-result p1

    return p1
.end method

.method public mJ(Ljava/lang/String;)F
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-static {p1}, Ldef/bus;->mP(Ljava/lang/String;)Ldef/bus;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljp/live2d/b;->a(Ldef/bus;)I

    move-result p1

    if-gez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    invoke-virtual {p0, p1}, Ljp/live2d/ALive2DModel;->qR(I)F

    move-result p1

    return p1
.end method

.method public mK(Ljava/lang/String;)I
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-static {p1}, Ldef/bup;->mN(Ljava/lang/String;)Ldef/bup;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljp/live2d/b;->c(Ldef/bup;)I

    move-result p1

    return p1
.end method

.method public o(IF)V
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-virtual {v0, p1, p2}, Ljp/live2d/b;->o(IF)V

    return-void
.end method

.method public p(IF)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1, p2, v0}, Ljp/live2d/ALive2DModel;->b(IFF)V

    return-void
.end method

.method public q(IF)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1, p2, v0}, Ljp/live2d/ALive2DModel;->c(IFF)V

    return-void
.end method

.method public qP(I)V
    .locals 1

    const-string p1, "please override ALive2DModel#releaseModelTextureNo() \n"

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Ldef/bvi;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public qQ(I)F
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-virtual {v0, p1}, Ljp/live2d/b;->qQ(I)F

    move-result p1

    return p1
.end method

.method public qR(I)F
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-virtual {v0, p1}, Ljp/live2d/b;->qR(I)F

    move-result p1

    return p1
.end method

.method public qS(I)Ldef/buk;
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-virtual {v0, p1}, Ljp/live2d/b;->qS(I)Ldef/buk;

    move-result-object p1

    return-object p1
.end method

.method public qT(I)[F
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-virtual {v0, p1}, Ljp/live2d/b;->rb(I)Ldef/buj;

    move-result-object p1

    instance-of v0, p1, Ldef/bul$a;

    if-eqz v0, :cond_0

    check-cast p1, Ldef/bul$a;

    invoke-virtual {p1}, Ldef/bul$a;->aLB()[F

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public qU(I)[S
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-virtual {v0, p1}, Ljp/live2d/b;->qS(I)Ldef/buk;

    move-result-object p1

    instance-of v0, p1, Ldef/bul;

    if-eqz v0, :cond_0

    check-cast p1, Ldef/bul;

    invoke-virtual {p1}, Ldef/bul;->h()[S

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public r(IF)V
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-virtual {v0, p1, p2}, Ljp/live2d/b;->r(IF)V

    return-void
.end method

.method public update()V
    .locals 1

    iget-object v0, p0, Ljp/live2d/ALive2DModel;->dLo:Ljp/live2d/b;

    invoke-virtual {v0}, Ljp/live2d/b;->update()Z

    return-void
.end method
