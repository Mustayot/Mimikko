.class public abstract Ldef/bun;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bun$a;
    }
.end annotation


# static fields
.field public static final g:I = 0x20


# instance fields
.field protected bEG:F

.field protected dLV:[F

.field protected dMA:Ljava/util/List;

.field protected h:I

.field protected k:F

.field protected m:Z

.field protected n:Z

.field protected o:I

.field protected od:F

.field protected oe:F


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x20

    iput v0, p0, Ldef/bun;->h:I

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldef/bun;->od:F

    iput v0, p0, Ldef/bun;->bEG:F

    iput v0, p0, Ldef/bun;->k:F

    iput v0, p0, Ldef/bun;->oe:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldef/bun;->m:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Ldef/bun;->n:Z

    const/4 v0, -0x1

    iput v0, p0, Ldef/bun;->o:I

    const/16 v0, 0x10

    new-array v0, v0, [F

    iput-object v0, p0, Ldef/bun;->dLV:[F

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/bun;->dMA:Ljava/util/List;

    return-void
.end method


# virtual methods
.method a(I)V
    .locals 0

    iput p1, p0, Ldef/bun;->o:I

    return-void
.end method

.method public a(IFFFF)V
    .locals 1

    iget-object v0, p0, Ldef/bun;->dMA:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Ldef/bun;->dMA:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bun$a;

    iput p2, p1, Ldef/bun$a;->a:F

    iput p3, p1, Ldef/bun$a;->b:F

    iput p4, p1, Ldef/bun$a;->c:F

    iput p5, p1, Ldef/bun$a;->d:F

    :cond_0
    return-void
.end method

.method public abstract a(II[S[F[FFI)V
.end method

.method public aLg()I
    .locals 3

    sget-boolean v0, Ljp/live2d/Live2D;->dLy:Z

    if-eqz v0, :cond_0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "\u30aa\u30fc\u30d0\u30fc\u30e9\u30a4\u30c9\u3059\u308b\u5fc5\u8981\u304c\u3042\u308a\u307e\u3059 @generateModelTextureNo()"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method public aLm()Z
    .locals 1

    iget-boolean v0, p0, Ldef/bun;->n:Z

    return v0
.end method

.method public aLw()V
    .locals 0

    return-void
.end method

.method b()I
    .locals 1

    iget v0, p0, Ldef/bun;->o:I

    return v0
.end method

.method protected b(I)V
    .locals 2

    :goto_0
    iget-object v0, p0, Ldef/bun;->dMA:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v1, p1, 0x1

    if-lt v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Ldef/bun;->dMA:Ljava/util/List;

    new-instance v1, Ldef/bun$a;

    invoke-direct {v1}, Ldef/bun$a;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public e([F)V
    .locals 4

    array-length v0, p1

    const/16 v1, 0x10

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-lt v0, v1, :cond_1

    return-void

    :cond_1
    iget-object v2, p0, Ldef/bun;->dLV:[F

    aget v3, p1, v0

    aput v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public gs(Z)V
    .locals 0

    iput-boolean p1, p0, Ldef/bun;->n:Z

    return-void
.end method

.method public gt(Z)V
    .locals 0

    iput-boolean p1, p0, Ldef/bun;->m:Z

    return-void
.end method

.method public l(FFFF)V
    .locals 3

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    cmpg-float v2, p1, v1

    if-gez v2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    cmpl-float v2, p1, v0

    if-lez v2, :cond_1

    const/high16 p1, 0x3f800000    # 1.0f

    :cond_1
    :goto_0
    cmpg-float v2, p2, v1

    if-gez v2, :cond_2

    const/4 p2, 0x0

    goto :goto_1

    :cond_2
    cmpl-float v2, p2, v0

    if-lez v2, :cond_3

    const/high16 p2, 0x3f800000    # 1.0f

    :cond_3
    :goto_1
    cmpg-float v2, p3, v1

    if-gez v2, :cond_4

    const/4 p3, 0x0

    goto :goto_2

    :cond_4
    cmpl-float v2, p3, v0

    if-lez v2, :cond_5

    const/high16 p3, 0x3f800000    # 1.0f

    :cond_5
    :goto_2
    cmpg-float v2, p4, v1

    if-gez v2, :cond_6

    const/4 p4, 0x0

    goto :goto_3

    :cond_6
    cmpl-float v1, p4, v0

    if-lez v1, :cond_7

    const/high16 p4, 0x3f800000    # 1.0f

    :cond_7
    :goto_3
    iput p1, p0, Ldef/bun;->od:F

    iput p2, p0, Ldef/bun;->bEG:F

    iput p3, p0, Ldef/bun;->k:F

    iput p4, p0, Ldef/bun;->oe:F

    return-void
.end method

.method public qP(I)V
    .locals 2

    sget-boolean p1, Ljp/live2d/Live2D;->dLy:Z

    if-eqz p1, :cond_0

    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "\u30aa\u30fc\u30d0\u30fc\u30e9\u30a4\u30c9\u3059\u308b\u5fc5\u8981\u304c\u3042\u308a\u307e\u3059 @releaseModelTextureNo()"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    :cond_0
    return-void
.end method
