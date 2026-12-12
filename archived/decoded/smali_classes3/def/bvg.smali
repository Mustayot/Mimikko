.class public Ldef/bvg;
.super Ljava/lang/Object;


# instance fields
.field public a:F

.field public b:F

.field public c:F

.field public d:F


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(FFFF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ldef/bvg;->a:F

    iput p2, p0, Ldef/bvg;->b:F

    iput p3, p0, Ldef/bvg;->c:F

    iput p4, p0, Ldef/bvg;->d:F

    return-void
.end method


# virtual methods
.method public a(Ldef/bvg;)V
    .locals 1

    iget v0, p1, Ldef/bvg;->a:F

    iput v0, p0, Ldef/bvg;->a:F

    iget v0, p1, Ldef/bvg;->b:F

    iput v0, p0, Ldef/bvg;->b:F

    iget v0, p1, Ldef/bvg;->c:F

    iput v0, p0, Ldef/bvg;->c:F

    iget p1, p1, Ldef/bvg;->d:F

    iput p1, p0, Ldef/bvg;->d:F

    return-void
.end method

.method public aMf()F
    .locals 2

    iget v0, p0, Ldef/bvg;->a:F

    iget v1, p0, Ldef/bvg;->c:F

    add-float/2addr v0, v1

    return v0
.end method

.method public aMg()F
    .locals 2

    iget v0, p0, Ldef/bvg;->b:F

    iget v1, p0, Ldef/bvg;->d:F

    add-float/2addr v0, v1

    return v0
.end method

.method public contains(FF)Z
    .locals 2

    iget v0, p0, Ldef/bvg;->a:F

    cmpg-float v0, v0, p1

    if-gtz v0, :cond_0

    iget v0, p0, Ldef/bvg;->b:F

    cmpg-float v0, v0, p2

    if-gtz v0, :cond_0

    iget v0, p0, Ldef/bvg;->a:F

    iget v1, p0, Ldef/bvg;->c:F

    add-float/2addr v0, v1

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_0

    iget p1, p0, Ldef/bvg;->b:F

    iget v0, p0, Ldef/bvg;->d:F

    add-float/2addr p1, v0

    cmpg-float p1, p2, p1

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getCenterX()F
    .locals 3

    iget v0, p0, Ldef/bvg;->a:F

    iget v1, p0, Ldef/bvg;->c:F

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v1, v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method public getCenterY()F
    .locals 3

    iget v0, p0, Ldef/bvg;->b:F

    iget v1, p0, Ldef/bvg;->d:F

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v1, v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method public m(FFFF)V
    .locals 0

    iput p1, p0, Ldef/bvg;->a:F

    iput p2, p0, Ldef/bvg;->b:F

    iput p3, p0, Ldef/bvg;->c:F

    iput p4, p0, Ldef/bvg;->d:F

    return-void
.end method
