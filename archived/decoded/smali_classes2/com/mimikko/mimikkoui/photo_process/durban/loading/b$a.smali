.class public Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;
.super Ljava/lang/Object;
.source "LevelLoadingRenderer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;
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
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->mContext:Landroid/content/Context;

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)I
    .locals 0

    .line 249
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->mWidth:I

    return p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)I
    .locals 0

    .line 249
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->mHeight:I

    return p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)I
    .locals 0

    .line 249
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->cID:I

    return p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)I
    .locals 0

    .line 249
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->cIE:I

    return p0
.end method

.method static synthetic f(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)I
    .locals 0

    .line 249
    iget p0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->mDuration:I

    return p0
.end method

.method static synthetic g(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)[I
    .locals 0

    .line 249
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->cIt:[I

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
.method public arF()Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;
    .locals 2

    .line 301
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;-><init>(Landroid/content/Context;)V

    .line 302
    invoke-static {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;->a(Lcom/mimikko/mimikkoui/photo_process/durban/loading/b;Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;)V

    return-object v0
.end method

.method public nd(I)Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;
    .locals 0

    .line 266
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->mWidth:I

    return-object p0
.end method

.method public ne(I)Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;
    .locals 0

    .line 271
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->mHeight:I

    return-object p0
.end method

.method public nf(I)Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;
    .locals 0

    .line 276
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->cID:I

    return-object p0
.end method

.method public ng(I)Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;
    .locals 0

    .line 281
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->cIE:I

    return-object p0
.end method

.method public nh(I)Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;
    .locals 0

    .line 286
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->mDuration:I

    return-object p0
.end method

.method public ni(I)Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;
    .locals 3

    const/4 v0, 0x3

    .line 297
    new-array v0, v0, [I

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->nj(I)I

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->nk(I)I

    move-result v1

    const/4 v2, 0x1

    aput v1, v0, v2

    const/4 v1, 0x2

    aput p1, v0, v1

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->s([I)Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;

    move-result-object p1

    return-object p1
.end method

.method public s([I)Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;
    .locals 0

    .line 292
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/loading/b$a;->cIt:[I

    return-object p0
.end method
