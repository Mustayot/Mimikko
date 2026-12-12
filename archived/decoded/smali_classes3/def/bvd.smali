.class public Ldef/bvd;
.super Ljava/lang/Object;


# instance fields
.field public a:I

.field public b:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ldef/bvd;->a:I

    iput p2, p0, Ldef/bvd;->b:I

    return-void
.end method

.method public constructor <init>(Ldef/bvd;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget v0, p1, Ldef/bvd;->a:I

    iput v0, p0, Ldef/bvd;->a:I

    iget p1, p1, Ldef/bvd;->b:I

    iput p1, p0, Ldef/bvd;->b:I

    return-void
.end method


# virtual methods
.method public a(Ldef/bvd;)V
    .locals 1

    iget v0, p1, Ldef/bvd;->a:I

    iput v0, p0, Ldef/bvd;->a:I

    iget p1, p1, Ldef/bvd;->b:I

    iput p1, p0, Ldef/bvd;->b:I

    return-void
.end method

.method public cp(II)V
    .locals 0

    iput p1, p0, Ldef/bvd;->a:I

    iput p2, p0, Ldef/bvd;->b:I

    return-void
.end method
