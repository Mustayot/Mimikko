.class public abstract Ldef/buk;
.super Ljava/lang/Object;

# interfaces
.implements Ldef/buv;


# static fields
.field public static final r:I = -0x2

.field public static final s:I = 0x1f4

.field public static final t:I = 0x2

.field public static final u:I = 0x3

.field public static final v:I = 0x4

.field static w:I = 0x1f4

.field static x:I = 0x1f4


# instance fields
.field A:Ldef/bup;

.field B:Ldef/buo;

.field C:Ldef/bup;

.field D:[I

.field E:[F

.field protected y:Ldef/bvb;

.field protected z:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/buk;->y:Ldef/bvb;

    iput-object v0, p0, Ldef/buk;->C:Ldef/bup;

    return-void
.end method

.method public static l()I
    .locals 1

    sget v0, Ldef/buk;->w:I

    return v0
.end method

.method public static m()I
    .locals 1

    sget v0, Ldef/buk;->x:I

    return v0
.end method

.method private u([I)V
    .locals 3

    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-gez v0, :cond_0

    return-void

    :cond_0
    aget v1, p1, v0

    sget v2, Ldef/buk;->w:I

    if-ge v1, v2, :cond_1

    sput v1, Ldef/buk;->w:I

    goto :goto_1

    :cond_1
    sget v2, Ldef/buk;->x:I

    if-le v1, v2, :cond_2

    sput v1, Ldef/buk;->x:I

    :cond_2
    :goto_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method


# virtual methods
.method public abstract a(Ljp/live2d/b;)Ldef/buj;
.end method

.method public abstract a(Ldef/bun;Ljp/live2d/b;Ldef/buj;)V
.end method

.method public a(Ldef/buo;)V
    .locals 0

    iput-object p1, p0, Ldef/buk;->B:Ldef/buo;

    return-void
.end method

.method public a(Ldef/bup;)V
    .locals 0

    iput-object p1, p0, Ldef/buk;->A:Ldef/bup;

    return-void
.end method

.method public a(Ljp/live2d/b;Ldef/buj;)V
    .locals 4

    iget-object v0, p2, Ldef/buj;->i:[Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v1

    iget-object v0, p0, Ldef/buk;->y:Ldef/bvb;

    iget-object v2, p2, Ldef/buj;->i:[Z

    iget-object v3, p0, Ldef/buk;->D:[I

    invoke-static {p1, v0, v2, v3}, Ldef/bvn;->a(Ljp/live2d/b;Ldef/bvb;[Z[I)I

    move-result v0

    iput v0, p2, Ldef/buj;->g:I

    sget-boolean v0, Ljp/live2d/Live2D;->dLF:Z

    if-nez v0, :cond_0

    iget-object v0, p2, Ldef/buj;->i:[Z

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Ldef/buk;->y:Ldef/bvb;

    iget-object v1, p2, Ldef/buj;->i:[Z

    iget-object v2, p0, Ldef/buk;->E:[F

    invoke-static {p1, v0, v1, v2}, Ldef/bvn;->a(Ljp/live2d/b;Ldef/bvb;[Z[F)F

    move-result p1

    iput p1, p2, Ldef/buj;->h:F

    return-void
.end method

.method public abstract a(Ljp/live2d/b;Ldef/buj;F)V
.end method

.method public b(Ldef/bup;)V
    .locals 0

    iput-object p1, p0, Ldef/buk;->C:Ldef/bup;

    return-void
.end method

.method public b(Ljp/live2d/b;Ldef/buj;)V
    .locals 0

    return-void
.end method

.method public c(Ljp/live2d/b;Ldef/buj;)F
    .locals 0

    iget p1, p2, Ldef/buj;->h:F

    return p1
.end method

.method public d(Ljp/live2d/b;Ldef/buj;)I
    .locals 0

    iget p1, p2, Ldef/buj;->g:I

    return p1
.end method

.method public abstract e()I
.end method

.method public i()Ldef/bup;
    .locals 1

    iget-object v0, p0, Ldef/buk;->A:Ldef/bup;

    return-object v0
.end method

.method public j()Ldef/buo;
    .locals 1

    iget-object v0, p0, Ldef/buk;->B:Ldef/buo;

    return-object v0
.end method

.method public k()Z
    .locals 2

    iget-object v0, p0, Ldef/buk;->B:Ldef/buo;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/buk;->B:Ldef/buo;

    invoke-static {}, Ldef/buo;->aLC()Ldef/buo;

    move-result-object v1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public n()Ldef/bup;
    .locals 1

    iget-object v0, p0, Ldef/buk;->C:Ldef/bup;

    return-object v0
.end method

.method public readV2(Ldef/but;)V
    .locals 2

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bup;

    iput-object v0, p0, Ldef/buk;->A:Ldef/bup;

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/buo;

    iput-object v0, p0, Ldef/buk;->B:Ldef/buo;

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bvb;

    iput-object v0, p0, Ldef/buk;->y:Ldef/bvb;

    invoke-virtual {p1}, Ldef/but;->e()I

    move-result v0

    iput v0, p0, Ldef/buk;->z:I

    invoke-virtual {p1}, Ldef/but;->aLL()[I

    move-result-object v0

    iput-object v0, p0, Ldef/buk;->D:[I

    invoke-virtual {p1}, Ldef/but;->aLM()[F

    move-result-object v0

    iput-object v0, p0, Ldef/buk;->E:[F

    invoke-virtual {p1}, Ldef/but;->a()I

    move-result v0

    const/16 v1, 0xb

    if-lt v0, v1, :cond_0

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bup;

    iput-object p1, p0, Ldef/buk;->C:Ldef/bup;

    :cond_0
    iget-object p1, p0, Ldef/buk;->D:[I

    invoke-direct {p0, p1}, Ldef/buk;->u([I)V

    return-void
.end method
