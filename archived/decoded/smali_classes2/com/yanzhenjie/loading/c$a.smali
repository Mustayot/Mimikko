.class public Lcom/yanzhenjie/loading/c$a;
.super Ljava/lang/Object;
.source "LevelLoadingRenderer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanzhenjie/loading/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private cID:I

.field private cIE:I

.field private cIt:[I

.field private mContext:Landroid/content/Context;

.field private mDuration:I

.field private mHeight:I

.field private mWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 261
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 262
    iput-object p1, p0, Lcom/yanzhenjie/loading/c$a;->mContext:Landroid/content/Context;

    return-void
.end method

.method static synthetic b(Lcom/yanzhenjie/loading/c$a;)I
    .locals 0

    .line 249
    iget p0, p0, Lcom/yanzhenjie/loading/c$a;->mWidth:I

    return p0
.end method

.method static synthetic c(Lcom/yanzhenjie/loading/c$a;)I
    .locals 0

    .line 249
    iget p0, p0, Lcom/yanzhenjie/loading/c$a;->mHeight:I

    return p0
.end method

.method static synthetic d(Lcom/yanzhenjie/loading/c$a;)I
    .locals 0

    .line 249
    iget p0, p0, Lcom/yanzhenjie/loading/c$a;->cID:I

    return p0
.end method

.method static synthetic e(Lcom/yanzhenjie/loading/c$a;)I
    .locals 0

    .line 249
    iget p0, p0, Lcom/yanzhenjie/loading/c$a;->cIE:I

    return p0
.end method

.method static synthetic f(Lcom/yanzhenjie/loading/c$a;)I
    .locals 0

    .line 249
    iget p0, p0, Lcom/yanzhenjie/loading/c$a;->mDuration:I

    return p0
.end method

.method static synthetic g(Lcom/yanzhenjie/loading/c$a;)[I
    .locals 0

    .line 249
    iget-object p0, p0, Lcom/yanzhenjie/loading/c$a;->cIt:[I

    return-object p0
.end method

.method private nj(I)I
    .locals 3

    shr-int/lit8 v0, p1, 0x18

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p1, 0x10

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, p1, 0x8

    and-int/lit16 v2, v2, 0xff

    and-int/lit16 p1, p1, 0xff

    .line 312
    div-int/lit8 v0, v0, 0x3

    shl-int/lit8 v0, v0, 0x18

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    shl-int/lit8 v1, v2, 0x8

    or-int/2addr v0, v1

    or-int/2addr p1, v0

    return p1
.end method

.method private nk(I)I
    .locals 3

    shr-int/lit8 v0, p1, 0x18

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p1, 0x10

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, p1, 0x8

    and-int/lit16 v2, v2, 0xff

    and-int/lit16 p1, p1, 0xff

    mul-int/lit8 v0, v0, 0x2

    .line 321
    div-int/lit8 v0, v0, 0x3

    shl-int/lit8 v0, v0, 0x18

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    shl-int/lit8 v1, v2, 0x8

    or-int/2addr v0, v1

    or-int/2addr p1, v0

    return p1
.end method


# virtual methods
.method public aFv()Lcom/yanzhenjie/loading/c;
    .locals 2

    .line 301
    new-instance v0, Lcom/yanzhenjie/loading/c;

    iget-object v1, p0, Lcom/yanzhenjie/loading/c$a;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/yanzhenjie/loading/c;-><init>(Landroid/content/Context;)V

    .line 302
    invoke-static {v0, p0}, Lcom/yanzhenjie/loading/c;->a(Lcom/yanzhenjie/loading/c;Lcom/yanzhenjie/loading/c$a;)V

    return-object v0
.end method

.method public qA(I)Lcom/yanzhenjie/loading/c$a;
    .locals 0

    .line 286
    iput p1, p0, Lcom/yanzhenjie/loading/c$a;->mDuration:I

    return-object p0
.end method

.method public qB(I)Lcom/yanzhenjie/loading/c$a;
    .locals 3

    const/4 v0, 0x3

    .line 297
    new-array v0, v0, [I

    invoke-direct {p0, p1}, Lcom/yanzhenjie/loading/c$a;->nj(I)I

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    invoke-direct {p0, p1}, Lcom/yanzhenjie/loading/c$a;->nk(I)I

    move-result v1

    const/4 v2, 0x1

    aput v1, v0, v2

    const/4 v1, 0x2

    aput p1, v0, v1

    invoke-virtual {p0, v0}, Lcom/yanzhenjie/loading/c$a;->t([I)Lcom/yanzhenjie/loading/c$a;

    move-result-object p1

    return-object p1
.end method

.method public qw(I)Lcom/yanzhenjie/loading/c$a;
    .locals 0

    .line 266
    iput p1, p0, Lcom/yanzhenjie/loading/c$a;->mWidth:I

    return-object p0
.end method

.method public qx(I)Lcom/yanzhenjie/loading/c$a;
    .locals 0

    .line 271
    iput p1, p0, Lcom/yanzhenjie/loading/c$a;->mHeight:I

    return-object p0
.end method

.method public qy(I)Lcom/yanzhenjie/loading/c$a;
    .locals 0

    .line 276
    iput p1, p0, Lcom/yanzhenjie/loading/c$a;->cID:I

    return-object p0
.end method

.method public qz(I)Lcom/yanzhenjie/loading/c$a;
    .locals 0

    .line 281
    iput p1, p0, Lcom/yanzhenjie/loading/c$a;->cIE:I

    return-object p0
.end method

.method public t([I)Lcom/yanzhenjie/loading/c$a;
    .locals 0

    .line 292
    iput-object p1, p0, Lcom/yanzhenjie/loading/c$a;->cIt:[I

    return-object p0
.end method
