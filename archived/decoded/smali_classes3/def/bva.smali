.class public Ldef/bva;
.super Ljava/lang/Object;

# interfaces
.implements Ldef/buv;


# static fields
.field static final a:I = -0x2


# instance fields
.field b:I

.field c:Ldef/bur;

.field d:[F

.field e:I

.field f:I

.field g:I

.field h:F


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Ldef/bva;->b:I

    const/4 v1, 0x0

    iput-object v1, p0, Ldef/bva;->c:Ldef/bur;

    iput-object v1, p0, Ldef/bva;->d:[F

    const/4 v1, -0x2

    iput v1, p0, Ldef/bva;->e:I

    const/4 v1, -0x1

    iput v1, p0, Ldef/bva;->f:I

    iput v0, p0, Ldef/bva;->g:I

    const/4 v0, 0x0

    iput v0, p0, Ldef/bva;->h:F

    return-void
.end method


# virtual methods
.method public a(I)I
    .locals 1

    iget v0, p0, Ldef/bva;->f:I

    if-eq v0, p1, :cond_0

    const/4 p1, -0x2

    iput p1, p0, Ldef/bva;->e:I

    :cond_0
    iget p1, p0, Ldef/bva;->e:I

    return p1
.end method

.method public a()Ldef/bur;
    .locals 1

    iget-object v0, p0, Ldef/bva;->c:Ldef/bur;

    return-object v0
.end method

.method public a(F)V
    .locals 0

    iput p1, p0, Ldef/bva;->h:F

    return-void
.end method

.method public a(II)V
    .locals 0

    iput p1, p0, Ldef/bva;->e:I

    iput p2, p0, Ldef/bva;->f:I

    return-void
.end method

.method public a(I[F)V
    .locals 0

    iput p1, p0, Ldef/bva;->b:I

    iput-object p2, p0, Ldef/bva;->d:[F

    return-void
.end method

.method public a(Ldef/bur;)V
    .locals 0

    iput-object p1, p0, Ldef/bva;->c:Ldef/bur;

    return-void
.end method

.method public b()I
    .locals 1

    iget v0, p0, Ldef/bva;->b:I

    return v0
.end method

.method public b(I)V
    .locals 0

    iput p1, p0, Ldef/bva;->g:I

    return-void
.end method

.method public c()[F
    .locals 1

    iget-object v0, p0, Ldef/bva;->d:[F

    return-object v0
.end method

.method public d()I
    .locals 1

    iget v0, p0, Ldef/bva;->g:I

    return v0
.end method

.method public e()F
    .locals 1

    iget v0, p0, Ldef/bva;->h:F

    return v0
.end method

.method public readV2(Ldef/but;)V
    .locals 1

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bur;

    iput-object v0, p0, Ldef/bva;->c:Ldef/bur;

    invoke-virtual {p1}, Ldef/but;->e()I

    move-result v0

    iput v0, p0, Ldef/bva;->b:I

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    iput-object p1, p0, Ldef/bva;->d:[F

    return-void
.end method
