.class public Lcom/bumptech/glide/d;
.super Ljava/lang/Object;
.source "Glide.java"

# interfaces
.implements Landroid/content/ComponentCallbacks2;


# static fields
.field private static final TAG:Ljava/lang/String; = "Glide"

.field private static final auk:Ljava/lang/String; = "image_manager_disk_cache"

.field private static volatile aul:Lcom/bumptech/glide/d;

.field private static volatile aum:Z


# instance fields
.field private final aun:Lcom/bumptech/glide/load/engine/i;

.field private final auo:Ldef/ml;

.field private final aup:Ldef/ng;

.field private final auq:Ldef/nn;

.field private final aur:Lcom/bumptech/glide/f;

.field private final aus:Lcom/bumptech/glide/j;

.field private final aut:Ldef/mi;

.field private final auu:Lcom/bumptech/glide/manager/k;

.field private final auv:Lcom/bumptech/glide/manager/d;

.field private final auw:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bumptech/glide/l;",
            ">;"
        }
    .end annotation
.end field

.field private aux:Lcom/bumptech/glide/MemoryCategory;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/bumptech/glide/load/engine/i;Ldef/ng;Ldef/ml;Ldef/mi;Lcom/bumptech/glide/manager/k;Lcom/bumptech/glide/manager/d;ILcom/bumptech/glide/request/g;Ljava/util/Map;)V
    .locals 22
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/load/engine/i;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ldef/ng;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Ldef/ml;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Ldef/mi;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p6    # Lcom/bumptech/glide/manager/k;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p7    # Lcom/bumptech/glide/manager/d;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p9    # Lcom/bumptech/glide/request/g;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p10    # Ljava/util/Map;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/bumptech/glide/load/engine/i;",
            "Ldef/ng;",
            "Ldef/ml;",
            "Ldef/mi;",
            "Lcom/bumptech/glide/manager/k;",
            "Lcom/bumptech/glide/manager/d;",
            "I",
            "Lcom/bumptech/glide/request/g;",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/bumptech/glide/m<",
            "**>;>;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v1, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    .line 320
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 114
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, v0, Lcom/bumptech/glide/d;->auw:Ljava/util/List;

    .line 115
    sget-object v5, Lcom/bumptech/glide/MemoryCategory;->NORMAL:Lcom/bumptech/glide/MemoryCategory;

    iput-object v5, v0, Lcom/bumptech/glide/d;->aux:Lcom/bumptech/glide/MemoryCategory;

    move-object/from16 v8, p2

    .line 321
    iput-object v8, v0, Lcom/bumptech/glide/d;->aun:Lcom/bumptech/glide/load/engine/i;

    .line 322
    iput-object v3, v0, Lcom/bumptech/glide/d;->auo:Ldef/ml;

    .line 323
    iput-object v4, v0, Lcom/bumptech/glide/d;->aut:Ldef/mi;

    .line 324
    iput-object v1, v0, Lcom/bumptech/glide/d;->aup:Ldef/ng;

    move-object/from16 v5, p6

    .line 325
    iput-object v5, v0, Lcom/bumptech/glide/d;->auu:Lcom/bumptech/glide/manager/k;

    move-object/from16 v5, p7

    .line 326
    iput-object v5, v0, Lcom/bumptech/glide/d;->auv:Lcom/bumptech/glide/manager/d;

    .line 328
    invoke-virtual/range {p9 .. p9}, Lcom/bumptech/glide/request/g;->xm()Lcom/bumptech/glide/load/g;

    move-result-object v5

    sget-object v6, Lcom/bumptech/glide/load/resource/bitmap/n;->aFe:Lcom/bumptech/glide/load/f;

    invoke-virtual {v5, v6}, Lcom/bumptech/glide/load/g;->a(Lcom/bumptech/glide/load/f;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/bumptech/glide/load/DecodeFormat;

    .line 329
    new-instance v6, Ldef/nn;

    invoke-direct {v6, v1, v3, v5}, Ldef/nn;-><init>(Ldef/ng;Ldef/ml;Lcom/bumptech/glide/load/DecodeFormat;)V

    iput-object v6, v0, Lcom/bumptech/glide/d;->auq:Ldef/nn;

    .line 331
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 333
    new-instance v5, Lcom/bumptech/glide/j;

    invoke-direct {v5}, Lcom/bumptech/glide/j;-><init>()V

    iput-object v5, v0, Lcom/bumptech/glide/d;->aus:Lcom/bumptech/glide/j;

    .line 334
    iget-object v5, v0, Lcom/bumptech/glide/d;->aus:Lcom/bumptech/glide/j;

    new-instance v6, Lcom/bumptech/glide/load/resource/bitmap/m;

    invoke-direct {v6}, Lcom/bumptech/glide/load/resource/bitmap/m;-><init>()V

    invoke-virtual {v5, v6}, Lcom/bumptech/glide/j;->a(Lcom/bumptech/glide/load/ImageHeaderParser;)Lcom/bumptech/glide/j;

    .line 336
    new-instance v5, Lcom/bumptech/glide/load/resource/bitmap/n;

    iget-object v6, v0, Lcom/bumptech/glide/d;->aus:Lcom/bumptech/glide/j;

    invoke-virtual {v6}, Lcom/bumptech/glide/j;->vS()Ljava/util/List;

    move-result-object v6

    .line 337
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    invoke-direct {v5, v6, v7, v3, v4}, Lcom/bumptech/glide/load/resource/bitmap/n;-><init>(Ljava/util/List;Landroid/util/DisplayMetrics;Ldef/ml;Ldef/mi;)V

    .line 338
    new-instance v6, Ldef/pg;

    iget-object v7, v0, Lcom/bumptech/glide/d;->aus:Lcom/bumptech/glide/j;

    .line 339
    invoke-virtual {v7}, Lcom/bumptech/glide/j;->vS()Ljava/util/List;

    move-result-object v7

    invoke-direct {v6, v2, v7, v3, v4}, Ldef/pg;-><init>(Landroid/content/Context;Ljava/util/List;Ldef/ml;Ldef/mi;)V

    .line 341
    invoke-static/range {p4 .. p4}, Lcom/bumptech/glide/load/resource/bitmap/aa;->c(Ldef/ml;)Lcom/bumptech/glide/load/h;

    move-result-object v7

    .line 342
    new-instance v9, Lcom/bumptech/glide/load/resource/bitmap/i;

    invoke-direct {v9, v5}, Lcom/bumptech/glide/load/resource/bitmap/i;-><init>(Lcom/bumptech/glide/load/resource/bitmap/n;)V

    .line 343
    new-instance v10, Lcom/bumptech/glide/load/resource/bitmap/w;

    invoke-direct {v10, v5, v4}, Lcom/bumptech/glide/load/resource/bitmap/w;-><init>(Lcom/bumptech/glide/load/resource/bitmap/n;Ldef/mi;)V

    .line 344
    new-instance v5, Ldef/pc;

    invoke-direct {v5, v2}, Ldef/pc;-><init>(Landroid/content/Context;)V

    .line 346
    new-instance v11, Ldef/oi$c;

    invoke-direct {v11, v1}, Ldef/oi$c;-><init>(Landroid/content/res/Resources;)V

    .line 348
    new-instance v12, Ldef/oi$d;

    invoke-direct {v12, v1}, Ldef/oi$d;-><init>(Landroid/content/res/Resources;)V

    .line 350
    new-instance v13, Ldef/oi$b;

    invoke-direct {v13, v1}, Ldef/oi$b;-><init>(Landroid/content/res/Resources;)V

    .line 352
    new-instance v14, Ldef/oi$a;

    invoke-direct {v14, v1}, Ldef/oi$a;-><init>(Landroid/content/res/Resources;)V

    .line 354
    new-instance v15, Lcom/bumptech/glide/load/resource/bitmap/e;

    invoke-direct {v15, v4}, Lcom/bumptech/glide/load/resource/bitmap/e;-><init>(Ldef/mi;)V

    .line 356
    new-instance v8, Ldef/pq;

    invoke-direct {v8}, Ldef/pq;-><init>()V

    move-object/from16 v16, v8

    .line 357
    new-instance v8, Ldef/pt;

    invoke-direct {v8}, Ldef/pt;-><init>()V

    move-object/from16 v17, v8

    .line 359
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    move-object/from16 v18, v8

    .line 361
    iget-object v8, v0, Lcom/bumptech/glide/d;->aus:Lcom/bumptech/glide/j;

    const-class v2, Ljava/nio/ByteBuffer;

    move-object/from16 v19, v14

    new-instance v14, Ldef/ns;

    invoke-direct {v14}, Ldef/ns;-><init>()V

    .line 362
    invoke-virtual {v8, v2, v14}, Lcom/bumptech/glide/j;->b(Ljava/lang/Class;Lcom/bumptech/glide/load/a;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v8, Ljava/io/InputStream;

    new-instance v14, Ldef/oj;

    invoke-direct {v14, v4}, Ldef/oj;-><init>(Ldef/mi;)V

    .line 363
    invoke-virtual {v2, v8, v14}, Lcom/bumptech/glide/j;->b(Ljava/lang/Class;Lcom/bumptech/glide/load/a;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-string v8, "Bitmap"

    const-class v14, Ljava/nio/ByteBuffer;

    move-object/from16 v20, v12

    const-class v12, Landroid/graphics/Bitmap;

    .line 365
    invoke-virtual {v2, v8, v14, v12, v9}, Lcom/bumptech/glide/j;->a(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/h;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-string v8, "Bitmap"

    const-class v12, Ljava/io/InputStream;

    const-class v14, Landroid/graphics/Bitmap;

    .line 366
    invoke-virtual {v2, v8, v12, v14, v10}, Lcom/bumptech/glide/j;->a(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/h;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-string v8, "Bitmap"

    const-class v12, Landroid/os/ParcelFileDescriptor;

    const-class v14, Landroid/graphics/Bitmap;

    .line 367
    invoke-virtual {v2, v8, v12, v14, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/h;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-string v8, "Bitmap"

    const-class v12, Landroid/content/res/AssetFileDescriptor;

    const-class v14, Landroid/graphics/Bitmap;

    move-object/from16 v21, v13

    .line 376
    invoke-static/range {p4 .. p4}, Lcom/bumptech/glide/load/resource/bitmap/aa;->b(Ldef/ml;)Lcom/bumptech/glide/load/h;

    move-result-object v13

    .line 372
    invoke-virtual {v2, v8, v12, v14, v13}, Lcom/bumptech/glide/j;->a(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/h;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v8, Landroid/graphics/Bitmap;

    const-class v12, Landroid/graphics/Bitmap;

    .line 377
    invoke-static {}, Ldef/ol$a;->zb()Ldef/ol$a;

    move-result-object v13

    invoke-virtual {v2, v8, v12, v13}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-string v8, "Bitmap"

    const-class v12, Landroid/graphics/Bitmap;

    const-class v13, Landroid/graphics/Bitmap;

    new-instance v14, Lcom/bumptech/glide/load/resource/bitmap/y;

    invoke-direct {v14}, Lcom/bumptech/glide/load/resource/bitmap/y;-><init>()V

    .line 378
    invoke-virtual {v2, v8, v12, v13, v14}, Lcom/bumptech/glide/j;->a(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/h;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v8, Landroid/graphics/Bitmap;

    .line 380
    invoke-virtual {v2, v8, v15}, Lcom/bumptech/glide/j;->b(Ljava/lang/Class;Lcom/bumptech/glide/load/i;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-string v8, "BitmapDrawable"

    const-class v12, Ljava/nio/ByteBuffer;

    const-class v13, Landroid/graphics/drawable/BitmapDrawable;

    new-instance v14, Lcom/bumptech/glide/load/resource/bitmap/a;

    invoke-direct {v14, v1, v9}, Lcom/bumptech/glide/load/resource/bitmap/a;-><init>(Landroid/content/res/Resources;Lcom/bumptech/glide/load/h;)V

    .line 382
    invoke-virtual {v2, v8, v12, v13, v14}, Lcom/bumptech/glide/j;->a(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/h;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-string v8, "BitmapDrawable"

    const-class v9, Ljava/io/InputStream;

    const-class v12, Landroid/graphics/drawable/BitmapDrawable;

    new-instance v13, Lcom/bumptech/glide/load/resource/bitmap/a;

    invoke-direct {v13, v1, v10}, Lcom/bumptech/glide/load/resource/bitmap/a;-><init>(Landroid/content/res/Resources;Lcom/bumptech/glide/load/h;)V

    .line 387
    invoke-virtual {v2, v8, v9, v12, v13}, Lcom/bumptech/glide/j;->a(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/h;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-string v8, "BitmapDrawable"

    const-class v9, Landroid/os/ParcelFileDescriptor;

    const-class v10, Landroid/graphics/drawable/BitmapDrawable;

    new-instance v12, Lcom/bumptech/glide/load/resource/bitmap/a;

    invoke-direct {v12, v1, v7}, Lcom/bumptech/glide/load/resource/bitmap/a;-><init>(Landroid/content/res/Resources;Lcom/bumptech/glide/load/h;)V

    .line 392
    invoke-virtual {v2, v8, v9, v10, v12}, Lcom/bumptech/glide/j;->a(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/h;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v7, Landroid/graphics/drawable/BitmapDrawable;

    new-instance v8, Lcom/bumptech/glide/load/resource/bitmap/b;

    invoke-direct {v8, v3, v15}, Lcom/bumptech/glide/load/resource/bitmap/b;-><init>(Ldef/ml;Lcom/bumptech/glide/load/i;)V

    .line 397
    invoke-virtual {v2, v7, v8}, Lcom/bumptech/glide/j;->b(Ljava/lang/Class;Lcom/bumptech/glide/load/i;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-string v7, "Gif"

    const-class v8, Ljava/io/InputStream;

    const-class v9, Ldef/pi;

    new-instance v10, Ldef/pp;

    iget-object v12, v0, Lcom/bumptech/glide/d;->aus:Lcom/bumptech/glide/j;

    .line 403
    invoke-virtual {v12}, Lcom/bumptech/glide/j;->vS()Ljava/util/List;

    move-result-object v12

    invoke-direct {v10, v12, v6, v4}, Ldef/pp;-><init>(Ljava/util/List;Lcom/bumptech/glide/load/h;Ldef/mi;)V

    .line 399
    invoke-virtual {v2, v7, v8, v9, v10}, Lcom/bumptech/glide/j;->a(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/h;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-string v7, "Gif"

    const-class v8, Ljava/nio/ByteBuffer;

    const-class v9, Ldef/pi;

    .line 404
    invoke-virtual {v2, v7, v8, v9, v6}, Lcom/bumptech/glide/j;->a(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/h;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v6, Ldef/pi;

    new-instance v7, Ldef/pj;

    invoke-direct {v7}, Ldef/pj;-><init>()V

    .line 405
    invoke-virtual {v2, v6, v7}, Lcom/bumptech/glide/j;->b(Ljava/lang/Class;Lcom/bumptech/glide/load/i;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v6, Ldef/li;

    const-class v7, Ldef/li;

    .line 409
    invoke-static {}, Ldef/ol$a;->zb()Ldef/ol$a;

    move-result-object v8

    .line 408
    invoke-virtual {v2, v6, v7, v8}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-string v6, "Bitmap"

    const-class v7, Ldef/li;

    const-class v8, Landroid/graphics/Bitmap;

    new-instance v9, Ldef/pn;

    invoke-direct {v9, v3}, Ldef/pn;-><init>(Ldef/ml;)V

    .line 410
    invoke-virtual {v2, v6, v7, v8, v9}, Lcom/bumptech/glide/j;->a(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/h;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v6, Landroid/net/Uri;

    const-class v7, Landroid/graphics/drawable/Drawable;

    .line 416
    invoke-virtual {v2, v6, v7, v5}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/h;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v6, Landroid/net/Uri;

    const-class v7, Landroid/graphics/Bitmap;

    new-instance v8, Lcom/bumptech/glide/load/resource/bitmap/u;

    invoke-direct {v8, v5, v3}, Lcom/bumptech/glide/load/resource/bitmap/u;-><init>(Ldef/pc;Ldef/ml;)V

    .line 417
    invoke-virtual {v2, v6, v7, v8}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/h;)Lcom/bumptech/glide/j;

    move-result-object v2

    new-instance v5, Ldef/ow$a;

    invoke-direct {v5}, Ldef/ow$a;-><init>()V

    .line 420
    invoke-virtual {v2, v5}, Lcom/bumptech/glide/j;->a(Ldef/ls$a;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Ljava/io/File;

    const-class v6, Ljava/nio/ByteBuffer;

    new-instance v7, Ldef/nt$b;

    invoke-direct {v7}, Ldef/nt$b;-><init>()V

    .line 421
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Ljava/io/File;

    const-class v6, Ljava/io/InputStream;

    new-instance v7, Ldef/nv$e;

    invoke-direct {v7}, Ldef/nv$e;-><init>()V

    .line 422
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Ljava/io/File;

    const-class v6, Ljava/io/File;

    new-instance v7, Ldef/pe;

    invoke-direct {v7}, Ldef/pe;-><init>()V

    .line 423
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/h;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Ljava/io/File;

    const-class v6, Landroid/os/ParcelFileDescriptor;

    new-instance v7, Ldef/nv$b;

    invoke-direct {v7}, Ldef/nv$b;-><init>()V

    .line 424
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Ljava/io/File;

    const-class v6, Ljava/io/File;

    .line 426
    invoke-static {}, Ldef/ol$a;->zb()Ldef/ol$a;

    move-result-object v7

    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    new-instance v5, Ldef/ly$a;

    invoke-direct {v5, v4}, Ldef/ly$a;-><init>(Ldef/mi;)V

    .line 428
    invoke-virtual {v2, v5}, Lcom/bumptech/glide/j;->a(Ldef/ls$a;)Lcom/bumptech/glide/j;

    move-result-object v2

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v6, Ljava/io/InputStream;

    .line 429
    invoke-virtual {v2, v5, v6, v11}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v6, Landroid/os/ParcelFileDescriptor;

    move-object/from16 v7, v21

    .line 430
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Ljava/lang/Integer;

    const-class v6, Ljava/io/InputStream;

    .line 434
    invoke-virtual {v2, v5, v6, v11}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Ljava/lang/Integer;

    const-class v6, Landroid/os/ParcelFileDescriptor;

    .line 435
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Ljava/lang/Integer;

    const-class v6, Landroid/net/Uri;

    move-object/from16 v7, v20

    .line 439
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v6, Landroid/content/res/AssetFileDescriptor;

    move-object/from16 v8, v19

    .line 440
    invoke-virtual {v2, v5, v6, v8}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Ljava/lang/Integer;

    const-class v6, Landroid/content/res/AssetFileDescriptor;

    .line 444
    invoke-virtual {v2, v5, v6, v8}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v6, Landroid/net/Uri;

    .line 448
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Ljava/lang/String;

    const-class v6, Ljava/io/InputStream;

    new-instance v7, Ldef/nu$c;

    invoke-direct {v7}, Ldef/nu$c;-><init>()V

    .line 449
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Landroid/net/Uri;

    const-class v6, Ljava/io/InputStream;

    new-instance v7, Ldef/nu$c;

    invoke-direct {v7}, Ldef/nu$c;-><init>()V

    .line 450
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Ljava/lang/String;

    const-class v6, Ljava/io/InputStream;

    new-instance v7, Ldef/ok$c;

    invoke-direct {v7}, Ldef/ok$c;-><init>()V

    .line 451
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Ljava/lang/String;

    const-class v6, Landroid/os/ParcelFileDescriptor;

    new-instance v7, Ldef/ok$b;

    invoke-direct {v7}, Ldef/ok$b;-><init>()V

    .line 452
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Ljava/lang/String;

    const-class v6, Landroid/content/res/AssetFileDescriptor;

    new-instance v7, Ldef/ok$a;

    invoke-direct {v7}, Ldef/ok$a;-><init>()V

    .line 453
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Landroid/net/Uri;

    const-class v6, Ljava/io/InputStream;

    new-instance v7, Ldef/oq$a;

    invoke-direct {v7}, Ldef/oq$a;-><init>()V

    .line 455
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Landroid/net/Uri;

    const-class v6, Ljava/io/InputStream;

    new-instance v7, Ldef/nq$c;

    .line 456
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v8

    invoke-direct {v7, v8}, Ldef/nq$c;-><init>(Landroid/content/res/AssetManager;)V

    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Landroid/net/Uri;

    const-class v6, Landroid/os/ParcelFileDescriptor;

    new-instance v7, Ldef/nq$b;

    .line 460
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v8

    invoke-direct {v7, v8}, Ldef/nq$b;-><init>(Landroid/content/res/AssetManager;)V

    .line 457
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Landroid/net/Uri;

    const-class v6, Ljava/io/InputStream;

    new-instance v7, Ldef/or$a;

    move-object/from16 v8, p1

    invoke-direct {v7, v8}, Ldef/or$a;-><init>(Landroid/content/Context;)V

    .line 461
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Landroid/net/Uri;

    const-class v6, Ljava/io/InputStream;

    new-instance v7, Ldef/os$a;

    invoke-direct {v7, v8}, Ldef/os$a;-><init>(Landroid/content/Context;)V

    .line 462
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Landroid/net/Uri;

    const-class v6, Ljava/io/InputStream;

    new-instance v7, Ldef/om$d;

    move-object/from16 v9, v18

    invoke-direct {v7, v9}, Ldef/om$d;-><init>(Landroid/content/ContentResolver;)V

    .line 463
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Landroid/net/Uri;

    const-class v6, Landroid/os/ParcelFileDescriptor;

    new-instance v7, Ldef/om$b;

    invoke-direct {v7, v9}, Ldef/om$b;-><init>(Landroid/content/ContentResolver;)V

    .line 467
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Landroid/net/Uri;

    const-class v6, Landroid/content/res/AssetFileDescriptor;

    new-instance v7, Ldef/om$a;

    invoke-direct {v7, v9}, Ldef/om$a;-><init>(Landroid/content/ContentResolver;)V

    .line 471
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Landroid/net/Uri;

    const-class v6, Ljava/io/InputStream;

    new-instance v7, Ldef/on$a;

    invoke-direct {v7}, Ldef/on$a;-><init>()V

    .line 475
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Ljava/net/URL;

    const-class v6, Ljava/io/InputStream;

    new-instance v7, Ldef/ot$a;

    invoke-direct {v7}, Ldef/ot$a;-><init>()V

    .line 476
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Landroid/net/Uri;

    const-class v6, Ljava/io/File;

    new-instance v7, Ldef/oa$a;

    invoke-direct {v7, v8}, Ldef/oa$a;-><init>(Landroid/content/Context;)V

    .line 477
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Ldef/nw;

    const-class v6, Ljava/io/InputStream;

    new-instance v7, Ldef/op$a;

    invoke-direct {v7}, Ldef/op$a;-><init>()V

    .line 478
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, [B

    const-class v6, Ljava/nio/ByteBuffer;

    new-instance v7, Ldef/nr$a;

    invoke-direct {v7}, Ldef/nr$a;-><init>()V

    .line 479
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, [B

    const-class v6, Ljava/io/InputStream;

    new-instance v7, Ldef/nr$d;

    invoke-direct {v7}, Ldef/nr$d;-><init>()V

    .line 480
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Landroid/net/Uri;

    const-class v6, Landroid/net/Uri;

    .line 481
    invoke-static {}, Ldef/ol$a;->zb()Ldef/ol$a;

    move-result-object v7

    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Landroid/graphics/drawable/Drawable;

    const-class v6, Landroid/graphics/drawable/Drawable;

    .line 482
    invoke-static {}, Ldef/ol$a;->zb()Ldef/ol$a;

    move-result-object v7

    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/oe;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Landroid/graphics/drawable/Drawable;

    const-class v6, Landroid/graphics/drawable/Drawable;

    new-instance v7, Ldef/pd;

    invoke-direct {v7}, Ldef/pd;-><init>()V

    .line 483
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/h;)Lcom/bumptech/glide/j;

    move-result-object v2

    const-class v5, Landroid/graphics/Bitmap;

    const-class v6, Landroid/graphics/drawable/BitmapDrawable;

    new-instance v7, Ldef/pr;

    invoke-direct {v7, v1}, Ldef/pr;-><init>(Landroid/content/res/Resources;)V

    .line 485
    invoke-virtual {v2, v5, v6, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/pu;)Lcom/bumptech/glide/j;

    move-result-object v1

    const-class v2, Landroid/graphics/Bitmap;

    const-class v5, [B

    move-object/from16 v6, v16

    .line 489
    invoke-virtual {v1, v2, v5, v6}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/pu;)Lcom/bumptech/glide/j;

    move-result-object v1

    const-class v2, Landroid/graphics/drawable/Drawable;

    const-class v5, [B

    new-instance v7, Ldef/ps;

    move-object/from16 v9, v17

    invoke-direct {v7, v3, v6, v9}, Ldef/ps;-><init>(Ldef/ml;Ldef/pu;Ldef/pu;)V

    .line 490
    invoke-virtual {v1, v2, v5, v7}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/pu;)Lcom/bumptech/glide/j;

    move-result-object v1

    const-class v2, Ldef/pi;

    const-class v3, [B

    .line 495
    invoke-virtual {v1, v2, v3, v9}, Lcom/bumptech/glide/j;->a(Ljava/lang/Class;Ljava/lang/Class;Ldef/pu;)Lcom/bumptech/glide/j;

    .line 497
    new-instance v5, Ldef/qr;

    invoke-direct {v5}, Ldef/qr;-><init>()V

    .line 498
    new-instance v10, Lcom/bumptech/glide/f;

    iget-object v6, v0, Lcom/bumptech/glide/d;->aus:Lcom/bumptech/glide/j;

    move-object v1, v10

    move-object/from16 v2, p1

    move-object/from16 v3, p5

    move-object v4, v6

    move-object/from16 v6, p9

    move-object/from16 v7, p10

    move-object/from16 v8, p2

    move/from16 v9, p8

    invoke-direct/range {v1 .. v9}, Lcom/bumptech/glide/f;-><init>(Landroid/content/Context;Ldef/mi;Lcom/bumptech/glide/j;Ldef/qr;Lcom/bumptech/glide/request/g;Ljava/util/Map;Lcom/bumptech/glide/load/engine/i;I)V

    iput-object v10, v0, Lcom/bumptech/glide/d;->aur:Lcom/bumptech/glide/f;

    return-void
.end method

.method public static W(Landroid/view/View;)Lcom/bumptech/glide/l;
    .locals 1
    .param p0    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 783
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/d;->bc(Landroid/content/Context;)Lcom/bumptech/glide/manager/k;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/manager/k;->Y(Landroid/view/View;)Lcom/bumptech/glide/l;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/app/Fragment;)Lcom/bumptech/glide/l;
    .locals 1
    .param p0    # Landroid/app/Fragment;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 753
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/d;->bc(Landroid/content/Context;)Lcom/bumptech/glide/manager/k;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/manager/k;->d(Landroid/app/Fragment;)Lcom/bumptech/glide/l;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/support/v4/app/Fragment;)Lcom/bumptech/glide/l;
    .locals 1
    .param p0    # Landroid/support/v4/app/Fragment;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 736
    invoke-virtual {p0}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/d;->bc(Landroid/content/Context;)Lcom/bumptech/glide/manager/k;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/manager/k;->b(Landroid/support/v4/app/Fragment;)Lcom/bumptech/glide/l;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/support/v4/app/FragmentActivity;)Lcom/bumptech/glide/l;
    .locals 1
    .param p0    # Landroid/support/v4/app/FragmentActivity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 723
    invoke-static {p0}, Lcom/bumptech/glide/d;->bc(Landroid/content/Context;)Lcom/bumptech/glide/manager/k;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/manager/k;->b(Landroid/support/v4/app/FragmentActivity;)Lcom/bumptech/glide/l;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized a(Landroid/content/Context;Lcom/bumptech/glide/e;)V
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/bumptech/glide/e;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/VisibleForTesting;
    .end annotation

    const-class v0, Lcom/bumptech/glide/d;

    monitor-enter v0

    .line 201
    :try_start_0
    sget-object v1, Lcom/bumptech/glide/d;->aul:Lcom/bumptech/glide/d;

    if-eqz v1, :cond_0

    .line 202
    invoke-static {}, Lcom/bumptech/glide/d;->tearDown()V

    .line 204
    :cond_0
    invoke-static {p0, p1}, Lcom/bumptech/glide/d;->b(Landroid/content/Context;Lcom/bumptech/glide/e;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 205
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    .line 200
    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized a(Lcom/bumptech/glide/d;)V
    .locals 2
    .annotation build Landroid/support/annotation/VisibleForTesting;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-class v0, Lcom/bumptech/glide/d;

    monitor-enter v0

    .line 193
    :try_start_0
    sget-object v1, Lcom/bumptech/glide/d;->aul:Lcom/bumptech/glide/d;

    if-eqz v1, :cond_0

    .line 194
    invoke-static {}, Lcom/bumptech/glide/d;->tearDown()V

    .line 196
    :cond_0
    sput-object p0, Lcom/bumptech/glide/d;->aul:Lcom/bumptech/glide/d;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 197
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    .line 192
    monitor-exit v0

    throw p0
.end method

.method public static aY(Landroid/content/Context;)Ljava/io/File;
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    const-string v0, "image_manager_disk_cache"

    .line 126
    invoke-static {p0, v0}, Lcom/bumptech/glide/d;->r(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static aZ(Landroid/content/Context;)Lcom/bumptech/glide/d;
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 161
    sget-object v0, Lcom/bumptech/glide/d;->aul:Lcom/bumptech/glide/d;

    if-nez v0, :cond_1

    .line 162
    const-class v0, Lcom/bumptech/glide/d;

    monitor-enter v0

    .line 163
    :try_start_0
    sget-object v1, Lcom/bumptech/glide/d;->aul:Lcom/bumptech/glide/d;

    if-nez v1, :cond_0

    .line 164
    invoke-static {p0}, Lcom/bumptech/glide/d;->ba(Landroid/content/Context;)V

    .line 166
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 169
    :cond_1
    :goto_0
    sget-object p0, Lcom/bumptech/glide/d;->aul:Lcom/bumptech/glide/d;

    return-object p0
.end method

.method private static b(Landroid/content/Context;Lcom/bumptech/glide/e;)V
    .locals 9
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Lcom/bumptech/glide/e;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 224
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 225
    invoke-static {}, Lcom/bumptech/glide/d;->vG()Lcom/bumptech/glide/b;

    move-result-object v0

    .line 226
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    if-eqz v0, :cond_0

    .line 227
    invoke-virtual {v0}, Lcom/bumptech/glide/b;->zZ()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 228
    :cond_0
    new-instance v1, Ldef/qb;

    invoke-direct {v1, p0}, Ldef/qb;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Ldef/qb;->Aa()Ljava/util/List;

    move-result-object v1

    :cond_1
    const/4 v2, 0x3

    if-eqz v0, :cond_4

    .line 232
    invoke-virtual {v0}, Lcom/bumptech/glide/b;->vD()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    .line 234
    invoke-virtual {v0}, Lcom/bumptech/glide/b;->vD()Ljava/util/Set;

    move-result-object v3

    .line 235
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 236
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 237
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldef/pz;

    .line 238
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_0

    :cond_2
    const-string v6, "Glide"

    .line 241
    invoke-static {v6, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v6, "Glide"

    .line 242
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "AppGlideModule excludes manifest GlideModule: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    :cond_3
    invoke-interface {v4}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_4
    const-string v3, "Glide"

    .line 248
    invoke-static {v3, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 249
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/pz;

    const-string v4, "Glide"

    .line 250
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Discovered GlideModule from manifest: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_5
    if-eqz v0, :cond_6

    .line 256
    invoke-virtual {v0}, Lcom/bumptech/glide/b;->vE()Lcom/bumptech/glide/manager/k$a;

    move-result-object v2

    goto :goto_2

    :cond_6
    const/4 v2, 0x0

    .line 257
    :goto_2
    invoke-virtual {p1, v2}, Lcom/bumptech/glide/e;->a(Lcom/bumptech/glide/manager/k$a;)V

    .line 258
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/pz;

    .line 259
    invoke-interface {v3, p0, p1}, Ldef/pz;->c(Landroid/content/Context;Lcom/bumptech/glide/e;)V

    goto :goto_3

    :cond_7
    if-eqz v0, :cond_8

    .line 262
    invoke-virtual {v0, p0, p1}, Lcom/bumptech/glide/b;->c(Landroid/content/Context;Lcom/bumptech/glide/e;)V

    .line 264
    :cond_8
    invoke-virtual {p1, p0}, Lcom/bumptech/glide/e;->be(Landroid/content/Context;)Lcom/bumptech/glide/d;

    move-result-object p1

    .line 265
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/pz;

    .line 266
    iget-object v3, p1, Lcom/bumptech/glide/d;->aus:Lcom/bumptech/glide/j;

    invoke-interface {v2, p0, p1, v3}, Ldef/pz;->a(Landroid/content/Context;Lcom/bumptech/glide/d;Lcom/bumptech/glide/j;)V

    goto :goto_4

    :cond_9
    if-eqz v0, :cond_a

    .line 269
    iget-object v1, p1, Lcom/bumptech/glide/d;->aus:Lcom/bumptech/glide/j;

    invoke-virtual {v0, p0, p1, v1}, Lcom/bumptech/glide/b;->a(Landroid/content/Context;Lcom/bumptech/glide/d;Lcom/bumptech/glide/j;)V

    .line 271
    :cond_a
    invoke-virtual {p0, p1}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 272
    sput-object p1, Lcom/bumptech/glide/d;->aul:Lcom/bumptech/glide/d;

    return-void
.end method

.method private static ba(Landroid/content/Context;)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 175
    sget-boolean v0, Lcom/bumptech/glide/d;->aum:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 179
    sput-boolean v0, Lcom/bumptech/glide/d;->aum:Z

    .line 180
    invoke-static {p0}, Lcom/bumptech/glide/d;->bb(Landroid/content/Context;)V

    const/4 p0, 0x0

    .line 181
    sput-boolean p0, Lcom/bumptech/glide/d;->aum:Z

    return-void

    .line 176
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "You cannot call Glide.get() in registerComponents(), use the provided Glide instance instead"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static bb(Landroid/content/Context;)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 219
    new-instance v0, Lcom/bumptech/glide/e;

    invoke-direct {v0}, Lcom/bumptech/glide/e;-><init>()V

    invoke-static {p0, v0}, Lcom/bumptech/glide/d;->b(Landroid/content/Context;Lcom/bumptech/glide/e;)V

    return-void
.end method

.method private static bc(Landroid/content/Context;)Lcom/bumptech/glide/manager/k;
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    const-string v0, "You cannot start a load on a not yet attached View or a Fragment where getActivity() returns null (which usually occurs when getActivity() is called before the Fragment is attached or after the Fragment is destroyed)."

    .line 666
    invoke-static {p0, v0}, Ldef/rx;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 671
    invoke-static {p0}, Lcom/bumptech/glide/d;->aZ(Landroid/content/Context;)Lcom/bumptech/glide/d;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bumptech/glide/d;->vN()Lcom/bumptech/glide/manager/k;

    move-result-object p0

    return-object p0
.end method

.method public static bd(Landroid/content/Context;)Lcom/bumptech/glide/l;
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 698
    invoke-static {p0}, Lcom/bumptech/glide/d;->bc(Landroid/content/Context;)Lcom/bumptech/glide/manager/k;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/manager/k;->bh(Landroid/content/Context;)Lcom/bumptech/glide/l;

    move-result-object p0

    return-object p0
.end method

.method private static c(Ljava/lang/Exception;)V
    .locals 2

    .line 305
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "GeneratedAppGlideModuleImpl is implemented incorrectly. If you\'ve manually implemented this class, remove your implementation. The Annotation processor will generate a correct implementation."

    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static e(Landroid/app/Activity;)Lcom/bumptech/glide/l;
    .locals 1
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 710
    invoke-static {p0}, Lcom/bumptech/glide/d;->bc(Landroid/content/Context;)Lcom/bumptech/glide/manager/k;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/manager/k;->g(Landroid/app/Activity;)Lcom/bumptech/glide/l;

    move-result-object p0

    return-object p0
.end method

.method public static r(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 139
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 141
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 142
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_1

    :cond_0
    return-object v0

    :cond_1
    return-object v1

    :cond_2
    const-string p0, "Glide"

    const/4 p1, 0x6

    .line 148
    invoke-static {p0, p1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "Glide"

    const-string p1, "default disk cache dir is null"

    .line 149
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-object v0
.end method

.method public static declared-synchronized tearDown()V
    .locals 3
    .annotation build Landroid/support/annotation/VisibleForTesting;
    .end annotation

    const-class v0, Lcom/bumptech/glide/d;

    monitor-enter v0

    .line 209
    :try_start_0
    sget-object v1, Lcom/bumptech/glide/d;->aul:Lcom/bumptech/glide/d;

    if-eqz v1, :cond_0

    .line 210
    sget-object v1, Lcom/bumptech/glide/d;->aul:Lcom/bumptech/glide/d;

    invoke-virtual {v1}, Lcom/bumptech/glide/d;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 211
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Lcom/bumptech/glide/d;->aul:Lcom/bumptech/glide/d;

    .line 212
    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 213
    sget-object v1, Lcom/bumptech/glide/d;->aul:Lcom/bumptech/glide/d;

    iget-object v1, v1, Lcom/bumptech/glide/d;->aun:Lcom/bumptech/glide/load/engine/i;

    invoke-virtual {v1}, Lcom/bumptech/glide/load/engine/i;->shutdown()V

    :cond_0
    const/4 v1, 0x0

    .line 215
    sput-object v1, Lcom/bumptech/glide/d;->aul:Lcom/bumptech/glide/d;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 216
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    .line 208
    monitor-exit v0

    throw v1
.end method

.method private static vG()Lcom/bumptech/glide/b;
    .locals 3
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    :try_start_0
    const-string v0, "com.bumptech.glide.GeneratedAppGlideModuleImpl"

    .line 282
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    .line 283
    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/b;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 299
    invoke-static {v0}, Lcom/bumptech/glide/d;->c(Ljava/lang/Exception;)V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 297
    invoke-static {v0}, Lcom/bumptech/glide/d;->c(Ljava/lang/Exception;)V

    goto :goto_0

    :catch_2
    move-exception v0

    .line 295
    invoke-static {v0}, Lcom/bumptech/glide/d;->c(Ljava/lang/Exception;)V

    goto :goto_0

    :catch_3
    move-exception v0

    .line 293
    invoke-static {v0}, Lcom/bumptech/glide/d;->c(Ljava/lang/Exception;)V

    goto :goto_0

    :catch_4
    nop

    const-string v0, "Glide"

    const/4 v1, 0x5

    .line 285
    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Glide"

    const-string v1, "Failed to find GeneratedAppGlideModule. You should include an annotationProcessor compile dependency on com.github.bumptech.glide:compiler in your application and a @GlideModule annotated AppGlideModule implementation or LibraryGlideModules will be silently ignored"

    .line 286
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return-object v0
.end method


# virtual methods
.method public a(Lcom/bumptech/glide/MemoryCategory;)Lcom/bumptech/glide/MemoryCategory;
    .locals 2
    .param p1    # Lcom/bumptech/glide/MemoryCategory;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 653
    invoke-static {}, Ldef/rz;->BF()V

    .line 655
    iget-object v0, p0, Lcom/bumptech/glide/d;->aup:Ldef/ng;

    invoke-virtual {p1}, Lcom/bumptech/glide/MemoryCategory;->getMultiplier()F

    move-result v1

    invoke-interface {v0, v1}, Ldef/ng;->ac(F)V

    .line 656
    iget-object v0, p0, Lcom/bumptech/glide/d;->auo:Ldef/ml;

    invoke-virtual {p1}, Lcom/bumptech/glide/MemoryCategory;->getMultiplier()F

    move-result v1

    invoke-interface {v0, v1}, Ldef/ml;->ac(F)V

    .line 657
    iget-object v0, p0, Lcom/bumptech/glide/d;->aux:Lcom/bumptech/glide/MemoryCategory;

    .line 658
    iput-object p1, p0, Lcom/bumptech/glide/d;->aux:Lcom/bumptech/glide/MemoryCategory;

    return-object v0
.end method

.method a(Lcom/bumptech/glide/l;)V
    .locals 2

    .line 804
    iget-object v0, p0, Lcom/bumptech/glide/d;->auw:Ljava/util/List;

    monitor-enter v0

    .line 805
    :try_start_0
    iget-object v1, p0, Lcom/bumptech/glide/d;->auw:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 808
    iget-object v1, p0, Lcom/bumptech/glide/d;->auw:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 809
    monitor-exit v0

    return-void

    .line 806
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot register already registered manager"

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    .line 809
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public varargs a([Ldef/np$a;)V
    .locals 1
    .param p1    # [Ldef/np$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 583
    iget-object v0, p0, Lcom/bumptech/glide/d;->auq:Ldef/nn;

    invoke-virtual {v0, p1}, Ldef/nn;->b([Ldef/np$a;)V

    return-void
.end method

.method a(Ldef/qw;)Z
    .locals 3
    .param p1    # Ldef/qw;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/qw<",
            "*>;)Z"
        }
    .end annotation

    .line 792
    iget-object v0, p0, Lcom/bumptech/glide/d;->auw:Ljava/util/List;

    monitor-enter v0

    .line 793
    :try_start_0
    iget-object v1, p0, Lcom/bumptech/glide/d;->auw:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bumptech/glide/l;

    .line 794
    invoke-virtual {v2, p1}, Lcom/bumptech/glide/l;->f(Ldef/qw;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x1

    .line 795
    monitor-exit v0

    return p1

    .line 798
    :cond_1
    monitor-exit v0

    const/4 p1, 0x0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method b(Lcom/bumptech/glide/l;)V
    .locals 2

    .line 813
    iget-object v0, p0, Lcom/bumptech/glide/d;->auw:Ljava/util/List;

    monitor-enter v0

    .line 814
    :try_start_0
    iget-object v1, p0, Lcom/bumptech/glide/d;->auw:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 817
    iget-object v1, p0, Lcom/bumptech/glide/d;->auw:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 818
    monitor-exit v0

    return-void

    .line 815
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot unregister not yet registered manager"

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    .line 818
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public cg(I)V
    .locals 1

    .line 608
    invoke-static {}, Ldef/rz;->BF()V

    .line 610
    iget-object v0, p0, Lcom/bumptech/glide/d;->aup:Ldef/ng;

    invoke-interface {v0, p1}, Ldef/ng;->cg(I)V

    .line 611
    iget-object v0, p0, Lcom/bumptech/glide/d;->auo:Ldef/ml;

    invoke-interface {v0, p1}, Ldef/ml;->cg(I)V

    .line 612
    iget-object v0, p0, Lcom/bumptech/glide/d;->aut:Ldef/mi;

    invoke-interface {v0, p1}, Ldef/mi;->cg(I)V

    return-void
.end method

.method public getContext()Landroid/content/Context;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 544
    iget-object v0, p0, Lcom/bumptech/glide/d;->aur:Lcom/bumptech/glide/f;

    invoke-virtual {v0}, Lcom/bumptech/glide/f;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    return-void
.end method

.method public onLowMemory()V
    .locals 0

    .line 833
    invoke-virtual {p0}, Lcom/bumptech/glide/d;->vL()V

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 0

    .line 823
    invoke-virtual {p0, p1}, Lcom/bumptech/glide/d;->cg(I)V

    return-void
.end method

.method public vH()Ldef/ml;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 531
    iget-object v0, p0, Lcom/bumptech/glide/d;->auo:Ldef/ml;

    return-object v0
.end method

.method public vI()Ldef/mi;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 536
    iget-object v0, p0, Lcom/bumptech/glide/d;->aut:Ldef/mi;

    return-object v0
.end method

.method vJ()Lcom/bumptech/glide/manager/d;
    .locals 1

    .line 548
    iget-object v0, p0, Lcom/bumptech/glide/d;->auv:Lcom/bumptech/glide/manager/d;

    return-object v0
.end method

.method vK()Lcom/bumptech/glide/f;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 553
    iget-object v0, p0, Lcom/bumptech/glide/d;->aur:Lcom/bumptech/glide/f;

    return-object v0
.end method

.method public vL()V
    .locals 1

    .line 594
    invoke-static {}, Ldef/rz;->BF()V

    .line 596
    iget-object v0, p0, Lcom/bumptech/glide/d;->aup:Ldef/ng;

    invoke-interface {v0}, Ldef/ng;->vL()V

    .line 597
    iget-object v0, p0, Lcom/bumptech/glide/d;->auo:Ldef/ml;

    invoke-interface {v0}, Ldef/ml;->vL()V

    .line 598
    iget-object v0, p0, Lcom/bumptech/glide/d;->aut:Ldef/mi;

    invoke-interface {v0}, Ldef/mi;->vL()V

    return-void
.end method

.method public vM()V
    .locals 1

    .line 625
    invoke-static {}, Ldef/rz;->BG()V

    .line 626
    iget-object v0, p0, Lcom/bumptech/glide/d;->aun:Lcom/bumptech/glide/load/engine/i;

    invoke-virtual {v0}, Lcom/bumptech/glide/load/engine/i;->vM()V

    return-void
.end method

.method public vN()Lcom/bumptech/glide/manager/k;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 634
    iget-object v0, p0, Lcom/bumptech/glide/d;->auu:Lcom/bumptech/glide/manager/k;

    return-object v0
.end method

.method public vO()Lcom/bumptech/glide/j;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 788
    iget-object v0, p0, Lcom/bumptech/glide/d;->aus:Lcom/bumptech/glide/j;

    return-object v0
.end method
