.class public Ldef/buy;
.super Ljava/lang/Object;

# interfaces
.implements Ldef/buv;


# instance fields
.field a:F

.field b:F

.field c:F

.field d:Ldef/bur;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ldef/bur;FFF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/buy;->d:Ldef/bur;

    iput p2, p0, Ldef/buy;->a:F

    iput p3, p0, Ldef/buy;->b:F

    iput p4, p0, Ldef/buy;->c:F

    return-void
.end method


# virtual methods
.method public getDefaultValue()F
    .locals 1

    iget v0, p0, Ldef/buy;->c:F

    return v0
.end method

.method public getMaxValue()F
    .locals 1

    iget v0, p0, Ldef/buy;->b:F

    return v0
.end method

.method public getMinValue()F
    .locals 1

    iget v0, p0, Ldef/buy;->a:F

    return v0
.end method

.method public getParamID()Ldef/bur;
    .locals 1

    iget-object v0, p0, Ldef/buy;->d:Ldef/bur;

    return-object v0
.end method

.method public readV2(Ldef/but;)V
    .locals 1

    invoke-virtual {p1}, Ldef/but;->Wi()F

    move-result v0

    iput v0, p0, Ldef/buy;->a:F

    invoke-virtual {p1}, Ldef/but;->Wi()F

    move-result v0

    iput v0, p0, Ldef/buy;->b:F

    invoke-virtual {p1}, Ldef/but;->Wi()F

    move-result v0

    iput v0, p0, Ldef/buy;->c:F

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bur;

    iput-object p1, p0, Ldef/buy;->d:Ldef/bur;

    return-void
.end method
