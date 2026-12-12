.class Lcom/bumptech/glide/load/resource/bitmap/w$a;
.super Ljava/lang/Object;
.source "StreamBitmapDecoder.java"

# interfaces
.implements Lcom/bumptech/glide/load/resource/bitmap/n$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bumptech/glide/load/resource/bitmap/w;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field private final aFB:Ldef/rr;

.field private final aya:Lcom/bumptech/glide/load/resource/bitmap/t;


# direct methods
.method constructor <init>(Lcom/bumptech/glide/load/resource/bitmap/t;Ldef/rr;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    iput-object p1, p0, Lcom/bumptech/glide/load/resource/bitmap/w$a;->aya:Lcom/bumptech/glide/load/resource/bitmap/t;

    .line 82
    iput-object p2, p0, Lcom/bumptech/glide/load/resource/bitmap/w$a;->aFB:Ldef/rr;

    return-void
.end method


# virtual methods
.method public a(Ldef/ml;Landroid/graphics/Bitmap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/w$a;->aFB:Ldef/rr;

    invoke-virtual {v0}, Ldef/rr;->BD()Ljava/io/IOException;

    move-result-object v0

    if-eqz v0, :cond_1

    if-eqz p2, :cond_0

    .line 102
    invoke-interface {p1, p2}, Ldef/ml;->n(Landroid/graphics/Bitmap;)V

    .line 104
    :cond_0
    throw v0

    :cond_1
    return-void
.end method

.method public zj()V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/w$a;->aya:Lcom/bumptech/glide/load/resource/bitmap/t;

    invoke-virtual {v0}, Lcom/bumptech/glide/load/resource/bitmap/t;->zp()V

    return-void
.end method
