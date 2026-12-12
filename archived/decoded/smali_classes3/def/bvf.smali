.class public Ldef/bvf;
.super Ljava/lang/Object;


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ldef/bvf;->a:I

    iput p2, p0, Ldef/bvf;->b:I

    iput p3, p0, Ldef/bvf;->c:I

    iput p4, p0, Ldef/bvf;->d:I

    return-void
.end method

.method public constructor <init>(Ldef/bvf;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget v0, p1, Ldef/bvf;->a:I

    iput v0, p0, Ldef/bvf;->a:I

    iget v0, p1, Ldef/bvf;->b:I

    iput v0, p0, Ldef/bvf;->b:I

    iget v0, p1, Ldef/bvf;->c:I

    iput v0, p0, Ldef/bvf;->c:I

    iget p1, p1, Ldef/bvf;->d:I

    iput p1, p0, Ldef/bvf;->d:I

    return-void
.end method


# virtual methods
.method public a(Ldef/bvf;)V
    .locals 1

    iget v0, p1, Ldef/bvf;->a:I

    iput v0, p0, Ldef/bvf;->a:I

    iget v0, p1, Ldef/bvf;->b:I

    iput v0, p0, Ldef/bvf;->b:I

    iget v0, p1, Ldef/bvf;->c:I

    iput v0, p0, Ldef/bvf;->c:I

    iget p1, p1, Ldef/bvf;->d:I

    iput p1, p0, Ldef/bvf;->d:I

    return-void
.end method

.method public getBottom()I
    .locals 2

    iget v0, p0, Ldef/bvf;->b:I

    iget v1, p0, Ldef/bvf;->d:I

    add-int/2addr v0, v1

    return v0
.end method

.method public getCenterX()F
    .locals 2

    iget v0, p0, Ldef/bvf;->a:I

    iget v1, p0, Ldef/bvf;->a:I

    add-int/2addr v0, v1

    iget v1, p0, Ldef/bvf;->c:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v0, v0, v1

    return v0
.end method

.method public getCenterY()F
    .locals 2

    iget v0, p0, Ldef/bvf;->b:I

    iget v1, p0, Ldef/bvf;->b:I

    add-int/2addr v0, v1

    iget v1, p0, Ldef/bvf;->d:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v0, v0, v1

    return v0
.end method

.method public getRight()I
    .locals 2

    iget v0, p0, Ldef/bvf;->a:I

    iget v1, p0, Ldef/bvf;->c:I

    add-int/2addr v0, v1

    return v0
.end method

.method public setRect(IIII)V
    .locals 0

    iput p1, p0, Ldef/bvf;->a:I

    iput p2, p0, Ldef/bvf;->b:I

    iput p3, p0, Ldef/bvf;->c:I

    iput p4, p0, Ldef/bvf;->d:I

    return-void
.end method
