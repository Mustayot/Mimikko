.class Ldef/pm$a;
.super Ldef/qu;
.source "GifFrameLoader.java"


# annotations
.annotation build Landroid/support/annotation/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/pm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/qu<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field private final aGx:J

.field private aGy:Landroid/graphics/Bitmap;

.field private final handler:Landroid/os/Handler;

.field final index:I


# direct methods
.method constructor <init>(Landroid/os/Handler;IJ)V
    .locals 0

    .line 315
    invoke-direct {p0}, Ldef/qu;-><init>()V

    .line 316
    iput-object p1, p0, Ldef/pm$a;->handler:Landroid/os/Handler;

    .line 317
    iput p2, p0, Ldef/pm$a;->index:I

    .line 318
    iput-wide p3, p0, Ldef/pm$a;->aGx:J

    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/Bitmap;Ldef/re;)V
    .locals 2
    .param p1    # Landroid/graphics/Bitmap;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/re;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Ldef/re<",
            "-",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    .line 328
    iput-object p1, p0, Ldef/pm$a;->aGy:Landroid/graphics/Bitmap;

    .line 329
    iget-object p1, p0, Ldef/pm$a;->handler:Landroid/os/Handler;

    const/4 p2, 0x1

    invoke-virtual {p1, p2, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 330
    iget-object p2, p0, Ldef/pm$a;->handler:Landroid/os/Handler;

    iget-wide v0, p0, Ldef/pm$a;->aGx:J

    invoke-virtual {p2, p1, v0, v1}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;Ldef/re;)V
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/re;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 308
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Ldef/pm$a;->a(Landroid/graphics/Bitmap;Ldef/re;)V

    return-void
.end method

.method zN()Landroid/graphics/Bitmap;
    .locals 1

    .line 322
    iget-object v0, p0, Ldef/pm$a;->aGy:Landroid/graphics/Bitmap;

    return-object v0
.end method
