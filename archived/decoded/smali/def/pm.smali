.class Ldef/pm;
.super Ljava/lang/Object;
.source "GifFrameLoader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/pm$d;,
        Ldef/pm$a;,
        Ldef/pm$c;,
        Ldef/pm$b;
    }
.end annotation


# instance fields
.field private aAM:Lcom/bumptech/glide/load/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bumptech/glide/load/j<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private aGg:Z

.field private final aGn:Ldef/li;

.field private aGo:Z

.field private aGp:Z

.field private aGq:Lcom/bumptech/glide/k;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bumptech/glide/k<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private aGr:Ldef/pm$a;

.field private aGs:Z

.field private aGt:Ldef/pm$a;

.field private aGu:Landroid/graphics/Bitmap;

.field private aGv:Ldef/pm$a;

.field private aGw:Ldef/pm$d;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field final auM:Lcom/bumptech/glide/l;

.field private final auo:Ldef/ml;

.field private final callbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/pm$b;",
            ">;"
        }
    .end annotation
.end field

.field private final handler:Landroid/os/Handler;


# direct methods
.method constructor <init>(Lcom/bumptech/glide/d;Ldef/li;IILcom/bumptech/glide/load/j;Landroid/graphics/Bitmap;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/d;",
            "Ldef/li;",
            "II",
            "Lcom/bumptech/glide/load/j<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Landroid/graphics/Bitmap;",
            ")V"
        }
    .end annotation

    .line 65
    invoke-virtual {p1}, Lcom/bumptech/glide/d;->vH()Ldef/ml;

    move-result-object v1

    .line 66
    invoke-virtual {p1}, Lcom/bumptech/glide/d;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/d;->bd(Landroid/content/Context;)Lcom/bumptech/glide/l;

    move-result-object v2

    .line 69
    invoke-virtual {p1}, Lcom/bumptech/glide/d;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/bumptech/glide/d;->bd(Landroid/content/Context;)Lcom/bumptech/glide/l;

    move-result-object p1

    invoke-static {p1, p3, p4}, Ldef/pm;->a(Lcom/bumptech/glide/l;II)Lcom/bumptech/glide/k;

    move-result-object v5

    const/4 v4, 0x0

    move-object v0, p0

    move-object v3, p2

    move-object v6, p5

    move-object v7, p6

    .line 64
    invoke-direct/range {v0 .. v7}, Ldef/pm;-><init>(Ldef/ml;Lcom/bumptech/glide/l;Ldef/li;Landroid/os/Handler;Lcom/bumptech/glide/k;Lcom/bumptech/glide/load/j;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method constructor <init>(Ldef/ml;Lcom/bumptech/glide/l;Ldef/li;Landroid/os/Handler;Lcom/bumptech/glide/k;Lcom/bumptech/glide/load/j;Landroid/graphics/Bitmap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ml;",
            "Lcom/bumptech/glide/l;",
            "Ldef/li;",
            "Landroid/os/Handler;",
            "Lcom/bumptech/glide/k<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Lcom/bumptech/glide/load/j<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Landroid/graphics/Bitmap;",
            ")V"
        }
    .end annotation

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/pm;->callbacks:Ljava/util/List;

    .line 83
    iput-object p2, p0, Ldef/pm;->auM:Lcom/bumptech/glide/l;

    if-nez p4, :cond_0

    .line 85
    new-instance p4, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    new-instance v0, Ldef/pm$c;

    invoke-direct {v0, p0}, Ldef/pm$c;-><init>(Ldef/pm;)V

    invoke-direct {p4, p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    .line 87
    :cond_0
    iput-object p1, p0, Ldef/pm;->auo:Ldef/ml;

    .line 88
    iput-object p4, p0, Ldef/pm;->handler:Landroid/os/Handler;

    .line 89
    iput-object p5, p0, Ldef/pm;->aGq:Lcom/bumptech/glide/k;

    .line 91
    iput-object p3, p0, Ldef/pm;->aGn:Ldef/li;

    .line 93
    invoke-virtual {p0, p6, p7}, Ldef/pm;->a(Lcom/bumptech/glide/load/j;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method private static a(Lcom/bumptech/glide/l;II)Lcom/bumptech/glide/k;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/l;",
            "II)",
            "Lcom/bumptech/glide/k<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 337
    invoke-virtual {p0}, Lcom/bumptech/glide/l;->wd()Lcom/bumptech/glide/k;

    move-result-object p0

    sget-object v0, Lcom/bumptech/glide/load/engine/h;->azJ:Lcom/bumptech/glide/load/engine/h;

    .line 339
    invoke-static {v0}, Lcom/bumptech/glide/request/g;->a(Lcom/bumptech/glide/load/engine/h;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    const/4 v1, 0x1

    .line 340
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->bl(Z)Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 341
    invoke-virtual {v0, v1}, Lcom/bumptech/glide/request/g;->bn(Z)Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 342
    invoke-virtual {v0, p1, p2}, Lcom/bumptech/glide/request/g;->au(II)Lcom/bumptech/glide/request/g;

    move-result-object p1

    .line 338
    invoke-virtual {p0, p1}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object p0

    return-object p0
.end method

.method private start()V
    .locals 1

    .line 165
    iget-boolean v0, p0, Ldef/pm;->aGg:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 168
    iput-boolean v0, p0, Ldef/pm;->aGg:Z

    const/4 v0, 0x0

    .line 169
    iput-boolean v0, p0, Ldef/pm;->aGs:Z

    .line 171
    invoke-direct {p0}, Ldef/pm;->zJ()V

    return-void
.end method

.method private stop()V
    .locals 1

    const/4 v0, 0x0

    .line 175
    iput-boolean v0, p0, Ldef/pm;->aGg:Z

    return-void
.end method

.method private zH()I
    .locals 3

    .line 148
    invoke-virtual {p0}, Ldef/pm;->zI()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Ldef/pm;->zI()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 149
    invoke-virtual {p0}, Ldef/pm;->zI()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    .line 148
    invoke-static {v0, v1, v2}, Ldef/rz;->i(IILandroid/graphics/Bitmap$Config;)I

    move-result v0

    return v0
.end method

.method private zJ()V
    .locals 5

    .line 203
    iget-boolean v0, p0, Ldef/pm;->aGg:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Ldef/pm;->aGo:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 206
    :cond_0
    iget-boolean v0, p0, Ldef/pm;->aGp:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 207
    iget-object v0, p0, Ldef/pm;->aGv:Ldef/pm$a;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    const-string v3, "Pending target must be null when starting from the first frame"

    invoke-static {v0, v3}, Ldef/rx;->b(ZLjava/lang/String;)V

    .line 209
    iget-object v0, p0, Ldef/pm;->aGn:Ldef/li;

    invoke-interface {v0}, Ldef/li;->wz()V

    .line 210
    iput-boolean v2, p0, Ldef/pm;->aGp:Z

    .line 212
    :cond_2
    iget-object v0, p0, Ldef/pm;->aGv:Ldef/pm$a;

    if-eqz v0, :cond_3

    .line 213
    iget-object v0, p0, Ldef/pm;->aGv:Ldef/pm$a;

    const/4 v1, 0x0

    .line 214
    iput-object v1, p0, Ldef/pm;->aGv:Ldef/pm$a;

    .line 215
    invoke-virtual {p0, v0}, Ldef/pm;->a(Ldef/pm$a;)V

    return-void

    .line 218
    :cond_3
    iput-boolean v1, p0, Ldef/pm;->aGo:Z

    .line 221
    iget-object v0, p0, Ldef/pm;->aGn:Ldef/li;

    invoke-interface {v0}, Ldef/li;->wx()I

    move-result v0

    .line 222
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    int-to-long v3, v0

    add-long/2addr v1, v3

    .line 224
    iget-object v0, p0, Ldef/pm;->aGn:Ldef/li;

    invoke-interface {v0}, Ldef/li;->advance()V

    .line 225
    new-instance v0, Ldef/pm$a;

    iget-object v3, p0, Ldef/pm;->handler:Landroid/os/Handler;

    iget-object v4, p0, Ldef/pm;->aGn:Ldef/li;

    invoke-interface {v4}, Ldef/li;->wy()I

    move-result v4

    invoke-direct {v0, v3, v4, v1, v2}, Ldef/pm$a;-><init>(Landroid/os/Handler;IJ)V

    iput-object v0, p0, Ldef/pm;->aGt:Ldef/pm$a;

    .line 226
    iget-object v0, p0, Ldef/pm;->aGq:Lcom/bumptech/glide/k;

    invoke-static {}, Ldef/pm;->zM()Lcom/bumptech/glide/load/d;

    move-result-object v1

    invoke-static {v1}, Lcom/bumptech/glide/request/g;->j(Lcom/bumptech/glide/load/d;)Lcom/bumptech/glide/request/g;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object v0

    iget-object v1, p0, Ldef/pm;->aGn:Ldef/li;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/k;->C(Ljava/lang/Object;)Lcom/bumptech/glide/k;

    move-result-object v0

    iget-object v1, p0, Ldef/pm;->aGt:Ldef/pm$a;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/k;->b(Ldef/qw;)Ldef/qw;

    return-void

    :cond_4
    :goto_1
    return-void
.end method

.method private zK()V
    .locals 2

    .line 230
    iget-object v0, p0, Ldef/pm;->aGu:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 231
    iget-object v0, p0, Ldef/pm;->auo:Ldef/ml;

    iget-object v1, p0, Ldef/pm;->aGu:Landroid/graphics/Bitmap;

    invoke-interface {v0, v1}, Ldef/ml;->n(Landroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    .line 232
    iput-object v0, p0, Ldef/pm;->aGu:Landroid/graphics/Bitmap;

    :cond_0
    return-void
.end method

.method private static zM()Lcom/bumptech/glide/load/d;
    .locals 3

    .line 348
    new-instance v0, Ldef/rn;

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-direct {v0, v1}, Ldef/rn;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method a(Lcom/bumptech/glide/load/j;Landroid/graphics/Bitmap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/j<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Landroid/graphics/Bitmap;",
            ")V"
        }
    .end annotation

    .line 97
    invoke-static {p1}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/load/j;

    iput-object v0, p0, Ldef/pm;->aAM:Lcom/bumptech/glide/load/j;

    .line 98
    invoke-static {p2}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/Bitmap;

    iput-object p2, p0, Ldef/pm;->aGu:Landroid/graphics/Bitmap;

    .line 99
    iget-object p2, p0, Ldef/pm;->aGq:Lcom/bumptech/glide/k;

    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/bumptech/glide/k;->b(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/k;

    move-result-object p1

    iput-object p1, p0, Ldef/pm;->aGq:Lcom/bumptech/glide/k;

    return-void
.end method

.method a(Ldef/pm$a;)V
    .locals 3
    .annotation build Landroid/support/annotation/VisibleForTesting;
    .end annotation

    .line 252
    iget-object v0, p0, Ldef/pm;->aGw:Ldef/pm$d;

    if-eqz v0, :cond_0

    .line 253
    iget-object v0, p0, Ldef/pm;->aGw:Ldef/pm$d;

    invoke-interface {v0}, Ldef/pm$d;->zG()V

    :cond_0
    const/4 v0, 0x0

    .line 255
    iput-boolean v0, p0, Ldef/pm;->aGo:Z

    .line 256
    iget-boolean v0, p0, Ldef/pm;->aGs:Z

    const/4 v1, 0x2

    if-eqz v0, :cond_1

    .line 257
    iget-object v0, p0, Ldef/pm;->handler:Landroid/os/Handler;

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void

    .line 264
    :cond_1
    iget-boolean v0, p0, Ldef/pm;->aGg:Z

    if-nez v0, :cond_2

    .line 265
    iput-object p1, p0, Ldef/pm;->aGv:Ldef/pm$a;

    return-void

    .line 269
    :cond_2
    invoke-virtual {p1}, Ldef/pm$a;->zN()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 270
    invoke-direct {p0}, Ldef/pm;->zK()V

    .line 271
    iget-object v0, p0, Ldef/pm;->aGr:Ldef/pm$a;

    .line 272
    iput-object p1, p0, Ldef/pm;->aGr:Ldef/pm$a;

    .line 275
    iget-object p1, p0, Ldef/pm;->callbacks:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :goto_0
    if-ltz p1, :cond_3

    .line 276
    iget-object v2, p0, Ldef/pm;->callbacks:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/pm$b;

    .line 277
    invoke-interface {v2}, Ldef/pm$b;->zG()V

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_3
    if-eqz v0, :cond_4

    .line 280
    iget-object p1, p0, Ldef/pm;->handler:Landroid/os/Handler;

    invoke-virtual {p1, v1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    .line 284
    :cond_4
    invoke-direct {p0}, Ldef/pm;->zJ()V

    return-void
.end method

.method a(Ldef/pm$b;)V
    .locals 2

    .line 111
    iget-boolean v0, p0, Ldef/pm;->aGs:Z

    if-nez v0, :cond_2

    .line 114
    iget-object v0, p0, Ldef/pm;->callbacks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 117
    iget-object v0, p0, Ldef/pm;->callbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    .line 118
    iget-object v1, p0, Ldef/pm;->callbacks:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v0, :cond_0

    .line 120
    invoke-direct {p0}, Ldef/pm;->start()V

    :cond_0
    return-void

    .line 115
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot subscribe twice in a row"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 112
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot subscribe to a cleared frame loader"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method a(Ldef/pm$d;)V
    .locals 0
    .param p1    # Ldef/pm$d;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/VisibleForTesting;
    .end annotation

    .line 247
    iput-object p1, p0, Ldef/pm;->aGw:Ldef/pm$d;

    return-void
.end method

.method b(Ldef/pm$b;)V
    .locals 1

    .line 125
    iget-object v0, p0, Ldef/pm;->callbacks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 126
    iget-object p1, p0, Ldef/pm;->callbacks:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 127
    invoke-direct {p0}, Ldef/pm;->stop()V

    :cond_0
    return-void
.end method

.method clear()V
    .locals 3

    .line 179
    iget-object v0, p0, Ldef/pm;->callbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 180
    invoke-direct {p0}, Ldef/pm;->zK()V

    .line 181
    invoke-direct {p0}, Ldef/pm;->stop()V

    .line 182
    iget-object v0, p0, Ldef/pm;->aGr:Ldef/pm$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 183
    iget-object v0, p0, Ldef/pm;->auM:Lcom/bumptech/glide/l;

    iget-object v2, p0, Ldef/pm;->aGr:Ldef/pm$a;

    invoke-virtual {v0, v2}, Lcom/bumptech/glide/l;->d(Ldef/qw;)V

    .line 184
    iput-object v1, p0, Ldef/pm;->aGr:Ldef/pm$a;

    .line 186
    :cond_0
    iget-object v0, p0, Ldef/pm;->aGt:Ldef/pm$a;

    if-eqz v0, :cond_1

    .line 187
    iget-object v0, p0, Ldef/pm;->auM:Lcom/bumptech/glide/l;

    iget-object v2, p0, Ldef/pm;->aGt:Ldef/pm$a;

    invoke-virtual {v0, v2}, Lcom/bumptech/glide/l;->d(Ldef/qw;)V

    .line 188
    iput-object v1, p0, Ldef/pm;->aGt:Ldef/pm$a;

    .line 190
    :cond_1
    iget-object v0, p0, Ldef/pm;->aGv:Ldef/pm$a;

    if-eqz v0, :cond_2

    .line 191
    iget-object v0, p0, Ldef/pm;->auM:Lcom/bumptech/glide/l;

    iget-object v2, p0, Ldef/pm;->aGv:Ldef/pm$a;

    invoke-virtual {v0, v2}, Lcom/bumptech/glide/l;->d(Ldef/qw;)V

    .line 192
    iput-object v1, p0, Ldef/pm;->aGv:Ldef/pm$a;

    .line 194
    :cond_2
    iget-object v0, p0, Ldef/pm;->aGn:Ldef/li;

    invoke-interface {v0}, Ldef/li;->clear()V

    const/4 v0, 0x1

    .line 195
    iput-boolean v0, p0, Ldef/pm;->aGs:Z

    return-void
.end method

.method getBuffer()Ljava/nio/ByteBuffer;
    .locals 1

    .line 153
    iget-object v0, p0, Ldef/pm;->aGn:Ldef/li;

    invoke-interface {v0}, Ldef/li;->getData()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method getCurrentIndex()I
    .locals 1

    .line 144
    iget-object v0, p0, Ldef/pm;->aGr:Ldef/pm$a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/pm;->aGr:Ldef/pm$a;

    iget v0, v0, Ldef/pm$a;->index:I

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    return v0
.end method

.method getFrameCount()I
    .locals 1

    .line 157
    iget-object v0, p0, Ldef/pm;->aGn:Ldef/li;

    invoke-interface {v0}, Ldef/li;->getFrameCount()I

    move-result v0

    return v0
.end method

.method getHeight()I
    .locals 1

    .line 136
    invoke-virtual {p0}, Ldef/pm;->zI()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    return v0
.end method

.method getSize()I
    .locals 2

    .line 140
    iget-object v0, p0, Ldef/pm;->aGn:Ldef/li;

    invoke-interface {v0}, Ldef/li;->wD()I

    move-result v0

    invoke-direct {p0}, Ldef/pm;->zH()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method getWidth()I
    .locals 1

    .line 132
    invoke-virtual {p0}, Ldef/pm;->zI()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    return v0
.end method

.method wA()I
    .locals 1

    .line 161
    iget-object v0, p0, Ldef/pm;->aGn:Ldef/li;

    invoke-interface {v0}, Ldef/li;->wC()I

    move-result v0

    return v0
.end method

.method zI()Landroid/graphics/Bitmap;
    .locals 1

    .line 199
    iget-object v0, p0, Ldef/pm;->aGr:Ldef/pm$a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/pm;->aGr:Ldef/pm$a;

    invoke-virtual {v0}, Ldef/pm$a;->zN()Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/pm;->aGu:Landroid/graphics/Bitmap;

    :goto_0
    return-object v0
.end method

.method zL()V
    .locals 3

    .line 237
    iget-boolean v0, p0, Ldef/pm;->aGg:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    const-string v2, "Can\'t restart a running animation"

    invoke-static {v0, v2}, Ldef/rx;->b(ZLjava/lang/String;)V

    .line 238
    iput-boolean v1, p0, Ldef/pm;->aGp:Z

    .line 239
    iget-object v0, p0, Ldef/pm;->aGv:Ldef/pm$a;

    if-eqz v0, :cond_0

    .line 240
    iget-object v0, p0, Ldef/pm;->auM:Lcom/bumptech/glide/l;

    iget-object v1, p0, Ldef/pm;->aGv:Ldef/pm$a;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/l;->d(Ldef/qw;)V

    const/4 v0, 0x0

    .line 241
    iput-object v0, p0, Ldef/pm;->aGv:Ldef/pm$a;

    :cond_0
    return-void
.end method

.method zx()Landroid/graphics/Bitmap;
    .locals 1

    .line 107
    iget-object v0, p0, Ldef/pm;->aGu:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method zy()Lcom/bumptech/glide/load/j;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/bumptech/glide/load/j<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 103
    iget-object v0, p0, Ldef/pm;->aAM:Lcom/bumptech/glide/load/j;

    return-object v0
.end method
