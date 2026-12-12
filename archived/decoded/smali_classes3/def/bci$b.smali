.class Ldef/bci$b;
.super Ljava/lang/Object;
.source "DefaultAlbumLoader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bci;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# instance fields
.field private cEX:Ldef/bci;

.field private cEY:Ljava/lang/String;

.field private cEZ:I

.field private cFa:I

.field private mImageView:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Ldef/bci;Landroid/widget/ImageView;Ljava/lang/String;II)V
    .locals 0

    .line 216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 217
    iput-object p1, p0, Ldef/bci$b;->cEX:Ldef/bci;

    .line 218
    iput-object p3, p0, Ldef/bci$b;->cEY:Ljava/lang/String;

    .line 219
    iput-object p2, p0, Ldef/bci$b;->mImageView:Landroid/widget/ImageView;

    .line 220
    iput p4, p0, Ldef/bci$b;->cEZ:I

    .line 221
    iput p5, p0, Ldef/bci$b;->cFa:I

    return-void
.end method

.method private D(Landroid/graphics/Bitmap;)V
    .locals 4

    .line 231
    iget-object v0, p0, Ldef/bci$b;->cEX:Ldef/bci;

    iget-object v1, p0, Ldef/bci$b;->cEY:Ljava/lang/String;

    iget v2, p0, Ldef/bci$b;->cEZ:I

    iget v3, p0, Ldef/bci$b;->cFa:I

    invoke-static {v0, v1, v2, v3, p1}, Ldef/bci;->a(Ldef/bci;Ljava/lang/String;IILandroid/graphics/Bitmap;)V

    .line 232
    new-instance v0, Ldef/bci$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/bci$a;-><init>(Ldef/bci$1;)V

    .line 233
    iput-object p1, v0, Ldef/bci$a;->mBitmap:Landroid/graphics/Bitmap;

    .line 234
    iget-object p1, p0, Ldef/bci$b;->mImageView:Landroid/widget/ImageView;

    iput-object p1, v0, Ldef/bci$a;->mImageView:Landroid/widget/ImageView;

    .line 235
    iget-object p1, p0, Ldef/bci$b;->cEY:Ljava/lang/String;

    iput-object p1, v0, Ldef/bci$a;->cEW:Ljava/lang/String;

    .line 236
    invoke-static {}, Ldef/bci;->aqH()Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 226
    iget-object v0, p0, Ldef/bci$b;->cEY:Ljava/lang/String;

    iget v1, p0, Ldef/bci$b;->cEZ:I

    iget v2, p0, Ldef/bci$b;->cFa:I

    invoke-static {v0, v1, v2}, Ldef/bci;->g(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 227
    invoke-direct {p0, v0}, Ldef/bci$b;->D(Landroid/graphics/Bitmap;)V

    return-void
.end method
