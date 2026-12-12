.class public Ldef/buh;
.super Ljava/lang/Object;


# instance fields
.field protected bEG:F

.field dMx:Ldef/buc;

.field f:I

.field protected g:Z

.field protected h:Z

.field protected k:F

.field protected od:F


# direct methods
.method public constructor <init>(Ldef/buc;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldef/buh;->g:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Ldef/buh;->h:Z

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldef/buh;->od:F

    iput v0, p0, Ldef/buh;->bEG:F

    iput v0, p0, Ldef/buh;->k:F

    iput-object p1, p0, Ldef/buh;->dMx:Ldef/buc;

    return-void
.end method


# virtual methods
.method public a(F)V
    .locals 0

    iput p1, p0, Ldef/buh;->od:F

    return-void
.end method

.method public a(I)V
    .locals 0

    iput p1, p0, Ldef/buh;->f:I

    return-void
.end method

.method public a(Z)V
    .locals 0

    iput-boolean p1, p0, Ldef/buh;->h:Z

    return-void
.end method

.method public a()Z
    .locals 1

    iget-boolean v0, p0, Ldef/buh;->h:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Ldef/buh;->g:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public aLx()Ldef/buc;
    .locals 1

    iget-object v0, p0, Ldef/buh;->dMx:Ldef/buc;

    return-object v0
.end method

.method public aLy()F
    .locals 1

    iget v0, p0, Ldef/buh;->bEG:F

    return v0
.end method

.method public aLz()F
    .locals 1

    iget v0, p0, Ldef/buh;->k:F

    return v0
.end method

.method public b(Z)V
    .locals 0

    iput-boolean p1, p0, Ldef/buh;->g:Z

    return-void
.end method

.method public by(F)V
    .locals 0

    iput p1, p0, Ldef/buh;->bEG:F

    return-void
.end method

.method public bz(F)V
    .locals 0

    iput p1, p0, Ldef/buh;->k:F

    return-void
.end method

.method public c()I
    .locals 1

    iget v0, p0, Ldef/buh;->f:I

    return v0
.end method

.method public d()Z
    .locals 1

    iget-boolean v0, p0, Ldef/buh;->g:Z

    return v0
.end method

.method public e()F
    .locals 1

    iget v0, p0, Ldef/buh;->od:F

    return v0
.end method
