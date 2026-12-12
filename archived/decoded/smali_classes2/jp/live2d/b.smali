.class public Ljp/live2d/b;
.super Ljava/lang/Object;


# static fields
.field static final E:Z = false

.field private static final F:I = 0x20

.field static a:Z = true

.field static final bhW:S = -0x1s

.field static final c:S = -0x1s

.field static final d:Z = false

.field static final dLQ:F = -1000000.0f

.field static final e:Z = true

.field static final g:F = 1000000.0f


# instance fields
.field dLR:Ljp/live2d/ALive2DModel;

.field dLS:[Ldef/bur;

.field dLT:[F

.field dLU:[F

.field dLV:[F

.field dLW:[Z

.field dLX:Ljava/util/ArrayList;

.field dLY:Ljava/util/ArrayList;

.field dLZ:Ljava/util/ArrayList;

.field dMa:Ljava/util/ArrayList;

.field dMb:Ljava/util/ArrayList;

.field dMc:[S

.field dMd:[S

.field dMe:[S

.field dMf:[S

.field dMg:[F

.field h:Z

.field j:I

.field k:I

.field m:[F

.field q:[F

.field u:Ljava/util/HashMap;

.field y:Ljava/util/ArrayList;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljp/live2d/ALive2DModel;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/live2d/b;->h:Z

    const/4 v0, -0x1

    iput v0, p0, Ljp/live2d/b;->j:I

    const/4 v0, 0x0

    iput v0, p0, Ljp/live2d/b;->k:I

    const/16 v0, 0x20

    new-array v1, v0, [Ldef/bur;

    iput-object v1, p0, Ljp/live2d/b;->dLS:[Ldef/bur;

    new-array v1, v0, [F

    iput-object v1, p0, Ljp/live2d/b;->m:[F

    new-array v1, v0, [F

    iput-object v1, p0, Ljp/live2d/b;->dLT:[F

    new-array v1, v0, [F

    iput-object v1, p0, Ljp/live2d/b;->dLU:[F

    new-array v1, v0, [F

    iput-object v1, p0, Ljp/live2d/b;->dLV:[F

    new-array v1, v0, [F

    iput-object v1, p0, Ljp/live2d/b;->q:[F

    new-array v0, v0, [Z

    iput-object v0, p0, Ljp/live2d/b;->dLW:[Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/live2d/b;->dLX:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/live2d/b;->dLY:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/live2d/b;->dLZ:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/live2d/b;->dMa:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/live2d/b;->dMb:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/live2d/b;->y:Ljava/util/ArrayList;

    const/16 v0, 0x41

    new-array v0, v0, [S

    iput-object v0, p0, Ljp/live2d/b;->dMf:[S

    const/16 v0, 0xa

    new-array v0, v0, [F

    iput-object v0, p0, Ljp/live2d/b;->dMg:[F

    iput-object p1, p0, Ljp/live2d/b;->dLR:Ljp/live2d/ALive2DModel;

    return-void
.end method

.method private a()V
    .locals 1

    iget-object v0, p0, Ljp/live2d/b;->dLX:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Ljp/live2d/b;->dLY:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Ljp/live2d/b;->dLZ:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Ljp/live2d/b;->u:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ljp/live2d/b;->u:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    :cond_0
    iget-object v0, p0, Ljp/live2d/b;->dMa:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Ljp/live2d/b;->dMb:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Ljp/live2d/b;->y:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method


# virtual methods
.method public P(FF)V
    .locals 6

    iget-object v0, p0, Ljp/live2d/b;->dMc:[S

    array-length v0, v0

    const/4 v1, 0x0

    :goto_0
    if-lt v1, v0, :cond_0

    return-void

    :cond_0
    iget-object v2, p0, Ljp/live2d/b;->dMc:[S

    aget-short v2, v2, v1

    const/4 v3, -0x1

    if-ne v2, v3, :cond_1

    goto :goto_2

    :cond_1
    :goto_1
    iget-object v4, p0, Ljp/live2d/b;->dMb:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/buj;

    invoke-virtual {v4}, Ldef/buj;->c()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v4}, Ldef/buj;->aLA()Ldef/buk;

    move-result-object v5

    invoke-virtual {v5, p0, v4, p1}, Ldef/buk;->a(Ljp/live2d/b;Ldef/buj;F)V

    add-float/2addr p1, p2

    :cond_2
    iget-object v4, p0, Ljp/live2d/b;->dMe:[S

    aget-short v4, v4, v2

    if-le v4, v2, :cond_4

    if-ne v4, v3, :cond_3

    goto :goto_2

    :cond_3
    move v2, v4

    goto :goto_1

    :cond_4
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public a(Ldef/bur;FFF)I
    .locals 5

    iget v0, p0, Ljp/live2d/b;->k:I

    iget-object v1, p0, Ljp/live2d/b;->dLS:[Ldef/bur;

    array-length v1, v1

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Ljp/live2d/b;->dLS:[Ldef/bur;

    array-length v0, v0

    mul-int/lit8 v1, v0, 0x2

    new-array v2, v1, [Ldef/bur;

    iget-object v3, p0, Ljp/live2d/b;->dLS:[Ldef/bur;

    const/4 v4, 0x0

    invoke-static {v3, v4, v2, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v2, p0, Ljp/live2d/b;->dLS:[Ldef/bur;

    iget-object v2, p0, Ljp/live2d/b;->m:[F

    invoke-virtual {p0, v2, v1}, Ljp/live2d/b;->d([FI)[F

    move-result-object v2

    iput-object v2, p0, Ljp/live2d/b;->m:[F

    iget-object v2, p0, Ljp/live2d/b;->dLT:[F

    invoke-virtual {p0, v2, v1}, Ljp/live2d/b;->d([FI)[F

    move-result-object v2

    iput-object v2, p0, Ljp/live2d/b;->dLT:[F

    iget-object v2, p0, Ljp/live2d/b;->dLU:[F

    invoke-virtual {p0, v2, v1}, Ljp/live2d/b;->d([FI)[F

    move-result-object v2

    iput-object v2, p0, Ljp/live2d/b;->dLU:[F

    iget-object v2, p0, Ljp/live2d/b;->dLV:[F

    invoke-virtual {p0, v2, v1}, Ljp/live2d/b;->d([FI)[F

    move-result-object v2

    iput-object v2, p0, Ljp/live2d/b;->dLV:[F

    new-array v1, v1, [Z

    iget-object v2, p0, Ljp/live2d/b;->dLW:[Z

    invoke-static {v2, v4, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v1, p0, Ljp/live2d/b;->dLW:[Z

    :cond_0
    iget-object v0, p0, Ljp/live2d/b;->dLS:[Ldef/bur;

    iget v1, p0, Ljp/live2d/b;->k:I

    aput-object p1, v0, v1

    iget-object p1, p0, Ljp/live2d/b;->m:[F

    iget v0, p0, Ljp/live2d/b;->k:I

    aput p2, p1, v0

    iget-object p1, p0, Ljp/live2d/b;->dLT:[F

    iget v0, p0, Ljp/live2d/b;->k:I

    aput p2, p1, v0

    iget-object p1, p0, Ljp/live2d/b;->dLU:[F

    iget p2, p0, Ljp/live2d/b;->k:I

    aput p3, p1, p2

    iget-object p1, p0, Ljp/live2d/b;->dLV:[F

    iget p2, p0, Ljp/live2d/b;->k:I

    aput p4, p1, p2

    iget-object p1, p0, Ljp/live2d/b;->dLW:[Z

    iget p2, p0, Ljp/live2d/b;->k:I

    const/4 p3, 0x1

    aput-boolean p3, p1, p2

    iget p1, p0, Ljp/live2d/b;->k:I

    add-int/lit8 p2, p1, 0x1

    iput p2, p0, Ljp/live2d/b;->k:I

    return p1
.end method

.method public a(Ldef/bus;)I
    .locals 2

    iget-object v0, p0, Ljp/live2d/b;->dLZ:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-gez v0, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-object v1, p0, Ljp/live2d/b;->dLZ:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Ljp/live2d/b;->dLZ:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bux;

    invoke-virtual {v1}, Ldef/bux;->getPartsDataID()Ldef/bus;

    move-result-object v1

    if-ne v1, p1, :cond_1

    return v0

    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method

.method public a(ILdef/buc;)V
    .locals 1

    iget-object v0, p0, Ljp/live2d/b;->dLX:Ljava/util/ArrayList;

    invoke-virtual {v0, p1, p2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public a(Ldef/bun;)V
    .locals 8

    iget-object v0, p0, Ljp/live2d/b;->dMc:[S

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string p1, "model.draw() \u524d\u306b model.update() \u304c\u547c\u3070\u308c\u3066\u3044\u306a\u3044\u53ef\u80fd\u6027\u304c\u3042\u308a\u307e\u3059"

    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p1, v0}, Ldef/bvi;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_0
    iget-object v0, p0, Ljp/live2d/b;->dMc:[S

    array-length v0, v0

    invoke-virtual {p1}, Ldef/bun;->aLw()V

    :goto_0
    if-lt v1, v0, :cond_1

    return-void

    :cond_1
    iget-object v2, p0, Ljp/live2d/b;->dMc:[S

    aget-short v2, v2, v1

    const/4 v3, -0x1

    if-ne v2, v3, :cond_2

    goto :goto_2

    :cond_2
    :goto_1
    iget-object v4, p0, Ljp/live2d/b;->dLY:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/buk;

    iget-object v5, p0, Ljp/live2d/b;->dMb:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldef/buj;

    invoke-virtual {v5}, Ldef/buj;->c()Z

    move-result v6

    if-eqz v6, :cond_3

    iget v6, v5, Ldef/buj;->f:I

    iget-object v7, p0, Ljp/live2d/b;->y:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldef/bux$a;

    invoke-virtual {v6}, Ldef/bux$a;->aLP()F

    move-result v6

    iput v6, v5, Ldef/buj;->bEG:F

    invoke-virtual {v4, p1, p0, v5}, Ldef/buk;->a(Ldef/bun;Ljp/live2d/b;Ldef/buj;)V

    :cond_3
    iget-object v4, p0, Ljp/live2d/b;->dMe:[S

    aget-short v4, v4, v2

    if-le v4, v2, :cond_5

    if-ne v4, v3, :cond_4

    goto :goto_2

    :cond_4
    move v2, v4

    goto :goto_1

    :cond_5
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public aLe()V
    .locals 4

    iget-object v0, p0, Ljp/live2d/b;->m:[F

    array-length v0, v0

    iget-object v1, p0, Ljp/live2d/b;->q:[F

    array-length v1, v1

    if-le v0, v1, :cond_0

    iget-object v0, p0, Ljp/live2d/b;->q:[F

    array-length v0, v0

    :cond_0
    iget-object v1, p0, Ljp/live2d/b;->q:[F

    iget-object v2, p0, Ljp/live2d/b;->m:[F

    const/4 v3, 0x0

    invoke-static {v1, v3, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public aLf()V
    .locals 4

    iget-object v0, p0, Ljp/live2d/b;->m:[F

    array-length v0, v0

    iget-object v1, p0, Ljp/live2d/b;->q:[F

    array-length v1, v1

    if-le v0, v1, :cond_0

    new-array v1, v0, [F

    iput-object v1, p0, Ljp/live2d/b;->q:[F

    :cond_0
    iget-object v1, p0, Ljp/live2d/b;->m:[F

    iget-object v2, p0, Ljp/live2d/b;->q:[F

    const/4 v3, 0x0

    invoke-static {v1, v3, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public aLr()I
    .locals 1

    iget v0, p0, Ljp/live2d/b;->j:I

    return v0
.end method

.method public aLs()Z
    .locals 1

    iget-boolean v0, p0, Ljp/live2d/b;->h:Z

    return v0
.end method

.method public aLt()[S
    .locals 1

    iget-object v0, p0, Ljp/live2d/b;->dMf:[S

    return-object v0
.end method

.method public aLu()[F
    .locals 1

    iget-object v0, p0, Ljp/live2d/b;->dMg:[F

    return-object v0
.end method

.method public aLv()Ljava/lang/Boolean;
    .locals 4

    invoke-static {}, Ljp/live2d/Live2D;->aLq()Ljp/live2d/Live2D$DrawMethodVersion;

    move-result-object v0

    sget-object v1, Ljp/live2d/Live2D$DrawMethodVersion;->DEFAULT_2_1:Ljp/live2d/Live2D$DrawMethodVersion;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Ljp/live2d/b;->dLR:Ljp/live2d/ALive2DModel;

    invoke-virtual {v0}, Ljp/live2d/ALive2DModel;->aLn()Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    move-result-object v0

    sget-object v1, Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;->DRAW_2_0:Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    if-ne v0, v1, :cond_0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_1
    sget-object v1, Ljp/live2d/Live2D$DrawMethodVersion;->DEFAULT_2_0:Ljp/live2d/Live2D$DrawMethodVersion;

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Ljp/live2d/b;->dLR:Ljp/live2d/ALive2DModel;

    invoke-virtual {v0}, Ljp/live2d/ALive2DModel;->aLn()Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    move-result-object v0

    sget-object v1, Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;->DRAW_2_1:Ljp/live2d/ALive2DModel$ModelDrawMethodVersion;

    if-eq v0, v1, :cond_2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_2
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_3
    sget-object v1, Ljp/live2d/Live2D$DrawMethodVersion;->FORCE_2_0:Ljp/live2d/Live2D$DrawMethodVersion;

    if-ne v0, v1, :cond_4

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_4
    sget-object v1, Ljp/live2d/Live2D$DrawMethodVersion;->FORCE_2_1:Ljp/live2d/Live2D$DrawMethodVersion;

    if-ne v0, v1, :cond_5

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_5
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public b(Ldef/bur;)I
    .locals 3

    iget-object v0, p0, Ljp/live2d/b;->dLS:[Ldef/bur;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-gez v0, :cond_0

    const/4 v0, 0x0

    const v1, -0x368bdc00    # -1000000.0f

    const v2, 0x49742400    # 1000000.0f

    invoke-virtual {p0, p1, v0, v1, v2}, Ljp/live2d/b;->a(Ldef/bur;FFF)I

    move-result p1

    return p1

    :cond_0
    iget-object v1, p0, Ljp/live2d/b;->dLS:[Ldef/bur;

    aget-object v1, v1, v0

    if-ne v1, p1, :cond_1

    return v0

    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method

.method public c(Ldef/buo;)I
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0, p1}, Ljp/live2d/b;->d(Ldef/buo;)I

    move-result p1

    return p1
.end method

.method public c(Ldef/bup;)I
    .locals 2

    iget-object v0, p0, Ljp/live2d/b;->dLY:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-gez v0, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-object v1, p0, Ljp/live2d/b;->dLY:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Ljp/live2d/b;->dLY:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/buk;

    invoke-virtual {v1}, Ldef/buk;->i()Ldef/bup;

    move-result-object v1

    if-ne v1, p1, :cond_1

    return v0

    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method

.method public d(Ldef/buo;)I
    .locals 2

    iget-object v0, p0, Ljp/live2d/b;->dLX:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-gez v0, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    iget-object v1, p0, Ljp/live2d/b;->dLX:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Ljp/live2d/b;->dLX:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/buc;

    invoke-virtual {v1}, Ldef/buc;->e()Ldef/buo;

    move-result-object v1

    if-ne v1, p1, :cond_1

    return v0

    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method

.method public d(Ldef/bup;)Ldef/buk;
    .locals 5

    iget-object v0, p0, Ljp/live2d/b;->u:Ljava/util/HashMap;

    if-nez v0, :cond_2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ljp/live2d/b;->u:Ljava/util/HashMap;

    iget-object v0, p0, Ljp/live2d/b;->dLY:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-lt v1, v0, :cond_0

    goto :goto_2

    :cond_0
    iget-object v2, p0, Ljp/live2d/b;->dLY:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/buk;

    invoke-virtual {v2}, Ldef/buk;->i()Ldef/bup;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    iget-object v4, p0, Ljp/live2d/b;->u:Ljava/util/HashMap;

    invoke-virtual {v4, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    iget-object v0, p0, Ljp/live2d/b;->u:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/buk;

    return-object p1
.end method

.method d([FI)[F
    .locals 2

    new-array p2, p2, [F

    array-length v0, p1

    const/4 v1, 0x0

    invoke-static {p1, v1, p2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p2
.end method

.method public init()V
    .locals 14

    iget v0, p0, Ljp/live2d/b;->j:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Ljp/live2d/b;->j:I

    iget-object v0, p0, Ljp/live2d/b;->dLZ:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    invoke-direct {p0}, Ljp/live2d/b;->a()V

    :cond_0
    iget-object v0, p0, Ljp/live2d/b;->dLR:Ljp/live2d/ALive2DModel;

    invoke-virtual {v0}, Ljp/live2d/ALive2DModel;->aLd()Ldef/buw;

    move-result-object v0

    invoke-virtual {v0}, Ldef/buw;->getPartsDataList()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_0
    if-lt v7, v3, :cond_9

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v8

    invoke-static {}, Ldef/buo;->aLC()Ldef/buo;

    move-result-object v9

    :cond_1
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1
    if-lt v2, v8, :cond_5

    if-nez v3, :cond_1

    invoke-virtual {v0}, Ldef/buw;->getParamDefSet()Ldef/buz;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ldef/buz;->getParamDefFloatList()Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_2
    if-lt v6, v2, :cond_2

    goto :goto_4

    :cond_2
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/buy;

    if-nez v3, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {v3}, Ldef/buy;->getParamID()Ldef/bur;

    move-result-object v4

    invoke-virtual {v3}, Ldef/buy;->getDefaultValue()F

    move-result v5

    invoke-virtual {v3}, Ldef/buy;->getMinValue()F

    move-result v7

    invoke-virtual {v3}, Ldef/buy;->getMaxValue()F

    move-result v3

    invoke-virtual {p0, v4, v5, v7, v3}, Ljp/live2d/b;->a(Ldef/bur;FFF)I

    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_4
    :goto_4
    iput-boolean v1, p0, Ljp/live2d/b;->h:Z

    return-void

    :cond_5
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldef/buc;

    if-nez v7, :cond_6

    goto :goto_5

    :cond_6
    invoke-virtual {v7}, Ldef/buc;->d()Ldef/buo;

    move-result-object v10

    if-eqz v10, :cond_7

    if-eq v10, v9, :cond_7

    invoke-virtual {p0, v10}, Ljp/live2d/b;->d(Ldef/buo;)I

    move-result v10

    if-ltz v10, :cond_8

    :cond_7
    iget-object v3, p0, Ljp/live2d/b;->dLX:Ljava/util/ArrayList;

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v3, p0, Ljp/live2d/b;->dMa:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldef/buh;

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    invoke-virtual {v4, v2, v3}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x1

    :cond_8
    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_9
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldef/bux;

    iget-object v9, p0, Ljp/live2d/b;->dLZ:Ljava/util/ArrayList;

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v9, p0, Ljp/live2d/b;->y:Ljava/util/ArrayList;

    invoke-virtual {v8, p0}, Ldef/bux;->init(Ljp/live2d/b;)Ldef/bux$a;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v8}, Ldef/bux;->getBaseData()Ljava/util/ArrayList;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v11, 0x0

    :goto_6
    if-lt v11, v10, :cond_c

    const/4 v11, 0x0

    :goto_7
    if-lt v11, v10, :cond_b

    invoke-virtual {v8}, Ldef/bux;->getDrawData()Ljava/util/ArrayList;

    move-result-object v12

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v13

    const/4 v8, 0x0

    :goto_8
    if-lt v8, v13, :cond_a

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    :cond_a
    invoke-virtual {v12, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ldef/buk;

    invoke-virtual {v9, p0}, Ldef/buk;->a(Ljp/live2d/b;)Ldef/buj;

    move-result-object v10

    iput v7, v10, Ldef/buj;->f:I

    iget-object v11, p0, Ljp/live2d/b;->dLY:Ljava/util/ArrayList;

    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v9, p0, Ljp/live2d/b;->dMb:Ljava/util/ArrayList;

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_8

    :cond_b
    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ldef/buc;

    invoke-virtual {v12, p0}, Ldef/buc;->a(Ljp/live2d/b;)Ldef/buh;

    move-result-object v12

    invoke-virtual {v12, v7}, Ldef/buh;->a(I)V

    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_7

    :cond_c
    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ldef/buc;

    invoke-virtual {v4, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_6
.end method

.method public o(IF)V
    .locals 1

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p2, 0x0

    :cond_0
    iget-object v0, p0, Ljp/live2d/b;->dLU:[F

    aget v0, v0, p1

    cmpg-float v0, p2, v0

    if-gez v0, :cond_1

    iget-object p2, p0, Ljp/live2d/b;->dLU:[F

    aget p2, p2, p1

    :cond_1
    iget-object v0, p0, Ljp/live2d/b;->dLV:[F

    aget v0, v0, p1

    cmpl-float v0, p2, v0

    if-lez v0, :cond_2

    iget-object p2, p0, Ljp/live2d/b;->dLV:[F

    aget p2, p2, p1

    :cond_2
    iget-object v0, p0, Ljp/live2d/b;->m:[F

    aput p2, v0, p1

    return-void
.end method

.method public qQ(I)F
    .locals 1

    iget-object v0, p0, Ljp/live2d/b;->m:[F

    aget p1, v0, p1

    return p1
.end method

.method public qR(I)F
    .locals 1

    iget-object v0, p0, Ljp/live2d/b;->y:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bux$a;

    invoke-virtual {p1}, Ldef/bux$a;->aLP()F

    move-result p1

    return p1
.end method

.method public qS(I)Ldef/buk;
    .locals 1

    iget-object v0, p0, Ljp/live2d/b;->dLY:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Ljp/live2d/b;->dLY:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/buk;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public qW(I)Z
    .locals 1

    iget-object v0, p0, Ljp/live2d/b;->dLW:[Z

    aget-boolean p1, v0, p1

    return p1
.end method

.method public qX(I)Ldef/buc;
    .locals 1

    iget-object v0, p0, Ljp/live2d/b;->dLX:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/buc;

    return-object p1
.end method

.method public qY(I)F
    .locals 1

    iget-object v0, p0, Ljp/live2d/b;->dLV:[F

    aget p1, v0, p1

    return p1
.end method

.method public qZ(I)F
    .locals 1

    iget-object v0, p0, Ljp/live2d/b;->dLU:[F

    aget p1, v0, p1

    return p1
.end method

.method public r(IF)V
    .locals 1

    iget-object v0, p0, Ljp/live2d/b;->y:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bux$a;

    invoke-virtual {p1, p2}, Ldef/bux$a;->bA(F)V

    return-void
.end method

.method public ra(I)Ldef/buh;
    .locals 1

    iget-object v0, p0, Ljp/live2d/b;->dMa:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/buh;

    return-object p1
.end method

.method public rb(I)Ldef/buj;
    .locals 1

    iget-object v0, p0, Ljp/live2d/b;->dMb:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/buj;

    return-object p1
.end method

.method public rc(I)Ldef/bux$a;
    .locals 1

    iget-object v0, p0, Ljp/live2d/b;->y:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bux$a;

    return-object p1
.end method

.method public update()Z
    .locals 13

    iget-object v0, p0, Ljp/live2d/b;->m:[F

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x1

    if-lt v2, v0, :cond_f

    iget-object v0, p0, Ljp/live2d/b;->dLX:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    iget-object v0, p0, Ljp/live2d/b;->dLY:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-static {}, Ldef/buk;->l()I

    move-result v6

    invoke-static {}, Ldef/buk;->m()I

    move-result v0

    sub-int/2addr v0, v6

    add-int/lit8 v7, v0, 0x1

    iget-object v0, p0, Ljp/live2d/b;->dMc:[S

    if-eqz v0, :cond_0

    iget-object v0, p0, Ljp/live2d/b;->dMc:[S

    array-length v0, v0

    if-ge v0, v7, :cond_1

    :cond_0
    new-array v0, v7, [S

    iput-object v0, p0, Ljp/live2d/b;->dMc:[S

    new-array v0, v7, [S

    iput-object v0, p0, Ljp/live2d/b;->dMd:[S

    :cond_1
    const/4 v0, 0x0

    :goto_1
    const/4 v2, -0x1

    if-lt v0, v7, :cond_e

    iget-object v0, p0, Ljp/live2d/b;->dMe:[S

    if-eqz v0, :cond_2

    iget-object v0, p0, Ljp/live2d/b;->dMe:[S

    array-length v0, v0

    if-ge v0, v5, :cond_3

    :cond_2
    new-array v0, v5, [S

    iput-object v0, p0, Ljp/live2d/b;->dMe:[S

    :cond_3
    const/4 v0, 0x0

    :goto_2
    if-lt v0, v5, :cond_d

    const/4 v7, 0x0

    move-object v8, v7

    const/4 v0, 0x0

    :goto_3
    if-lt v0, v4, :cond_b

    if-eqz v8, :cond_4

    sget-boolean v0, Ljp/live2d/b;->a:Z

    if-eqz v0, :cond_4

    invoke-virtual {v8}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    const/4 v0, 0x0

    :goto_4
    if-lt v0, v5, :cond_7

    if-eqz v7, :cond_5

    sget-boolean v0, Ljp/live2d/b;->a:Z

    if-eqz v0, :cond_5

    invoke-virtual {v7}, Ljava/lang/Exception;->printStackTrace()V

    :cond_5
    iget-object v0, p0, Ljp/live2d/b;->dLW:[Z

    array-length v0, v0

    sub-int/2addr v0, v3

    :goto_5
    if-gez v0, :cond_6

    iput-boolean v1, p0, Ljp/live2d/b;->h:Z

    return v1

    :cond_6
    iget-object v2, p0, Ljp/live2d/b;->dLW:[Z

    aput-boolean v1, v2, v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_5

    :cond_7
    iget-object v4, p0, Ljp/live2d/b;->dLY:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/buk;

    iget-object v8, p0, Ljp/live2d/b;->dMb:Ljava/util/ArrayList;

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldef/buj;

    :try_start_0
    invoke-virtual {v4, p0, v8}, Ldef/buk;->a(Ljp/live2d/b;Ldef/buj;)V

    invoke-virtual {v8}, Ldef/buj;->b()Z

    move-result v9

    if-eqz v9, :cond_8

    goto :goto_7

    :cond_8
    invoke-virtual {v4, p0, v8}, Ldef/buk;->b(Ljp/live2d/b;Ldef/buj;)V

    invoke-virtual {v4, p0, v8}, Ldef/buk;->d(Ljp/live2d/b;Ldef/buj;)I

    move-result v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    sub-int/2addr v9, v6

    :try_start_1
    iget-object v10, p0, Ljp/live2d/b;->dMd:[S

    aget-short v10, v10, v9
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-ne v10, v2, :cond_9

    :try_start_2
    iget-object v4, p0, Ljp/live2d/b;->dMc:[S

    int-to-short v8, v0

    aput-short v8, v4, v9

    goto :goto_6

    :cond_9
    iget-object v4, p0, Ljp/live2d/b;->dMe:[S

    int-to-short v8, v0

    aput-short v8, v4, v10

    :goto_6
    iget-object v4, p0, Ljp/live2d/b;->dMd:[S

    int-to-short v8, v0

    aput-short v8, v4, v9

    goto :goto_7

    :catch_0
    move-exception v9

    sget-object v10, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v11, "error :: %s / %s \t\t\t\t@@ModelContext\n"

    const/4 v12, 0x2

    new-array v12, v12, [Ljava/lang/Object;

    invoke-virtual {v9}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v12, v1

    invoke-virtual {v4}, Ldef/buk;->i()Ldef/bup;

    move-result-object v9

    invoke-virtual {v9}, Ldef/bup;->toString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v12, v3

    invoke-virtual {v10, v11, v12}, Ljava/io/PrintStream;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintStream;

    invoke-virtual {v4, p0, v8}, Ldef/buk;->d(Ljp/live2d/b;Ldef/buj;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_7

    :catch_1
    move-exception v4

    if-nez v7, :cond_a

    sget v7, Ljp/live2d/Live2D;->dLN:I

    invoke-static {v7}, Ljp/live2d/Live2D;->qV(I)V

    move-object v7, v4

    :cond_a
    :goto_7
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_b
    iget-object v9, p0, Ljp/live2d/b;->dLX:Ljava/util/ArrayList;

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ldef/buc;

    iget-object v10, p0, Ljp/live2d/b;->dMa:Ljava/util/ArrayList;

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ldef/buh;

    :try_start_3
    invoke-virtual {v9, p0, v10}, Ldef/buc;->a(Ljp/live2d/b;Ldef/buh;)V

    invoke-virtual {v9, p0, v10}, Ldef/buc;->b(Ljp/live2d/b;Ldef/buh;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_8

    :catch_2
    move-exception v9

    if-nez v8, :cond_c

    move-object v8, v9

    :cond_c
    :goto_8
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_3

    :cond_d
    iget-object v7, p0, Ljp/live2d/b;->dMe:[S

    aput-short v2, v7, v0

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_2

    :cond_e
    iget-object v8, p0, Ljp/live2d/b;->dMc:[S

    aput-short v2, v8, v0

    iget-object v8, p0, Ljp/live2d/b;->dMd:[S

    aput-short v2, v8, v0

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    :cond_f
    iget-object v4, p0, Ljp/live2d/b;->m:[F

    aget v4, v4, v2

    iget-object v5, p0, Ljp/live2d/b;->dLT:[F

    aget v5, v5, v2

    cmpl-float v4, v4, v5

    if-eqz v4, :cond_10

    iget-object v4, p0, Ljp/live2d/b;->dLW:[Z

    aput-boolean v3, v4, v2

    iget-object v3, p0, Ljp/live2d/b;->dLT:[F

    iget-object v4, p0, Ljp/live2d/b;->m:[F

    aget v4, v4, v2

    aput v4, v3, v2

    :cond_10
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0
.end method
