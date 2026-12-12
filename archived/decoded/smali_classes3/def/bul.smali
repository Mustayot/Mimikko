.class public Ldef/bul;
.super Ldef/buk;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bul$a;
    }
.end annotation


# static fields
.field static a:I = 0x0

.field public static final b:I = 0x1e

.field public static final c:I = 0x0

.field public static final d:I = 0x1

.field public static final e:I = 0x2

.field static p:[Z

.field static final synthetic q:Z


# instance fields
.field f:I

.field g:I

.field h:I

.field i:I

.field j:Ljava/util/HashMap;

.field k:[S

.field l:Ljava/util/ArrayList;

.field m:[F

.field n:I

.field o:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-class v0, Ldef/bul;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    sput-boolean v0, Ldef/bul;->q:Z

    const/4 v0, 0x0

    sput v0, Ldef/bul;->a:I

    new-array v0, v1, [Z

    sput-object v0, Ldef/bul;->p:[Z

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ldef/buk;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Ldef/bul;->f:I

    const/4 v0, 0x0

    iput v0, p0, Ldef/bul;->g:I

    iput v0, p0, Ldef/bul;->h:I

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/bul;->j:Ljava/util/HashMap;

    const/4 v0, 0x1

    iput-boolean v0, p0, Ldef/bul;->o:Z

    sget v1, Ldef/bul;->a:I

    add-int/2addr v1, v0

    sput v1, Ldef/bul;->a:I

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Ldef/bul;->f:I

    return v0
.end method

.method public a(Ljp/live2d/b;)Ldef/buj;
    .locals 5

    new-instance p1, Ldef/bul$a;

    invoke-direct {p1, p0, p0}, Ldef/bul$a;-><init>(Ldef/bul;Ldef/buk;)V

    iget v0, p0, Ldef/bul;->g:I

    mul-int/lit8 v0, v0, 0x2

    invoke-virtual {p0}, Ldef/bul;->k()Z

    move-result v1

    iget-object v2, p1, Ldef/bul$a;->dMv:[F

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    iput-object v3, p1, Ldef/bul$a;->dMv:[F

    :cond_0
    new-array v2, v0, [F

    iput-object v2, p1, Ldef/bul$a;->dMv:[F

    iget-object v2, p1, Ldef/bul$a;->c:[F

    if-eqz v2, :cond_1

    iput-object v3, p1, Ldef/bul$a;->c:[F

    :cond_1
    if-eqz v1, :cond_2

    new-array v3, v0, [F

    :cond_2
    iput-object v3, p1, Ldef/bul$a;->c:[F

    sget-boolean v0, Ljp/live2d/a;->f:Z

    if-eqz v0, :cond_4

    iget v0, p0, Ldef/bul;->g:I

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-gez v0, :cond_3

    goto :goto_1

    :cond_3
    shl-int/lit8 v1, v0, 0x1

    iget-object v2, p0, Ldef/bul;->m:[F

    add-int/lit8 v1, v1, 0x1

    const/high16 v3, 0x3f800000    # 1.0f

    iget-object v4, p0, Ldef/bul;->m:[F

    aget v4, v4, v1

    sub-float/2addr v3, v4

    aput v3, v2, v1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_4
    :goto_1
    return-object p1
.end method

.method public a(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Ldef/bul;->j:Ljava/util/HashMap;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    iget-object v0, p0, Ldef/bul;->j:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public a(I)V
    .locals 0

    iput p1, p0, Ldef/bul;->f:I

    return-void
.end method

.method public a(Ldef/bun;Ljp/live2d/b;Ldef/buj;)V
    .locals 10

    sget-boolean v0, Ldef/bul;->q:Z

    if-nez v0, :cond_1

    invoke-virtual {p3}, Ldef/buj;->aLA()Ldef/buk;

    move-result-object v0

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1}, Ljava/lang/AssertionError;-><init>()V

    throw p1

    :cond_1
    :goto_0
    iget-object v0, p3, Ldef/buj;->i:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_2

    return-void

    :cond_2
    move-object v0, p3

    check-cast v0, Ldef/bul$a;

    iget v1, p0, Ldef/bul;->f:I

    if-gez v1, :cond_3

    const/4 v1, 0x1

    const/4 v3, 0x1

    goto :goto_1

    :cond_3
    move v3, v1

    :goto_1
    invoke-virtual {p0, p2, v0}, Ldef/bul;->c(Ljp/live2d/b;Ldef/buj;)F

    move-result p2

    iget v1, p3, Ldef/buj;->bEG:F

    mul-float p2, p2, v1

    iget p3, p3, Ldef/buj;->oe:F

    mul-float v8, p2, p3

    iget-object p2, v0, Ldef/bul$a;->c:[F

    if-eqz p2, :cond_4

    iget-object p2, v0, Ldef/bul$a;->c:[F

    :goto_2
    move-object v6, p2

    goto :goto_3

    :cond_4
    iget-object p2, v0, Ldef/bul$a;->dMv:[F

    goto :goto_2

    :goto_3
    iget-boolean p2, p0, Ldef/bul;->o:Z

    invoke-virtual {p1, p2}, Ldef/bun;->gt(Z)V

    iget p2, p0, Ldef/bul;->h:I

    mul-int/lit8 v4, p2, 0x3

    iget-object v5, p0, Ldef/bul;->k:[S

    iget-object v7, p0, Ldef/bul;->m:[F

    iget v9, p0, Ldef/bul;->n:I

    move-object v2, p1

    invoke-virtual/range {v2 .. v9}, Ldef/bun;->a(II[S[F[FFI)V

    return-void
.end method

.method public a(Ljp/live2d/b;Ldef/buj;)V
    .locals 10

    check-cast p2, Ldef/bul$a;

    sget-boolean v0, Ldef/bul;->q:Z

    if-nez v0, :cond_1

    invoke-virtual {p2}, Ldef/bul$a;->aLA()Ldef/buk;

    move-result-object v0

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1}, Ljava/lang/AssertionError;-><init>()V

    throw p1

    :cond_1
    :goto_0
    iget-object v0, p0, Ldef/bul;->y:Ldef/bvb;

    invoke-virtual {v0, p1}, Ldef/bvb;->a(Ljp/live2d/b;)Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    invoke-super {p0, p1, p2}, Ldef/buk;->a(Ljp/live2d/b;Ldef/buj;)V

    iget-object v0, p2, Ldef/bul$a;->i:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_3

    return-void

    :cond_3
    sget-object v4, Ldef/bul;->p:[Z

    aput-boolean v1, v4, v1

    iget-object v3, p0, Ldef/bul;->y:Ldef/bvb;

    iget v5, p0, Ldef/bul;->g:I

    iget-object v6, p0, Ldef/bul;->l:Ljava/util/ArrayList;

    iget-object v7, p2, Ldef/bul$a;->dMv:[F

    const/4 v8, 0x0

    const/4 v9, 0x2

    move-object v2, p1

    invoke-static/range {v2 .. v9}, Ldef/bvn;->a(Ljp/live2d/b;Ldef/bvb;[ZILjava/util/ArrayList;[FII)V

    return-void
.end method

.method public a(Ljp/live2d/b;Ldef/buj;F)V
    .locals 0

    check-cast p2, Ldef/bul$a;

    iget-object p1, p2, Ldef/bul$a;->c:[F

    if-eqz p1, :cond_0

    iget-object p1, p2, Ldef/bul$a;->c:[F

    goto :goto_0

    :cond_0
    iget-object p1, p2, Ldef/bul$a;->dMv:[F

    :goto_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Not Implemented "

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public b(Ljp/live2d/b;Ldef/buj;)V
    .locals 12

    :try_start_0
    sget-boolean v0, Ldef/bul;->q:Z

    if-nez v0, :cond_1

    invoke-virtual {p2}, Ldef/buj;->aLA()Ldef/buk;

    move-result-object v0

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1}, Ljava/lang/AssertionError;-><init>()V

    throw p1

    :cond_1
    :goto_0
    iget-object v0, p2, Ldef/buj;->i:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    check-cast p2, Ldef/bul$a;

    if-nez v0, :cond_5

    invoke-super {p0, p1, p2}, Ldef/buk;->b(Ljp/live2d/b;Ldef/buj;)V

    invoke-virtual {p0}, Ldef/bul;->k()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Ldef/bul;->j()Ldef/buo;

    move-result-object v0

    iget v2, p2, Ldef/bul$a;->a:I

    const/4 v3, -0x2

    if-ne v2, v3, :cond_2

    invoke-virtual {p1, v0}, Ljp/live2d/b;->d(Ldef/buo;)I

    move-result v2

    iput v2, p2, Ldef/bul$a;->a:I

    :cond_2
    iget v2, p2, Ldef/bul$a;->a:I

    const/4 v3, 0x1

    if-gez v2, :cond_3

    sget-boolean p1, Ljp/live2d/Live2D;->dLw:Z

    if-eqz p1, :cond_5

    const-string p1, "Not supported base :: %s"

    new-array p2, v3, [Ljava/lang/Object;

    aput-object v0, p2, v1

    invoke-static {p1, p2}, Ldef/bvi;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    iget v0, p2, Ldef/bul$a;->a:I

    invoke-virtual {p1, v0}, Ljp/live2d/b;->qX(I)Ldef/buc;

    move-result-object v4

    iget v0, p2, Ldef/bul$a;->a:I

    invoke-virtual {p1, v0}, Ljp/live2d/b;->ra(I)Ldef/buh;

    move-result-object v0

    if-eqz v4, :cond_4

    invoke-virtual {v0}, Ldef/buh;->d()Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v7, p2, Ldef/bul$a;->dMv:[F

    iget-object v8, p2, Ldef/bul$a;->c:[F

    iget v9, p0, Ldef/bul;->g:I

    const/4 v10, 0x0

    const/4 v11, 0x2

    move-object v5, p1

    move-object v6, v0

    invoke-virtual/range {v4 .. v11}, Ldef/buc;->a(Ljp/live2d/b;Ldef/buh;[F[FIII)V

    iput-boolean v3, p2, Ldef/bul$a;->k:Z

    goto :goto_1

    :cond_4
    iput-boolean v1, p2, Ldef/bul$a;->k:Z

    :goto_1
    invoke-virtual {v0}, Ldef/buh;->aLz()F

    move-result p1

    iput p1, p2, Ldef/bul$a;->oe:F
    :try_end_0
    .catch Ldef/bum; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_5
    :goto_2
    return-void

    :catch_0
    move-exception p1

    new-instance p2, Ldef/bum;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DrawError"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ldef/bul;->i()Ldef/bup;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bup;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " DDTexture/catch@setupTransform"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, p1, v0}, Ldef/bum;-><init>(Ljava/lang/Exception;Ljava/lang/String;)V

    throw p2

    :catch_1
    move-exception p1

    throw p1
.end method

.method public b()[F
    .locals 1

    iget-object v0, p0, Ldef/bul;->m:[F

    return-object v0
.end method

.method public c()I
    .locals 1

    iget v0, p0, Ldef/bul;->i:I

    return v0
.end method

.method public d()I
    .locals 1

    iget v0, p0, Ldef/bul;->g:I

    return v0
.end method

.method public e()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public f()V
    .locals 1

    new-instance v0, Ldef/bvb;

    invoke-direct {v0}, Ldef/bvb;-><init>()V

    iput-object v0, p0, Ldef/bul;->y:Ldef/bvb;

    iget-object v0, p0, Ldef/bul;->y:Ldef/bvb;

    invoke-virtual {v0}, Ldef/bvb;->a()V

    return-void
.end method

.method public g()V
    .locals 9

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "  texNo( %d ) , numPts( %d ) , numPolygons( %d ) \n"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    iget v3, p0, Ldef/bul;->f:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    iget v3, p0, Ldef/bul;->g:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v2, v5

    iget v3, p0, Ldef/bul;->h:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v6, 0x2

    aput-object v3, v2, v6

    invoke-virtual {v0, v1, v2}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "  index array = { "

    new-array v2, v4, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Ldef/bul;->k:[S

    array-length v1, v1

    if-lt v0, v1, :cond_2

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "\n  pivot points"

    new-array v2, v4, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    const/4 v1, 0x0

    :goto_1
    iget-object v0, p0, Ldef/bul;->l:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v1, v0, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "\n"

    new-array v2, v4, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    return-void

    :cond_0
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "\n    points[%d] = "

    new-array v3, v5, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v3, v4

    invoke-virtual {v0, v2, v3}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    iget-object v0, p0, Ldef/bul;->l:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, [F

    const/4 v0, 0x0

    :goto_2
    array-length v3, v2

    if-lt v0, v3, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v6, "%6.2f, "

    new-array v7, v5, [Ljava/lang/Object;

    aget v8, v2, v0

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    aput-object v8, v7, v4

    invoke-virtual {v3, v6, v7}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "%5d ,"

    new-array v3, v5, [Ljava/lang/Object;

    iget-object v6, p0, Ldef/bul;->k:[S

    aget-short v6, v6, v0

    invoke-static {v6}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v6

    aput-object v6, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public h()[S
    .locals 1

    iget-object v0, p0, Ldef/bul;->k:[S

    return-object v0
.end method

.method public readV2(Ldef/but;)V
    .locals 4

    invoke-super {p0, p1}, Ldef/buk;->readV2(Ldef/but;)V

    invoke-virtual {p1}, Ldef/but;->e()I

    move-result v0

    iput v0, p0, Ldef/bul;->f:I

    invoke-virtual {p1}, Ldef/but;->e()I

    move-result v0

    iput v0, p0, Ldef/bul;->g:I

    invoke-virtual {p1}, Ldef/but;->e()I

    move-result v0

    iput v0, p0, Ldef/bul;->h:I

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iget v1, p0, Ldef/bul;->h:I

    mul-int/lit8 v1, v1, 0x3

    new-array v1, v1, [S

    iput-object v1, p0, Ldef/bul;->k:[S

    iget v1, p0, Ldef/bul;->h:I

    mul-int/lit8 v1, v1, 0x3

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-gez v1, :cond_5

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iput-object v0, p0, Ldef/bul;->l:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    iput-object v0, p0, Ldef/bul;->m:[F

    invoke-virtual {p1}, Ldef/but;->a()I

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-lt v0, v1, :cond_3

    invoke-virtual {p1}, Ldef/but;->e()I

    move-result v0

    iput v0, p0, Ldef/bul;->i:I

    iget v0, p0, Ldef/bul;->i:I

    if-eqz v0, :cond_4

    iget v0, p0, Ldef/bul;->i:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ldef/but;->e()I

    move-result p1

    iget-object v0, p0, Ldef/bul;->j:Ljava/util/HashMap;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ldef/bul;->j:Ljava/util/HashMap;

    :cond_0
    iget-object v0, p0, Ldef/bul;->j:Ljava/util/HashMap;

    const-string v1, "BK_OPTION_COLOR"

    new-instance v3, Ljava/lang/Integer;

    invoke-direct {v3, p1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    iget p1, p0, Ldef/bul;->i:I

    and-int/lit8 p1, p1, 0x1e

    if-eqz p1, :cond_2

    iget p1, p0, Ldef/bul;->i:I

    and-int/lit8 p1, p1, 0x1e

    shr-int/lit8 p1, p1, 0x1

    iput p1, p0, Ldef/bul;->n:I

    goto :goto_1

    :cond_2
    iput v2, p0, Ldef/bul;->n:I

    :goto_1
    iget p1, p0, Ldef/bul;->i:I

    and-int/lit8 p1, p1, 0x20

    if-eqz p1, :cond_4

    iput-boolean v2, p0, Ldef/bul;->o:Z

    goto :goto_2

    :cond_3
    iput v2, p0, Ldef/bul;->i:I

    :cond_4
    :goto_2
    return-void

    :cond_5
    iget-object v2, p0, Ldef/bul;->k:[S

    aget v3, v0, v1

    int-to-short v3, v3

    aput-short v3, v2, v1

    add-int/lit8 v1, v1, -0x1

    goto :goto_0
.end method
