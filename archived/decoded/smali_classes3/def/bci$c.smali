.class Ldef/bci$c;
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
    name = "c"
.end annotation


# instance fields
.field private cEX:Ldef/bci;

.field private cEZ:I

.field private cEe:Ljava/lang/String;

.field private cFa:I

.field private mImageView:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Ldef/bci;Landroid/widget/ImageView;Ljava/lang/String;II)V
    .locals 0

    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 179
    iput-object p1, p0, Ldef/bci$c;->cEX:Ldef/bci;

    .line 180
    iput-object p3, p0, Ldef/bci$c;->cEe:Ljava/lang/String;

    .line 181
    iput-object p2, p0, Ldef/bci$c;->mImageView:Landroid/widget/ImageView;

    .line 182
    iput p4, p0, Ldef/bci$c;->cEZ:I

    .line 183
    iput p5, p0, Ldef/bci$c;->cFa:I

    return-void
.end method

.method private D(Landroid/graphics/Bitmap;)V
    .locals 4

    .line 199
    iget-object v0, p0, Ldef/bci$c;->cEX:Ldef/bci;

    iget-object v1, p0, Ldef/bci$c;->cEe:Ljava/lang/String;

    iget v2, p0, Ldef/bci$c;->cEZ:I

    iget v3, p0, Ldef/bci$c;->cFa:I

    invoke-static {v0, v1, v2, v3, p1}, Ldef/bci;->a(Ldef/bci;Ljava/lang/String;IILandroid/graphics/Bitmap;)V

    .line 200
    new-instance v0, Ldef/bci$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/bci$a;-><init>(Ldef/bci$1;)V

    .line 201
    iput-object p1, v0, Ldef/bci$a;->mBitmap:Landroid/graphics/Bitmap;

    .line 202
    iget-object p1, p0, Ldef/bci$c;->mImageView:Landroid/widget/ImageView;

    iput-object p1, v0, Ldef/bci$a;->mImageView:Landroid/widget/ImageView;

    .line 203
    iget-object p1, p0, Ldef/bci$c;->cEe:Ljava/lang/String;

    iput-object p1, v0, Ldef/bci$a;->cEW:Ljava/lang/String;

    .line 204
    invoke-static {}, Ldef/bci;->aqH()Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 188
    new-instance v0, Ldef/bcp;

    iget-object v1, p0, Ldef/bci$c;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/bcp;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Ldef/bci$c;->cEe:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ldef/bcp;->hz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 191
    :try_start_0
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 193
    invoke-static {}, Ldef/bci;->aqG()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Load thumbnail error, the path of file: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ldef/bci$c;->cEe:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    .line 195
    :goto_0
    invoke-direct {p0, v0}, Ldef/bci$c;->D(Landroid/graphics/Bitmap;)V

    return-void
.end method
