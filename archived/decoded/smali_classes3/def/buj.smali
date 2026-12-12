.class public Ldef/buj;
.super Ljava/lang/Object;


# instance fields
.field public bEG:F

.field public dMy:Ldef/buk;

.field public f:I

.field public g:I

.field public h:F

.field public i:[Z

.field public k:Z

.field public oe:F


# direct methods
.method protected constructor <init>(Ldef/buk;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    new-array v1, v0, [Z

    iput-object v1, p0, Ldef/buj;->i:[Z

    iput-boolean v0, p0, Ldef/buj;->k:Z

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldef/buj;->oe:F

    iput-object p1, p0, Ldef/buj;->dMy:Ldef/buk;

    return-void
.end method


# virtual methods
.method public aLA()Ldef/buk;
    .locals 1

    iget-object v0, p0, Ldef/buj;->dMy:Ldef/buk;

    return-object v0
.end method

.method public b()Z
    .locals 2

    iget-object v0, p0, Ldef/buj;->i:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    return v0
.end method

.method public c()Z
    .locals 2

    iget-boolean v0, p0, Ldef/buj;->k:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/buj;->i:[Z

    aget-boolean v0, v0, v1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    return v1
.end method
