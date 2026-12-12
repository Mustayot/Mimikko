.class public Ldef/buw;
.super Ljava/lang/Object;

# interfaces
.implements Ldef/buv;


# static fields
.field static a:I


# instance fields
.field b:Ldef/buz;

.field c:Ljava/util/ArrayList;

.field d:I

.field e:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ldef/buw;->b:Ldef/buz;

    iput-object v0, p0, Ldef/buw;->c:Ljava/util/ArrayList;

    const/16 v0, 0x190

    iput v0, p0, Ldef/buw;->d:I

    iput v0, p0, Ldef/buw;->e:I

    sget v0, Ldef/buw;->a:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Ldef/buw;->a:I

    return-void
.end method


# virtual methods
.method public addPartsData(Ldef/bux;)V
    .locals 1

    iget-object v0, p0, Ldef/buw;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getCanvasHeight()F
    .locals 1

    iget v0, p0, Ldef/buw;->e:I

    int-to-float v0, v0

    return v0
.end method

.method public getCanvasWidth()F
    .locals 1

    iget v0, p0, Ldef/buw;->d:I

    int-to-float v0, v0

    return v0
.end method

.method public getParamDefSet()Ldef/buz;
    .locals 1

    iget-object v0, p0, Ldef/buw;->b:Ldef/buz;

    return-object v0
.end method

.method public getPartsDataList()Ljava/util/ArrayList;
    .locals 1

    iget-object v0, p0, Ldef/buw;->c:Ljava/util/ArrayList;

    return-object v0
.end method

.method public initDirect()V
    .locals 1

    iget-object v0, p0, Ldef/buw;->b:Ldef/buz;

    if-nez v0, :cond_0

    new-instance v0, Ldef/buz;

    invoke-direct {v0}, Ldef/buz;-><init>()V

    iput-object v0, p0, Ldef/buw;->b:Ldef/buz;

    :cond_0
    iget-object v0, p0, Ldef/buw;->c:Ljava/util/ArrayList;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/buw;->c:Ljava/util/ArrayList;

    :cond_1
    return-void
.end method

.method public readV2(Ldef/but;)V
    .locals 1

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/buz;

    iput-object v0, p0, Ldef/buw;->b:Ldef/buz;

    invoke-virtual {p1}, Ldef/but;->aLO()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    iput-object v0, p0, Ldef/buw;->c:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ldef/but;->e()I

    move-result v0

    iput v0, p0, Ldef/buw;->d:I

    invoke-virtual {p1}, Ldef/but;->e()I

    move-result p1

    iput p1, p0, Ldef/buw;->e:I

    return-void
.end method
