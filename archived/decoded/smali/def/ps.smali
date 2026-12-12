.class public final Ldef/ps;
.super Ljava/lang/Object;
.source "DrawableBytesTranscoder.java"

# interfaces
.implements Ldef/pu;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/pu<",
        "Landroid/graphics/drawable/Drawable;",
        "[B>;"
    }
.end annotation


# instance fields
.field private final aGE:Ldef/pu;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/pu<",
            "Landroid/graphics/Bitmap;",
            "[B>;"
        }
    .end annotation
.end field

.field private final aGF:Ldef/pu;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/pu<",
            "Ldef/pi;",
            "[B>;"
        }
    .end annotation
.end field

.field private final auo:Ldef/ml;


# direct methods
.method public constructor <init>(Ldef/ml;Ldef/pu;Ldef/pu;)V
    .locals 0
    .param p1    # Ldef/ml;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/pu;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ldef/pu;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ml;",
            "Ldef/pu<",
            "Landroid/graphics/Bitmap;",
            "[B>;",
            "Ldef/pu<",
            "Ldef/pi;",
            "[B>;)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Ldef/ps;->auo:Ldef/ml;

    .line 29
    iput-object p2, p0, Ldef/ps;->aGE:Ldef/pu;

    .line 30
    iput-object p3, p0, Ldef/ps;->aGF:Ldef/pu;

    return-void
.end method

.method private static l(Lcom/bumptech/glide/load/engine/t;)Lcom/bumptech/glide/load/engine/t;
    .locals 0
    .param p0    # Lcom/bumptech/glide/load/engine/t;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/engine/t<",
            "Landroid/graphics/drawable/Drawable;",
            ">;)",
            "Lcom/bumptech/glide/load/engine/t<",
            "Ldef/pi;",
            ">;"
        }
    .end annotation

    return-object p0
.end method


# virtual methods
.method public a(Lcom/bumptech/glide/load/engine/t;Lcom/bumptech/glide/load/g;)Lcom/bumptech/glide/load/engine/t;
    .locals 2
    .param p1    # Lcom/bumptech/glide/load/engine/t;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/load/g;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/engine/t<",
            "Landroid/graphics/drawable/Drawable;",
            ">;",
            "Lcom/bumptech/glide/load/g;",
            ")",
            "Lcom/bumptech/glide/load/engine/t<",
            "[B>;"
        }
    .end annotation

    .line 37
    invoke-interface {p1}, Lcom/bumptech/glide/load/engine/t;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    .line 38
    instance-of v1, v0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v1, :cond_0

    .line 39
    iget-object p1, p0, Ldef/ps;->aGE:Ldef/pu;

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    .line 40
    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Ldef/ps;->auo:Ldef/ml;

    invoke-static {v0, v1}, Lcom/bumptech/glide/load/resource/bitmap/f;->a(Landroid/graphics/Bitmap;Ldef/ml;)Lcom/bumptech/glide/load/resource/bitmap/f;

    move-result-object v0

    .line 39
    invoke-interface {p1, v0, p2}, Ldef/pu;->a(Lcom/bumptech/glide/load/engine/t;Lcom/bumptech/glide/load/g;)Lcom/bumptech/glide/load/engine/t;

    move-result-object p1

    return-object p1

    .line 41
    :cond_0
    instance-of v0, v0, Ldef/pi;

    if-eqz v0, :cond_1

    .line 42
    iget-object v0, p0, Ldef/ps;->aGF:Ldef/pu;

    invoke-static {p1}, Ldef/ps;->l(Lcom/bumptech/glide/load/engine/t;)Lcom/bumptech/glide/load/engine/t;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Ldef/pu;->a(Lcom/bumptech/glide/load/engine/t;Lcom/bumptech/glide/load/g;)Lcom/bumptech/glide/load/engine/t;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method
