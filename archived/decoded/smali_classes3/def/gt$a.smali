.class Ldef/gt$a;
.super Ljava/lang/Object;
.source "BadgeRenderer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/gt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field private final RW:Landroid/graphics/Bitmap;

.field final synthetic RX:Ldef/gt;

.field private final mPadding:I

.field private final mPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Ldef/gt;I)V
    .locals 3

    .line 171
    iput-object p1, p0, Ldef/gt$a;->RX:Ldef/gt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 168
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldef/gt$a;->mPaint:Landroid/graphics/Paint;

    .line 172
    iput p2, p0, Ldef/gt$a;->mPadding:I

    .line 173
    invoke-static {p1}, Ldef/gt;->a(Ldef/gt;)I

    move-result v0

    invoke-static {p1}, Ldef/gt;->a(Ldef/gt;)I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ldef/gt$a;->RW:Landroid/graphics/Bitmap;

    .line 174
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0}, Landroid/graphics/Canvas;-><init>()V

    .line 175
    iget-object v1, p0, Ldef/gt$a;->RW:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 176
    invoke-static {p1}, Ldef/gt;->a(Ldef/gt;)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-static {p1}, Ldef/gt;->a(Ldef/gt;)I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-static {p1}, Ldef/gt;->a(Ldef/gt;)I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    sub-int/2addr p1, p2

    int-to-float p1, p1

    iget-object p2, p0, Ldef/gt$a;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2, p1, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method static synthetic a(Ldef/gt$a;)I
    .locals 0

    .line 164
    iget p0, p0, Ldef/gt$a;->mPadding:I

    return p0
.end method


# virtual methods
.method public a(Landroid/graphics/Shader;Landroid/graphics/Canvas;)V
    .locals 3

    .line 180
    iget-object v0, p0, Ldef/gt$a;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 181
    iget-object p1, p0, Ldef/gt$a;->RW:Landroid/graphics/Bitmap;

    iget-object v0, p0, Ldef/gt$a;->RX:Ldef/gt;

    invoke-static {v0}, Ldef/gt;->a(Ldef/gt;)I

    move-result v0

    neg-int v0, v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget-object v1, p0, Ldef/gt$a;->RX:Ldef/gt;

    invoke-static {v1}, Ldef/gt;->a(Ldef/gt;)I

    move-result v1

    neg-int v1, v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget-object v2, p0, Ldef/gt$a;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, p1, v0, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 182
    iget-object p1, p0, Ldef/gt$a;->mPaint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method
