.class public Lcom/bumptech/glide/request/g;
.super Ljava/lang/Object;
.source "RequestOptions.java"

# interfaces
.implements Ljava/lang/Cloneable;


# static fields
.field private static final UNSET:I = -0x1

.field private static final aHI:I = 0x2

.field private static final aHJ:I = 0x4

.field private static final aHK:I = 0x8

.field private static final aHL:I = 0x10

.field private static final aHM:I = 0x20

.field private static final aHN:I = 0x40

.field private static final aHO:I = 0x80

.field private static final aHP:I = 0x100

.field private static final aHQ:I = 0x200

.field private static final aHR:I = 0x400

.field private static final aHS:I = 0x800

.field private static final aHT:I = 0x1000

.field private static final aHU:I = 0x2000

.field private static final aHV:I = 0x4000

.field private static final aHW:I = 0x8000

.field private static final aHX:I = 0x10000

.field private static final aHY:I = 0x20000

.field private static final aHZ:I = 0x40000

.field private static final aIa:I = 0x80000

.field private static final aIb:I = 0x100000

.field private static aIc:Lcom/bumptech/glide/request/g;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private static aId:Lcom/bumptech/glide/request/g;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private static aIe:Lcom/bumptech/glide/request/g;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private static aIf:Lcom/bumptech/glide/request/g;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private static aIg:Lcom/bumptech/glide/request/g;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private static aIh:Lcom/bumptech/glide/request/g;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private static aIi:Lcom/bumptech/glide/request/g;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private static aIj:Lcom/bumptech/glide/request/g;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field


# instance fields
.field private aAH:Z

.field private aAo:Z

.field private aIk:I

.field private aIl:F

.field private aIm:Landroid/graphics/drawable/Drawable;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private aIn:I

.field private aIo:Landroid/graphics/drawable/Drawable;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private aIp:I

.field private aIq:I

.field private aIr:I

.field private aIs:Z

.field private aIt:Landroid/graphics/drawable/Drawable;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private aIu:I

.field private aIv:Landroid/content/res/Resources$Theme;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private aIw:Z

.field private aIx:Z

.field private ayB:Z

.field private ayM:Lcom/bumptech/glide/load/d;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end field

.field private ayO:Lcom/bumptech/glide/load/g;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end field

.field private ayQ:Ljava/lang/Class;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private ayS:Ljava/util/Map;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/bumptech/glide/load/j<",
            "*>;>;"
        }
    .end annotation
.end field

.field private ayV:Lcom/bumptech/glide/Priority;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end field

.field private ayW:Lcom/bumptech/glide/load/engine/h;
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end field

.field private ayX:Z

.field private ayY:Z

.field private azk:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 85
    iput v0, p0, Lcom/bumptech/glide/request/g;->aIl:F

    .line 86
    sget-object v0, Lcom/bumptech/glide/load/engine/h;->azM:Lcom/bumptech/glide/load/engine/h;

    iput-object v0, p0, Lcom/bumptech/glide/request/g;->ayW:Lcom/bumptech/glide/load/engine/h;

    .line 88
    sget-object v0, Lcom/bumptech/glide/Priority;->NORMAL:Lcom/bumptech/glide/Priority;

    iput-object v0, p0, Lcom/bumptech/glide/request/g;->ayV:Lcom/bumptech/glide/Priority;

    const/4 v0, 0x1

    .line 96
    iput-boolean v0, p0, Lcom/bumptech/glide/request/g;->ayB:Z

    const/4 v1, -0x1

    .line 97
    iput v1, p0, Lcom/bumptech/glide/request/g;->aIq:I

    .line 98
    iput v1, p0, Lcom/bumptech/glide/request/g;->aIr:I

    .line 100
    invoke-static {}, Ldef/rl;->BB()Ldef/rl;

    move-result-object v1

    iput-object v1, p0, Lcom/bumptech/glide/request/g;->ayM:Lcom/bumptech/glide/load/d;

    .line 102
    iput-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIs:Z

    .line 106
    new-instance v1, Lcom/bumptech/glide/load/g;

    invoke-direct {v1}, Lcom/bumptech/glide/load/g;-><init>()V

    iput-object v1, p0, Lcom/bumptech/glide/request/g;->ayO:Lcom/bumptech/glide/load/g;

    .line 108
    new-instance v1, Ldef/rp;

    invoke-direct {v1}, Ldef/rp;-><init>()V

    iput-object v1, p0, Lcom/bumptech/glide/request/g;->ayS:Ljava/util/Map;

    .line 110
    const-class v1, Ljava/lang/Object;

    iput-object v1, p0, Lcom/bumptech/glide/request/g;->ayQ:Ljava/lang/Class;

    .line 118
    iput-boolean v0, p0, Lcom/bumptech/glide/request/g;->ayY:Z

    return-void
.end method

.method private AG()Lcom/bumptech/glide/request/g;
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1545
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aAH:Z

    if-nez v0, :cond_0

    return-object p0

    .line 1546
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "You cannot modify locked RequestOptions, consider clone()"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static Ak()Lcom/bumptech/glide/request/g;
    .locals 1
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 244
    sget-object v0, Lcom/bumptech/glide/request/g;->aIe:Lcom/bumptech/glide/request/g;

    if-nez v0, :cond_0

    .line 245
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    .line 246
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->Ax()Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 247
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AF()Lcom/bumptech/glide/request/g;

    move-result-object v0

    sput-object v0, Lcom/bumptech/glide/request/g;->aIe:Lcom/bumptech/glide/request/g;

    .line 249
    :cond_0
    sget-object v0, Lcom/bumptech/glide/request/g;->aIe:Lcom/bumptech/glide/request/g;

    return-object v0
.end method

.method public static Al()Lcom/bumptech/glide/request/g;
    .locals 1
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 259
    sget-object v0, Lcom/bumptech/glide/request/g;->aIf:Lcom/bumptech/glide/request/g;

    if-nez v0, :cond_0

    .line 260
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    .line 261
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->Az()Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 262
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AF()Lcom/bumptech/glide/request/g;

    move-result-object v0

    sput-object v0, Lcom/bumptech/glide/request/g;->aIf:Lcom/bumptech/glide/request/g;

    .line 264
    :cond_0
    sget-object v0, Lcom/bumptech/glide/request/g;->aIf:Lcom/bumptech/glide/request/g;

    return-object v0
.end method

.method public static Am()Lcom/bumptech/glide/request/g;
    .locals 1
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 274
    sget-object v0, Lcom/bumptech/glide/request/g;->aIg:Lcom/bumptech/glide/request/g;

    if-nez v0, :cond_0

    .line 275
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    .line 276
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->Av()Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 277
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AF()Lcom/bumptech/glide/request/g;

    move-result-object v0

    sput-object v0, Lcom/bumptech/glide/request/g;->aIg:Lcom/bumptech/glide/request/g;

    .line 279
    :cond_0
    sget-object v0, Lcom/bumptech/glide/request/g;->aIg:Lcom/bumptech/glide/request/g;

    return-object v0
.end method

.method public static An()Lcom/bumptech/glide/request/g;
    .locals 1
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 289
    sget-object v0, Lcom/bumptech/glide/request/g;->aIh:Lcom/bumptech/glide/request/g;

    if-nez v0, :cond_0

    .line 290
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    .line 291
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AB()Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 292
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AF()Lcom/bumptech/glide/request/g;

    move-result-object v0

    sput-object v0, Lcom/bumptech/glide/request/g;->aIh:Lcom/bumptech/glide/request/g;

    .line 294
    :cond_0
    sget-object v0, Lcom/bumptech/glide/request/g;->aIh:Lcom/bumptech/glide/request/g;

    return-object v0
.end method

.method public static Ao()Lcom/bumptech/glide/request/g;
    .locals 1
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 314
    sget-object v0, Lcom/bumptech/glide/request/g;->aIi:Lcom/bumptech/glide/request/g;

    if-nez v0, :cond_0

    .line 315
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    .line 316
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AC()Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 317
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AF()Lcom/bumptech/glide/request/g;

    move-result-object v0

    sput-object v0, Lcom/bumptech/glide/request/g;->aIi:Lcom/bumptech/glide/request/g;

    .line 319
    :cond_0
    sget-object v0, Lcom/bumptech/glide/request/g;->aIi:Lcom/bumptech/glide/request/g;

    return-object v0
.end method

.method public static Ap()Lcom/bumptech/glide/request/g;
    .locals 1
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 410
    sget-object v0, Lcom/bumptech/glide/request/g;->aIj:Lcom/bumptech/glide/request/g;

    if-nez v0, :cond_0

    .line 411
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    .line 412
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AD()Lcom/bumptech/glide/request/g;

    move-result-object v0

    .line 413
    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AF()Lcom/bumptech/glide/request/g;

    move-result-object v0

    sput-object v0, Lcom/bumptech/glide/request/g;->aIj:Lcom/bumptech/glide/request/g;

    .line 415
    :cond_0
    sget-object v0, Lcom/bumptech/glide/request/g;->aIj:Lcom/bumptech/glide/request/g;

    return-object v0
.end method

.method public static E(Ljava/lang/Class;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p0    # Ljava/lang/Class;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lcom/bumptech/glide/request/g;"
        }
    .end annotation

    .line 338
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/request/g;->F(Ljava/lang/Class;)Lcom/bumptech/glide/request/g;

    move-result-object p0

    return-object p0
.end method

.method public static Z(J)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p0    # J
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 358
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    invoke-virtual {v0, p0, p1}, Lcom/bumptech/glide/request/g;->aa(J)Lcom/bumptech/glide/request/g;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/graphics/Bitmap$CompressFormat;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p0    # Landroid/graphics/Bitmap$CompressFormat;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 399
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/request/g;->b(Landroid/graphics/Bitmap$CompressFormat;)Lcom/bumptech/glide/request/g;

    move-result-object p0

    return-object p0
.end method

.method public static a(Lcom/bumptech/glide/load/DecodeFormat;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p0    # Lcom/bumptech/glide/load/DecodeFormat;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 348
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/DecodeFormat;)Lcom/bumptech/glide/request/g;

    move-result-object p0

    return-object p0
.end method

.method public static a(Lcom/bumptech/glide/load/engine/h;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p0    # Lcom/bumptech/glide/load/engine/h;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 138
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/engine/h;)Lcom/bumptech/glide/request/g;

    move-result-object p0

    return-object p0
.end method

.method public static a(Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p0    # Lcom/bumptech/glide/load/j;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/j<",
            "Landroid/graphics/Bitmap;",
            ">;)",
            "Lcom/bumptech/glide/request/g;"
        }
    .end annotation

    .line 304
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;

    move-result-object p0

    return-object p0
.end method

.method private a(Lcom/bumptech/glide/load/j;Z)Lcom/bumptech/glide/request/g;
    .locals 2
    .param p1    # Lcom/bumptech/glide/load/j;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/j<",
            "Landroid/graphics/Bitmap;",
            ">;Z)",
            "Lcom/bumptech/glide/request/g;"
        }
    .end annotation

    .line 1233
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 1234
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-direct {v0, p1, p2}, Lcom/bumptech/glide/request/g;->a(Lcom/bumptech/glide/load/j;Z)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 1237
    :cond_0
    new-instance v0, Lcom/bumptech/glide/load/resource/bitmap/p;

    invoke-direct {v0, p1, p2}, Lcom/bumptech/glide/load/resource/bitmap/p;-><init>(Lcom/bumptech/glide/load/j;Z)V

    .line 1239
    const-class v1, Landroid/graphics/Bitmap;

    invoke-direct {p0, v1, p1, p2}, Lcom/bumptech/glide/request/g;->a(Ljava/lang/Class;Lcom/bumptech/glide/load/j;Z)Lcom/bumptech/glide/request/g;

    .line 1240
    const-class v1, Landroid/graphics/drawable/Drawable;

    invoke-direct {p0, v1, v0, p2}, Lcom/bumptech/glide/request/g;->a(Ljava/lang/Class;Lcom/bumptech/glide/load/j;Z)Lcom/bumptech/glide/request/g;

    .line 1245
    const-class v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Lcom/bumptech/glide/load/resource/bitmap/p;->zk()Lcom/bumptech/glide/load/j;

    move-result-object v0

    invoke-direct {p0, v1, v0, p2}, Lcom/bumptech/glide/request/g;->a(Ljava/lang/Class;Lcom/bumptech/glide/load/j;Z)Lcom/bumptech/glide/request/g;

    .line 1246
    const-class v0, Ldef/pi;

    new-instance v1, Ldef/pl;

    invoke-direct {v1, p1}, Ldef/pl;-><init>(Lcom/bumptech/glide/load/j;)V

    invoke-direct {p0, v0, v1, p2}, Lcom/bumptech/glide/request/g;->a(Ljava/lang/Class;Lcom/bumptech/glide/load/j;Z)Lcom/bumptech/glide/request/g;

    .line 1247
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public static a(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p0    # Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 368
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;)Lcom/bumptech/glide/request/g;

    move-result-object p0

    return-object p0
.end method

.method private a(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/j;Z)Lcom/bumptech/glide/request/g;
    .locals 0
    .param p1    # Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/load/j;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;",
            "Lcom/bumptech/glide/load/j<",
            "Landroid/graphics/Bitmap;",
            ">;Z)",
            "Lcom/bumptech/glide/request/g;"
        }
    .end annotation

    if-eqz p3, :cond_0

    .line 1163
    invoke-virtual {p0, p1, p2}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/bumptech/glide/request/g;->a(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    :goto_0
    const/4 p2, 0x1

    .line 1164
    iput-boolean p2, p1, Lcom/bumptech/glide/request/g;->ayY:Z

    return-object p1
.end method

.method private a(Ljava/lang/Class;Lcom/bumptech/glide/load/j;Z)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # Ljava/lang/Class;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/load/j;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Lcom/bumptech/glide/load/j<",
            "TT;>;Z)",
            "Lcom/bumptech/glide/request/g;"
        }
    .end annotation

    .line 1279
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 1280
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-direct {v0, p1, p2, p3}, Lcom/bumptech/glide/request/g;->a(Ljava/lang/Class;Lcom/bumptech/glide/load/j;Z)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 1283
    :cond_0
    invoke-static {p1}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1284
    invoke-static {p2}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1285
    iget-object v0, p0, Lcom/bumptech/glide/request/g;->ayS:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1286
    iget p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    or-int/lit16 p1, p1, 0x800

    iput p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    const/4 p1, 0x1

    .line 1287
    iput-boolean p1, p0, Lcom/bumptech/glide/request/g;->aIs:Z

    .line 1288
    iget p2, p0, Lcom/bumptech/glide/request/g;->aIk:I

    const/high16 v0, 0x10000

    or-int/2addr p2, v0

    iput p2, p0, Lcom/bumptech/glide/request/g;->aIk:I

    const/4 p2, 0x0

    .line 1291
    iput-boolean p2, p0, Lcom/bumptech/glide/request/g;->ayY:Z

    if-eqz p3, :cond_1

    .line 1293
    iget p2, p0, Lcom/bumptech/glide/request/g;->aIk:I

    const/high16 p3, 0x20000

    or-int/2addr p2, p3

    iput p2, p0, Lcom/bumptech/glide/request/g;->aIk:I

    .line 1294
    iput-boolean p1, p0, Lcom/bumptech/glide/request/g;->ayX:Z

    .line 1296
    :cond_1
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public static ah(F)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p0    # F
        .annotation build Landroid/support/annotation/FloatRange;
            from = 0.0
            to = 1.0
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 129
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/request/g;->ai(F)Lcom/bumptech/glide/request/g;

    move-result-object p0

    return-object p0
.end method

.method public static as(II)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p0    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
        .end annotation
    .end param
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 215
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    invoke-virtual {v0, p0, p1}, Lcom/bumptech/glide/request/g;->au(II)Lcom/bumptech/glide/request/g;

    move-result-object p0

    return-object p0
.end method

.method private static at(II)Z
    .locals 0

    and-int/2addr p0, p1

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static b(Lcom/bumptech/glide/Priority;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p0    # Lcom/bumptech/glide/Priority;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 148
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/request/g;->c(Lcom/bumptech/glide/Priority;)Lcom/bumptech/glide/request/g;

    move-result-object p0

    return-object p0
.end method

.method public static b(Lcom/bumptech/glide/load/f;Ljava/lang/Object;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p0    # Lcom/bumptech/glide/load/f;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/bumptech/glide/load/f<",
            "TT;>;TT;)",
            "Lcom/bumptech/glide/request/g;"
        }
    .end annotation

    .line 329
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    invoke-virtual {v0, p0, p1}, Lcom/bumptech/glide/request/g;->c(Lcom/bumptech/glide/load/f;Ljava/lang/Object;)Lcom/bumptech/glide/request/g;

    move-result-object p0

    return-object p0
.end method

.method public static bj(Z)Lcom/bumptech/glide/request/g;
    .locals 1
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    if-eqz p0, :cond_1

    .line 194
    sget-object p0, Lcom/bumptech/glide/request/g;->aIc:Lcom/bumptech/glide/request/g;

    if-nez p0, :cond_0

    .line 195
    new-instance p0, Lcom/bumptech/glide/request/g;

    invoke-direct {p0}, Lcom/bumptech/glide/request/g;-><init>()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/bumptech/glide/request/g;->bn(Z)Lcom/bumptech/glide/request/g;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->AF()Lcom/bumptech/glide/request/g;

    move-result-object p0

    sput-object p0, Lcom/bumptech/glide/request/g;->aIc:Lcom/bumptech/glide/request/g;

    .line 197
    :cond_0
    sget-object p0, Lcom/bumptech/glide/request/g;->aIc:Lcom/bumptech/glide/request/g;

    return-object p0

    .line 199
    :cond_1
    sget-object p0, Lcom/bumptech/glide/request/g;->aId:Lcom/bumptech/glide/request/g;

    if-nez p0, :cond_2

    .line 200
    new-instance p0, Lcom/bumptech/glide/request/g;

    invoke-direct {p0}, Lcom/bumptech/glide/request/g;-><init>()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/bumptech/glide/request/g;->bn(Z)Lcom/bumptech/glide/request/g;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->AF()Lcom/bumptech/glide/request/g;

    move-result-object p0

    sput-object p0, Lcom/bumptech/glide/request/g;->aId:Lcom/bumptech/glide/request/g;

    .line 202
    :cond_2
    sget-object p0, Lcom/bumptech/glide/request/g;->aId:Lcom/bumptech/glide/request/g;

    return-object p0
.end method

.method private c(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/load/j;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;",
            "Lcom/bumptech/glide/load/j<",
            "Landroid/graphics/Bitmap;",
            ">;)",
            "Lcom/bumptech/glide/request/g;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 1148
    invoke-direct {p0, p1, p2, v0}, Lcom/bumptech/glide/request/g;->a(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/j;Z)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public static cN(I)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p0    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 166
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/request/g;->cS(I)Lcom/bumptech/glide/request/g;

    move-result-object p0

    return-object p0
.end method

.method public static cO(I)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p0    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 184
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/request/g;->cU(I)Lcom/bumptech/glide/request/g;

    move-result-object p0

    return-object p0
.end method

.method public static cP(I)Lcom/bumptech/glide/request/g;
    .locals 0
    .param p0    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 226
    invoke-static {p0, p0}, Lcom/bumptech/glide/request/g;->as(II)Lcom/bumptech/glide/request/g;

    move-result-object p0

    return-object p0
.end method

.method public static cQ(I)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p0    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 377
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/request/g;->cX(I)Lcom/bumptech/glide/request/g;

    move-result-object p0

    return-object p0
.end method

.method public static cR(I)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p0    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
            to = 0x64L
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 388
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/request/g;->cW(I)Lcom/bumptech/glide/request/g;

    move-result-object p0

    return-object p0
.end method

.method private d(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/load/j;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;",
            "Lcom/bumptech/glide/load/j<",
            "Landroid/graphics/Bitmap;",
            ">;)",
            "Lcom/bumptech/glide/request/g;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1154
    invoke-direct {p0, p1, p2, v0}, Lcom/bumptech/glide/request/g;->a(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/j;Z)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method private isSet(I)Z
    .locals 1

    .line 1666
    iget v0, p0, Lcom/bumptech/glide/request/g;->aIk:I

    invoke-static {v0, p1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result p1

    return p1
.end method

.method public static j(Lcom/bumptech/glide/load/d;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p0    # Lcom/bumptech/glide/load/d;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 235
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/request/g;->k(Lcom/bumptech/glide/load/d;)Lcom/bumptech/glide/request/g;

    move-result-object p0

    return-object p0
.end method

.method public static l(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p0    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 157
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/request/g;->n(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/g;

    move-result-object p0

    return-object p0
.end method

.method public static m(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p0    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 175
    new-instance v0, Lcom/bumptech/glide/request/g;

    invoke-direct {v0}, Lcom/bumptech/glide/request/g;-><init>()V

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/request/g;->p(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/g;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public AA()Lcom/bumptech/glide/request/g;
    .locals 2
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1098
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;->aEW:Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;

    new-instance v1, Lcom/bumptech/glide/load/resource/bitmap/l;

    invoke-direct {v1}, Lcom/bumptech/glide/load/resource/bitmap/l;-><init>()V

    invoke-virtual {p0, v0, v1}, Lcom/bumptech/glide/request/g;->a(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    return-object v0
.end method

.method public AB()Lcom/bumptech/glide/request/g;
    .locals 2
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1113
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;->aEZ:Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;

    new-instance v1, Lcom/bumptech/glide/load/resource/bitmap/l;

    invoke-direct {v1}, Lcom/bumptech/glide/load/resource/bitmap/l;-><init>()V

    invoke-virtual {p0, v0, v1}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    return-object v0
.end method

.method public AC()Lcom/bumptech/glide/request/g;
    .locals 3
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1326
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 1327
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bumptech/glide/request/g;->AC()Lcom/bumptech/glide/request/g;

    move-result-object v0

    return-object v0

    .line 1330
    :cond_0
    iget-object v0, p0, Lcom/bumptech/glide/request/g;->ayS:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1331
    iget v0, p0, Lcom/bumptech/glide/request/g;->aIk:I

    and-int/lit16 v0, v0, -0x801

    iput v0, p0, Lcom/bumptech/glide/request/g;->aIk:I

    const/4 v0, 0x0

    .line 1332
    iput-boolean v0, p0, Lcom/bumptech/glide/request/g;->ayX:Z

    .line 1333
    iget v1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    const v2, -0x20001

    and-int/2addr v1, v2

    iput v1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    .line 1334
    iput-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIs:Z

    .line 1335
    iget v0, p0, Lcom/bumptech/glide/request/g;->aIk:I

    const/high16 v1, 0x10000

    or-int/2addr v0, v1

    iput v0, p0, Lcom/bumptech/glide/request/g;->aIk:I

    const/4 v0, 0x1

    .line 1336
    iput-boolean v0, p0, Lcom/bumptech/glide/request/g;->ayY:Z

    .line 1337
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object v0

    return-object v0
.end method

.method public AD()Lcom/bumptech/glide/request/g;
    .locals 2
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1352
    sget-object v0, Ldef/po;->aGC:Lcom/bumptech/glide/load/f;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/bumptech/glide/request/g;->c(Lcom/bumptech/glide/load/f;Ljava/lang/Object;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    return-object v0
.end method

.method public AE()Lcom/bumptech/glide/request/g;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    const/4 v0, 0x1

    .line 1519
    iput-boolean v0, p0, Lcom/bumptech/glide/request/g;->aAH:Z

    return-object p0
.end method

.method public AF()Lcom/bumptech/glide/request/g;
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1534
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aAH:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1535
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "You cannot auto lock an already locked options object, try clone() first"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 1538
    iput-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    .line 1539
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->AE()Lcom/bumptech/glide/request/g;

    move-result-object v0

    return-object v0
.end method

.method protected AH()Z
    .locals 1

    .line 1552
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    return v0
.end method

.method public final AI()Z
    .locals 1

    const/4 v0, 0x4

    .line 1556
    invoke-direct {p0, v0}, Lcom/bumptech/glide/request/g;->isSet(I)Z

    move-result v0

    return v0
.end method

.method public final AJ()Z
    .locals 1

    const/16 v0, 0x100

    .line 1560
    invoke-direct {p0, v0}, Lcom/bumptech/glide/request/g;->isSet(I)Z

    move-result v0

    return v0
.end method

.method public final AK()Ljava/util/Map;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/bumptech/glide/load/j<",
            "*>;>;"
        }
    .end annotation

    .line 1565
    iget-object v0, p0, Lcom/bumptech/glide/request/g;->ayS:Ljava/util/Map;

    return-object v0
.end method

.method public final AL()Z
    .locals 1

    .line 1570
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->ayX:Z

    return v0
.end method

.method public final AM()Landroid/graphics/drawable/Drawable;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 1591
    iget-object v0, p0, Lcom/bumptech/glide/request/g;->aIm:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public final AN()I
    .locals 1

    .line 1596
    iget v0, p0, Lcom/bumptech/glide/request/g;->aIn:I

    return v0
.end method

.method public final AO()I
    .locals 1

    .line 1601
    iget v0, p0, Lcom/bumptech/glide/request/g;->aIp:I

    return v0
.end method

.method public final AP()Landroid/graphics/drawable/Drawable;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 1607
    iget-object v0, p0, Lcom/bumptech/glide/request/g;->aIo:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public final AQ()I
    .locals 1

    .line 1612
    iget v0, p0, Lcom/bumptech/glide/request/g;->aIu:I

    return v0
.end method

.method public final AR()Landroid/graphics/drawable/Drawable;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 1618
    iget-object v0, p0, Lcom/bumptech/glide/request/g;->aIt:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public final AS()Z
    .locals 1

    .line 1628
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->ayB:Z

    return v0
.end method

.method public final AT()Z
    .locals 1

    const/16 v0, 0x8

    .line 1637
    invoke-direct {p0, v0}, Lcom/bumptech/glide/request/g;->isSet(I)Z

    move-result v0

    return v0
.end method

.method public final AU()I
    .locals 1

    .line 1646
    iget v0, p0, Lcom/bumptech/glide/request/g;->aIr:I

    return v0
.end method

.method public final AV()Z
    .locals 2

    .line 1650
    iget v0, p0, Lcom/bumptech/glide/request/g;->aIr:I

    iget v1, p0, Lcom/bumptech/glide/request/g;->aIq:I

    invoke-static {v0, v1}, Ldef/rz;->ay(II)Z

    move-result v0

    return v0
.end method

.method public final AW()I
    .locals 1

    .line 1654
    iget v0, p0, Lcom/bumptech/glide/request/g;->aIq:I

    return v0
.end method

.method public final AX()F
    .locals 1

    .line 1658
    iget v0, p0, Lcom/bumptech/glide/request/g;->aIl:F

    return v0
.end method

.method public final AY()Z
    .locals 1

    .line 1672
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIx:Z

    return v0
.end method

.method public final AZ()Z
    .locals 1

    .line 1678
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aAo:Z

    return v0
.end method

.method public Aq()Lcom/bumptech/glide/request/g;
    .locals 3
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .line 822
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/request/g;

    .line 823
    new-instance v1, Lcom/bumptech/glide/load/g;

    invoke-direct {v1}, Lcom/bumptech/glide/load/g;-><init>()V

    iput-object v1, v0, Lcom/bumptech/glide/request/g;->ayO:Lcom/bumptech/glide/load/g;

    .line 824
    iget-object v1, v0, Lcom/bumptech/glide/request/g;->ayO:Lcom/bumptech/glide/load/g;

    iget-object v2, p0, Lcom/bumptech/glide/request/g;->ayO:Lcom/bumptech/glide/load/g;

    invoke-virtual {v1, v2}, Lcom/bumptech/glide/load/g;->a(Lcom/bumptech/glide/load/g;)V

    .line 825
    new-instance v1, Ldef/rp;

    invoke-direct {v1}, Ldef/rp;-><init>()V

    iput-object v1, v0, Lcom/bumptech/glide/request/g;->ayS:Ljava/util/Map;

    .line 826
    iget-object v1, v0, Lcom/bumptech/glide/request/g;->ayS:Ljava/util/Map;

    iget-object v2, p0, Lcom/bumptech/glide/request/g;->ayS:Ljava/util/Map;

    invoke-interface {v1, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    const/4 v1, 0x0

    .line 827
    iput-boolean v1, v0, Lcom/bumptech/glide/request/g;->aAH:Z

    .line 828
    iput-boolean v1, v0, Lcom/bumptech/glide/request/g;->aIw:Z
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 831
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public final Ar()Z
    .locals 1

    .line 861
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIs:Z

    return v0
.end method

.method public final As()Z
    .locals 1

    const/16 v0, 0x800

    .line 865
    invoke-direct {p0, v0}, Lcom/bumptech/glide/request/g;->isSet(I)Z

    move-result v0

    return v0
.end method

.method public At()Lcom/bumptech/glide/request/g;
    .locals 2
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 958
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/n;->aFh:Lcom/bumptech/glide/load/f;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/bumptech/glide/request/g;->c(Lcom/bumptech/glide/load/f;Ljava/lang/Object;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    return-object v0
.end method

.method public Au()Lcom/bumptech/glide/request/g;
    .locals 2
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1003
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;->aEW:Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;

    new-instance v1, Lcom/bumptech/glide/load/resource/bitmap/j;

    invoke-direct {v1}, Lcom/bumptech/glide/load/resource/bitmap/j;-><init>()V

    invoke-virtual {p0, v0, v1}, Lcom/bumptech/glide/request/g;->a(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    return-object v0
.end method

.method public Av()Lcom/bumptech/glide/request/g;
    .locals 2
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1018
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;->aEW:Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;

    new-instance v1, Lcom/bumptech/glide/load/resource/bitmap/j;

    invoke-direct {v1}, Lcom/bumptech/glide/load/resource/bitmap/j;-><init>()V

    invoke-virtual {p0, v0, v1}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    return-object v0
.end method

.method public Aw()Lcom/bumptech/glide/request/g;
    .locals 2
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1035
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;->aEV:Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;

    new-instance v1, Lcom/bumptech/glide/load/resource/bitmap/q;

    invoke-direct {v1}, Lcom/bumptech/glide/load/resource/bitmap/q;-><init>()V

    invoke-direct {p0, v0, v1}, Lcom/bumptech/glide/request/g;->d(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    return-object v0
.end method

.method public Ax()Lcom/bumptech/glide/request/g;
    .locals 2
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1052
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;->aEV:Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;

    new-instance v1, Lcom/bumptech/glide/load/resource/bitmap/q;

    invoke-direct {v1}, Lcom/bumptech/glide/load/resource/bitmap/q;-><init>()V

    invoke-direct {p0, v0, v1}, Lcom/bumptech/glide/request/g;->c(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    return-object v0
.end method

.method public Ay()Lcom/bumptech/glide/request/g;
    .locals 2
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1068
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;->aEZ:Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;

    new-instance v1, Lcom/bumptech/glide/load/resource/bitmap/k;

    invoke-direct {v1}, Lcom/bumptech/glide/load/resource/bitmap/k;-><init>()V

    invoke-direct {p0, v0, v1}, Lcom/bumptech/glide/request/g;->d(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    return-object v0
.end method

.method public Az()Lcom/bumptech/glide/request/g;
    .locals 2
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1084
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;->aEZ:Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;

    new-instance v1, Lcom/bumptech/glide/load/resource/bitmap/k;

    invoke-direct {v1}, Lcom/bumptech/glide/load/resource/bitmap/k;-><init>()V

    invoke-direct {p0, v0, v1}, Lcom/bumptech/glide/request/g;->c(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    return-object v0
.end method

.method public final Ba()Z
    .locals 1

    .line 1684
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->azk:Z

    return v0
.end method

.method public F(Ljava/lang/Class;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # Ljava/lang/Class;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lcom/bumptech/glide/request/g;"
        }
    .end annotation

    .line 851
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 852
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/request/g;->F(Ljava/lang/Class;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 855
    :cond_0
    invoke-static {p1}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Class;

    iput-object p1, p0, Lcom/bumptech/glide/request/g;->ayQ:Ljava/lang/Class;

    .line 856
    iget p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    or-int/lit16 p1, p1, 0x1000

    iput p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    .line 857
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/content/res/Resources$Theme;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # Landroid/content/res/Resources$Theme;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 710
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 711
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/request/g;->a(Landroid/content/res/Resources$Theme;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 714
    :cond_0
    iput-object p1, p0, Lcom/bumptech/glide/request/g;->aIv:Landroid/content/res/Resources$Theme;

    .line 715
    iget p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    const v0, 0x8000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    .line 717
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method final a(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/load/j;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;",
            "Lcom/bumptech/glide/load/j<",
            "Landroid/graphics/Bitmap;",
            ">;)",
            "Lcom/bumptech/glide/request/g;"
        }
    .end annotation

    .line 1122
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 1123
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/bumptech/glide/request/g;->a(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 1126
    :cond_0
    invoke-virtual {p0, p1}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;)Lcom/bumptech/glide/request/g;

    const/4 p1, 0x0

    .line 1127
    invoke-direct {p0, p2, p1}, Lcom/bumptech/glide/request/g;->a(Lcom/bumptech/glide/load/j;Z)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Class;Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # Ljava/lang/Class;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/load/j;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Lcom/bumptech/glide/load/j<",
            "TT;>;)",
            "Lcom/bumptech/glide/request/g;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1271
    invoke-direct {p0, p1, p2, v0}, Lcom/bumptech/glide/request/g;->a(Ljava/lang/Class;Lcom/bumptech/glide/load/j;Z)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public varargs a([Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # [Lcom/bumptech/glide/load/j;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/bumptech/glide/load/j<",
            "Landroid/graphics/Bitmap;",
            ">;)",
            "Lcom/bumptech/glide/request/g;"
        }
    .end annotation

    .line 1207
    new-instance v0, Lcom/bumptech/glide/load/e;

    invoke-direct {v0, p1}, Lcom/bumptech/glide/load/e;-><init>([Lcom/bumptech/glide/load/j;)V

    const/4 p1, 0x1

    invoke-direct {p0, v0, p1}, Lcom/bumptech/glide/request/g;->a(Lcom/bumptech/glide/load/j;Z)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public aa(J)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # J
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 905
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/aa;->aFL:Lcom/bumptech/glide/load/f;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/bumptech/glide/request/g;->c(Lcom/bumptech/glide/load/f;Ljava/lang/Object;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public ai(F)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # F
        .annotation build Landroid/support/annotation/FloatRange;
            from = 0.0
            to = 1.0
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 435
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 436
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/request/g;->ai(F)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-ltz v0, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-gtz v0, :cond_1

    .line 442
    iput p1, p0, Lcom/bumptech/glide/request/g;->aIl:F

    .line 443
    iget p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    .line 445
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 440
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "sizeMultiplier must be between 0 and 1"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public au(II)Lcom/bumptech/glide/request/g;
    .locals 1
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 754
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 755
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/bumptech/glide/request/g;->au(II)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 758
    :cond_0
    iput p1, p0, Lcom/bumptech/glide/request/g;->aIr:I

    .line 759
    iput p2, p0, Lcom/bumptech/glide/request/g;->aIq:I

    .line 760
    iget p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    or-int/lit16 p1, p1, 0x200

    iput p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    .line 762
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public b(Landroid/graphics/Bitmap$CompressFormat;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # Landroid/graphics/Bitmap$CompressFormat;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 879
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/e;->aEt:Lcom/bumptech/glide/load/f;

    invoke-static {p1}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/bumptech/glide/request/g;->c(Lcom/bumptech/glide/load/f;Ljava/lang/Object;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public b(Lcom/bumptech/glide/load/DecodeFormat;)Lcom/bumptech/glide/request/g;
    .locals 2
    .param p1    # Lcom/bumptech/glide/load/DecodeFormat;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 933
    invoke-static {p1}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 934
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/n;->aFe:Lcom/bumptech/glide/load/f;

    invoke-virtual {p0, v0, p1}, Lcom/bumptech/glide/request/g;->c(Lcom/bumptech/glide/load/f;Ljava/lang/Object;)Lcom/bumptech/glide/request/g;

    move-result-object v0

    sget-object v1, Ldef/po;->aFe:Lcom/bumptech/glide/load/f;

    .line 935
    invoke-virtual {v0, v1, p1}, Lcom/bumptech/glide/request/g;->c(Lcom/bumptech/glide/load/f;Ljava/lang/Object;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public b(Lcom/bumptech/glide/load/engine/h;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # Lcom/bumptech/glide/load/engine/h;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 533
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 534
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/engine/h;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 536
    :cond_0
    invoke-static {p1}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bumptech/glide/load/engine/h;

    iput-object p1, p0, Lcom/bumptech/glide/request/g;->ayW:Lcom/bumptech/glide/load/engine/h;

    .line 537
    iget p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    or-int/lit8 p1, p1, 0x4

    iput p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    .line 539
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public b(Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # Lcom/bumptech/glide/load/j;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/j<",
            "Landroid/graphics/Bitmap;",
            ">;)",
            "Lcom/bumptech/glide/request/g;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 1186
    invoke-direct {p0, p1, v0}, Lcom/bumptech/glide/request/g;->a(Lcom/bumptech/glide/load/j;Z)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public b(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 971
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;->aFc:Lcom/bumptech/glide/load/f;

    invoke-static {p1}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/bumptech/glide/request/g;->c(Lcom/bumptech/glide/load/f;Ljava/lang/Object;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method final b(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/load/j;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;",
            "Lcom/bumptech/glide/load/j<",
            "Landroid/graphics/Bitmap;",
            ">;)",
            "Lcom/bumptech/glide/request/g;"
        }
    .end annotation

    .line 1137
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 1138
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 1141
    :cond_0
    invoke-virtual {p0, p1}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;)Lcom/bumptech/glide/request/g;

    .line 1142
    invoke-virtual {p0, p2}, Lcom/bumptech/glide/request/g;->b(Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/lang/Class;Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # Ljava/lang/Class;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/bumptech/glide/load/j;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Lcom/bumptech/glide/load/j<",
            "TT;>;)",
            "Lcom/bumptech/glide/request/g;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 1315
    invoke-direct {p0, p1, p2, v0}, Lcom/bumptech/glide/request/g;->a(Ljava/lang/Class;Lcom/bumptech/glide/load/j;Z)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public bk(Z)Lcom/bumptech/glide/request/g;
    .locals 1
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 463
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 464
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/request/g;->bk(Z)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 467
    :cond_0
    iput-boolean p1, p0, Lcom/bumptech/glide/request/g;->aIx:Z

    .line 468
    iget p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    const/high16 v0, 0x40000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    .line 470
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public bl(Z)Lcom/bumptech/glide/request/g;
    .locals 1
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 489
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 490
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/request/g;->bl(Z)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 493
    :cond_0
    iput-boolean p1, p0, Lcom/bumptech/glide/request/g;->aAo:Z

    .line 494
    iget p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    const/high16 v0, 0x100000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    .line 496
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public bm(Z)Lcom/bumptech/glide/request/g;
    .locals 1
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 506
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 507
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/request/g;->bm(Z)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 510
    :cond_0
    iput-boolean p1, p0, Lcom/bumptech/glide/request/g;->azk:Z

    .line 511
    iget p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    const/high16 v0, 0x80000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    .line 513
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public bn(Z)Lcom/bumptech/glide/request/g;
    .locals 2
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 732
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 733
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/bumptech/glide/request/g;->bn(Z)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    :cond_0
    xor-int/2addr p1, v1

    .line 736
    iput-boolean p1, p0, Lcom/bumptech/glide/request/g;->ayB:Z

    .line 737
    iget p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    or-int/lit16 p1, p1, 0x100

    iput p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    .line 739
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public c(Lcom/bumptech/glide/Priority;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # Lcom/bumptech/glide/Priority;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 551
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 552
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/request/g;->c(Lcom/bumptech/glide/Priority;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 555
    :cond_0
    invoke-static {p1}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bumptech/glide/Priority;

    iput-object p1, p0, Lcom/bumptech/glide/request/g;->ayV:Lcom/bumptech/glide/Priority;

    .line 556
    iget p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    or-int/lit8 p1, p1, 0x8

    iput p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    .line 558
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public c(Lcom/bumptech/glide/load/f;Ljava/lang/Object;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # Lcom/bumptech/glide/load/f;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/bumptech/glide/load/f<",
            "TT;>;TT;)",
            "Lcom/bumptech/glide/request/g;"
        }
    .end annotation

    .line 838
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 839
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/bumptech/glide/request/g;->c(Lcom/bumptech/glide/load/f;Ljava/lang/Object;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 842
    :cond_0
    invoke-static {p1}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 843
    invoke-static {p2}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 844
    iget-object v0, p0, Lcom/bumptech/glide/request/g;->ayO:Lcom/bumptech/glide/load/g;

    invoke-virtual {v0, p1, p2}, Lcom/bumptech/glide/load/g;->a(Lcom/bumptech/glide/load/f;Ljava/lang/Object;)Lcom/bumptech/glide/load/g;

    .line 845
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public c(Lcom/bumptech/glide/load/j;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # Lcom/bumptech/glide/load/j;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/load/j<",
            "Landroid/graphics/Bitmap;",
            ">;)",
            "Lcom/bumptech/glide/request/g;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1227
    invoke-direct {p0, p1, v0}, Lcom/bumptech/glide/request/g;->a(Lcom/bumptech/glide/load/j;Z)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public cS(I)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 590
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 591
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/request/g;->cS(I)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 594
    :cond_0
    iput p1, p0, Lcom/bumptech/glide/request/g;->aIp:I

    .line 595
    iget p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    or-int/lit16 p1, p1, 0x80

    iput p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    .line 597
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public cT(I)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 642
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 643
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/request/g;->cT(I)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 646
    :cond_0
    iput p1, p0, Lcom/bumptech/glide/request/g;->aIu:I

    .line 647
    iget p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    or-int/lit16 p1, p1, 0x4000

    iput p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    .line 649
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public cU(I)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 680
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 681
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/request/g;->cU(I)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 683
    :cond_0
    iput p1, p0, Lcom/bumptech/glide/request/g;->aIn:I

    .line 684
    iget p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    or-int/lit8 p1, p1, 0x20

    iput p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    .line 686
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public cV(I)Lcom/bumptech/glide/request/g;
    .locals 0
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 776
    invoke-virtual {p0, p1, p1}, Lcom/bumptech/glide/request/g;->au(II)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public cW(I)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
            to = 0x64L
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 889
    sget-object v0, Lcom/bumptech/glide/load/resource/bitmap/e;->aEs:Lcom/bumptech/glide/load/f;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/bumptech/glide/request/g;->c(Lcom/bumptech/glide/load/f;Ljava/lang/Object;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public cX(I)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/IntRange;
            from = 0x0L
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 988
    sget-object v0, Ldef/op;->aEn:Lcom/bumptech/glide/load/f;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/bumptech/glide/request/g;->c(Lcom/bumptech/glide/load/f;Ljava/lang/Object;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 43
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 1458
    instance-of v0, p1, Lcom/bumptech/glide/request/g;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1459
    check-cast p1, Lcom/bumptech/glide/request/g;

    .line 1460
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIl:F

    iget v2, p0, Lcom/bumptech/glide/request/g;->aIl:F

    invoke-static {v0, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/bumptech/glide/request/g;->aIn:I

    iget v2, p1, Lcom/bumptech/glide/request/g;->aIn:I

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/bumptech/glide/request/g;->aIm:Landroid/graphics/drawable/Drawable;

    iget-object v2, p1, Lcom/bumptech/glide/request/g;->aIm:Landroid/graphics/drawable/Drawable;

    .line 1462
    invoke-static {v0, v2}, Ldef/rz;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/bumptech/glide/request/g;->aIp:I

    iget v2, p1, Lcom/bumptech/glide/request/g;->aIp:I

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/bumptech/glide/request/g;->aIo:Landroid/graphics/drawable/Drawable;

    iget-object v2, p1, Lcom/bumptech/glide/request/g;->aIo:Landroid/graphics/drawable/Drawable;

    .line 1464
    invoke-static {v0, v2}, Ldef/rz;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/bumptech/glide/request/g;->aIu:I

    iget v2, p1, Lcom/bumptech/glide/request/g;->aIu:I

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/bumptech/glide/request/g;->aIt:Landroid/graphics/drawable/Drawable;

    iget-object v2, p1, Lcom/bumptech/glide/request/g;->aIt:Landroid/graphics/drawable/Drawable;

    .line 1466
    invoke-static {v0, v2}, Ldef/rz;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->ayB:Z

    iget-boolean v2, p1, Lcom/bumptech/glide/request/g;->ayB:Z

    if-ne v0, v2, :cond_0

    iget v0, p0, Lcom/bumptech/glide/request/g;->aIq:I

    iget v2, p1, Lcom/bumptech/glide/request/g;->aIq:I

    if-ne v0, v2, :cond_0

    iget v0, p0, Lcom/bumptech/glide/request/g;->aIr:I

    iget v2, p1, Lcom/bumptech/glide/request/g;->aIr:I

    if-ne v0, v2, :cond_0

    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->ayX:Z

    iget-boolean v2, p1, Lcom/bumptech/glide/request/g;->ayX:Z

    if-ne v0, v2, :cond_0

    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIs:Z

    iget-boolean v2, p1, Lcom/bumptech/glide/request/g;->aIs:Z

    if-ne v0, v2, :cond_0

    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIx:Z

    iget-boolean v2, p1, Lcom/bumptech/glide/request/g;->aIx:Z

    if-ne v0, v2, :cond_0

    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->azk:Z

    iget-boolean v2, p1, Lcom/bumptech/glide/request/g;->azk:Z

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/bumptech/glide/request/g;->ayW:Lcom/bumptech/glide/load/engine/h;

    iget-object v2, p1, Lcom/bumptech/glide/request/g;->ayW:Lcom/bumptech/glide/load/engine/h;

    .line 1474
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bumptech/glide/request/g;->ayV:Lcom/bumptech/glide/Priority;

    iget-object v2, p1, Lcom/bumptech/glide/request/g;->ayV:Lcom/bumptech/glide/Priority;

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/bumptech/glide/request/g;->ayO:Lcom/bumptech/glide/load/g;

    iget-object v2, p1, Lcom/bumptech/glide/request/g;->ayO:Lcom/bumptech/glide/load/g;

    .line 1476
    invoke-virtual {v0, v2}, Lcom/bumptech/glide/load/g;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bumptech/glide/request/g;->ayS:Ljava/util/Map;

    iget-object v2, p1, Lcom/bumptech/glide/request/g;->ayS:Ljava/util/Map;

    .line 1477
    invoke-interface {v0, v2}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bumptech/glide/request/g;->ayQ:Ljava/lang/Class;

    iget-object v2, p1, Lcom/bumptech/glide/request/g;->ayQ:Ljava/lang/Class;

    .line 1478
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bumptech/glide/request/g;->ayM:Lcom/bumptech/glide/load/d;

    iget-object v2, p1, Lcom/bumptech/glide/request/g;->ayM:Lcom/bumptech/glide/load/d;

    .line 1479
    invoke-static {v0, v2}, Ldef/rz;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bumptech/glide/request/g;->aIv:Landroid/content/res/Resources$Theme;

    iget-object p1, p1, Lcom/bumptech/glide/request/g;->aIv:Landroid/content/res/Resources$Theme;

    .line 1480
    invoke-static {v0, p1}, Ldef/rz;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    :cond_1
    return v1
.end method

.method public g(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/request/g;
    .locals 2
    .param p1    # Lcom/bumptech/glide/request/g;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1373
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 1374
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/request/g;->g(Lcom/bumptech/glide/request/g;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 1377
    :cond_0
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIk:I

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1378
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIl:F

    iput v0, p0, Lcom/bumptech/glide/request/g;->aIl:F

    .line 1380
    :cond_1
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIk:I

    const/high16 v1, 0x40000

    invoke-static {v0, v1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1381
    iget-boolean v0, p1, Lcom/bumptech/glide/request/g;->aIx:Z

    iput-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIx:Z

    .line 1383
    :cond_2
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIk:I

    const/high16 v1, 0x100000

    invoke-static {v0, v1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1384
    iget-boolean v0, p1, Lcom/bumptech/glide/request/g;->aAo:Z

    iput-boolean v0, p0, Lcom/bumptech/glide/request/g;->aAo:Z

    .line 1386
    :cond_3
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIk:I

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1387
    iget-object v0, p1, Lcom/bumptech/glide/request/g;->ayW:Lcom/bumptech/glide/load/engine/h;

    iput-object v0, p0, Lcom/bumptech/glide/request/g;->ayW:Lcom/bumptech/glide/load/engine/h;

    .line 1389
    :cond_4
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIk:I

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1390
    iget-object v0, p1, Lcom/bumptech/glide/request/g;->ayV:Lcom/bumptech/glide/Priority;

    iput-object v0, p0, Lcom/bumptech/glide/request/g;->ayV:Lcom/bumptech/glide/Priority;

    .line 1392
    :cond_5
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIk:I

    const/16 v1, 0x10

    invoke-static {v0, v1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1393
    iget-object v0, p1, Lcom/bumptech/glide/request/g;->aIm:Landroid/graphics/drawable/Drawable;

    iput-object v0, p0, Lcom/bumptech/glide/request/g;->aIm:Landroid/graphics/drawable/Drawable;

    .line 1395
    :cond_6
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIk:I

    const/16 v1, 0x20

    invoke-static {v0, v1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1396
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIn:I

    iput v0, p0, Lcom/bumptech/glide/request/g;->aIn:I

    .line 1398
    :cond_7
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIk:I

    const/16 v1, 0x40

    invoke-static {v0, v1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1399
    iget-object v0, p1, Lcom/bumptech/glide/request/g;->aIo:Landroid/graphics/drawable/Drawable;

    iput-object v0, p0, Lcom/bumptech/glide/request/g;->aIo:Landroid/graphics/drawable/Drawable;

    .line 1401
    :cond_8
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIk:I

    const/16 v1, 0x80

    invoke-static {v0, v1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1402
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIp:I

    iput v0, p0, Lcom/bumptech/glide/request/g;->aIp:I

    .line 1404
    :cond_9
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIk:I

    const/16 v1, 0x100

    invoke-static {v0, v1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1405
    iget-boolean v0, p1, Lcom/bumptech/glide/request/g;->ayB:Z

    iput-boolean v0, p0, Lcom/bumptech/glide/request/g;->ayB:Z

    .line 1407
    :cond_a
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIk:I

    const/16 v1, 0x200

    invoke-static {v0, v1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1408
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIr:I

    iput v0, p0, Lcom/bumptech/glide/request/g;->aIr:I

    .line 1409
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIq:I

    iput v0, p0, Lcom/bumptech/glide/request/g;->aIq:I

    .line 1411
    :cond_b
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIk:I

    const/16 v1, 0x400

    invoke-static {v0, v1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1412
    iget-object v0, p1, Lcom/bumptech/glide/request/g;->ayM:Lcom/bumptech/glide/load/d;

    iput-object v0, p0, Lcom/bumptech/glide/request/g;->ayM:Lcom/bumptech/glide/load/d;

    .line 1414
    :cond_c
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIk:I

    const/16 v1, 0x1000

    invoke-static {v0, v1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1415
    iget-object v0, p1, Lcom/bumptech/glide/request/g;->ayQ:Ljava/lang/Class;

    iput-object v0, p0, Lcom/bumptech/glide/request/g;->ayQ:Ljava/lang/Class;

    .line 1417
    :cond_d
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIk:I

    const/16 v1, 0x2000

    invoke-static {v0, v1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1418
    iget-object v0, p1, Lcom/bumptech/glide/request/g;->aIt:Landroid/graphics/drawable/Drawable;

    iput-object v0, p0, Lcom/bumptech/glide/request/g;->aIt:Landroid/graphics/drawable/Drawable;

    .line 1420
    :cond_e
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIk:I

    const/16 v1, 0x4000

    invoke-static {v0, v1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1421
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIu:I

    iput v0, p0, Lcom/bumptech/glide/request/g;->aIu:I

    .line 1423
    :cond_f
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIk:I

    const v1, 0x8000

    invoke-static {v0, v1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 1424
    iget-object v0, p1, Lcom/bumptech/glide/request/g;->aIv:Landroid/content/res/Resources$Theme;

    iput-object v0, p0, Lcom/bumptech/glide/request/g;->aIv:Landroid/content/res/Resources$Theme;

    .line 1426
    :cond_10
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIk:I

    const/high16 v1, 0x10000

    invoke-static {v0, v1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 1427
    iget-boolean v0, p1, Lcom/bumptech/glide/request/g;->aIs:Z

    iput-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIs:Z

    .line 1429
    :cond_11
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIk:I

    const/high16 v1, 0x20000

    invoke-static {v0, v1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 1430
    iget-boolean v0, p1, Lcom/bumptech/glide/request/g;->ayX:Z

    iput-boolean v0, p0, Lcom/bumptech/glide/request/g;->ayX:Z

    .line 1432
    :cond_12
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIk:I

    const/16 v1, 0x800

    invoke-static {v0, v1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1433
    iget-object v0, p0, Lcom/bumptech/glide/request/g;->ayS:Ljava/util/Map;

    iget-object v1, p1, Lcom/bumptech/glide/request/g;->ayS:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 1434
    iget-boolean v0, p1, Lcom/bumptech/glide/request/g;->ayY:Z

    iput-boolean v0, p0, Lcom/bumptech/glide/request/g;->ayY:Z

    .line 1436
    :cond_13
    iget v0, p1, Lcom/bumptech/glide/request/g;->aIk:I

    const/high16 v1, 0x80000

    invoke-static {v0, v1}, Lcom/bumptech/glide/request/g;->at(II)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1437
    iget-boolean v0, p1, Lcom/bumptech/glide/request/g;->azk:Z

    iput-boolean v0, p0, Lcom/bumptech/glide/request/g;->azk:Z

    .line 1441
    :cond_14
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIs:Z

    if-nez v0, :cond_15

    .line 1442
    iget-object v0, p0, Lcom/bumptech/glide/request/g;->ayS:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1443
    iget v0, p0, Lcom/bumptech/glide/request/g;->aIk:I

    and-int/lit16 v0, v0, -0x801

    iput v0, p0, Lcom/bumptech/glide/request/g;->aIk:I

    const/4 v0, 0x0

    .line 1444
    iput-boolean v0, p0, Lcom/bumptech/glide/request/g;->ayX:Z

    .line 1445
    iget v0, p0, Lcom/bumptech/glide/request/g;->aIk:I

    const v1, -0x20001

    and-int/2addr v0, v1

    iput v0, p0, Lcom/bumptech/glide/request/g;->aIk:I

    const/4 v0, 0x1

    .line 1446
    iput-boolean v0, p0, Lcom/bumptech/glide/request/g;->ayY:Z

    .line 1449
    :cond_15
    iget v0, p0, Lcom/bumptech/glide/request/g;->aIk:I

    iget v1, p1, Lcom/bumptech/glide/request/g;->aIk:I

    or-int/2addr v0, v1

    iput v0, p0, Lcom/bumptech/glide/request/g;->aIk:I

    .line 1450
    iget-object v0, p0, Lcom/bumptech/glide/request/g;->ayO:Lcom/bumptech/glide/load/g;

    iget-object p1, p1, Lcom/bumptech/glide/request/g;->ayO:Lcom/bumptech/glide/load/g;

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/load/g;->a(Lcom/bumptech/glide/load/g;)V

    .line 1452
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public final getTheme()Landroid/content/res/Resources$Theme;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 1623
    iget-object v0, p0, Lcom/bumptech/glide/request/g;->aIv:Landroid/content/res/Resources$Theme;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    .line 1487
    iget v0, p0, Lcom/bumptech/glide/request/g;->aIl:F

    invoke-static {v0}, Ldef/rz;->hashCode(F)I

    move-result v0

    .line 1488
    iget v1, p0, Lcom/bumptech/glide/request/g;->aIn:I

    invoke-static {v1, v0}, Ldef/rz;->hashCode(II)I

    move-result v0

    .line 1489
    iget-object v1, p0, Lcom/bumptech/glide/request/g;->aIm:Landroid/graphics/drawable/Drawable;

    invoke-static {v1, v0}, Ldef/rz;->c(Ljava/lang/Object;I)I

    move-result v0

    .line 1490
    iget v1, p0, Lcom/bumptech/glide/request/g;->aIp:I

    invoke-static {v1, v0}, Ldef/rz;->hashCode(II)I

    move-result v0

    .line 1491
    iget-object v1, p0, Lcom/bumptech/glide/request/g;->aIo:Landroid/graphics/drawable/Drawable;

    invoke-static {v1, v0}, Ldef/rz;->c(Ljava/lang/Object;I)I

    move-result v0

    .line 1492
    iget v1, p0, Lcom/bumptech/glide/request/g;->aIu:I

    invoke-static {v1, v0}, Ldef/rz;->hashCode(II)I

    move-result v0

    .line 1493
    iget-object v1, p0, Lcom/bumptech/glide/request/g;->aIt:Landroid/graphics/drawable/Drawable;

    invoke-static {v1, v0}, Ldef/rz;->c(Ljava/lang/Object;I)I

    move-result v0

    .line 1494
    iget-boolean v1, p0, Lcom/bumptech/glide/request/g;->ayB:Z

    invoke-static {v1, v0}, Ldef/rz;->f(ZI)I

    move-result v0

    .line 1495
    iget v1, p0, Lcom/bumptech/glide/request/g;->aIq:I

    invoke-static {v1, v0}, Ldef/rz;->hashCode(II)I

    move-result v0

    .line 1496
    iget v1, p0, Lcom/bumptech/glide/request/g;->aIr:I

    invoke-static {v1, v0}, Ldef/rz;->hashCode(II)I

    move-result v0

    .line 1497
    iget-boolean v1, p0, Lcom/bumptech/glide/request/g;->ayX:Z

    invoke-static {v1, v0}, Ldef/rz;->f(ZI)I

    move-result v0

    .line 1498
    iget-boolean v1, p0, Lcom/bumptech/glide/request/g;->aIs:Z

    invoke-static {v1, v0}, Ldef/rz;->f(ZI)I

    move-result v0

    .line 1499
    iget-boolean v1, p0, Lcom/bumptech/glide/request/g;->aIx:Z

    invoke-static {v1, v0}, Ldef/rz;->f(ZI)I

    move-result v0

    .line 1500
    iget-boolean v1, p0, Lcom/bumptech/glide/request/g;->azk:Z

    invoke-static {v1, v0}, Ldef/rz;->f(ZI)I

    move-result v0

    .line 1501
    iget-object v1, p0, Lcom/bumptech/glide/request/g;->ayW:Lcom/bumptech/glide/load/engine/h;

    invoke-static {v1, v0}, Ldef/rz;->c(Ljava/lang/Object;I)I

    move-result v0

    .line 1502
    iget-object v1, p0, Lcom/bumptech/glide/request/g;->ayV:Lcom/bumptech/glide/Priority;

    invoke-static {v1, v0}, Ldef/rz;->c(Ljava/lang/Object;I)I

    move-result v0

    .line 1503
    iget-object v1, p0, Lcom/bumptech/glide/request/g;->ayO:Lcom/bumptech/glide/load/g;

    invoke-static {v1, v0}, Ldef/rz;->c(Ljava/lang/Object;I)I

    move-result v0

    .line 1504
    iget-object v1, p0, Lcom/bumptech/glide/request/g;->ayS:Ljava/util/Map;

    invoke-static {v1, v0}, Ldef/rz;->c(Ljava/lang/Object;I)I

    move-result v0

    .line 1505
    iget-object v1, p0, Lcom/bumptech/glide/request/g;->ayQ:Ljava/lang/Class;

    invoke-static {v1, v0}, Ldef/rz;->c(Ljava/lang/Object;I)I

    move-result v0

    .line 1506
    iget-object v1, p0, Lcom/bumptech/glide/request/g;->ayM:Lcom/bumptech/glide/load/d;

    invoke-static {v1, v0}, Ldef/rz;->c(Ljava/lang/Object;I)I

    move-result v0

    .line 1507
    iget-object v1, p0, Lcom/bumptech/glide/request/g;->aIv:Landroid/content/res/Resources$Theme;

    invoke-static {v1, v0}, Ldef/rz;->c(Ljava/lang/Object;I)I

    move-result v0

    return v0
.end method

.method public final isLocked()Z
    .locals 1

    .line 869
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aAH:Z

    return v0
.end method

.method public k(Lcom/bumptech/glide/load/d;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # Lcom/bumptech/glide/load/d;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 793
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 794
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/request/g;->k(Lcom/bumptech/glide/load/d;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 797
    :cond_0
    invoke-static {p1}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bumptech/glide/load/d;

    iput-object p1, p0, Lcom/bumptech/glide/request/g;->ayM:Lcom/bumptech/glide/load/d;

    .line 798
    iget p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    or-int/lit16 p1, p1, 0x400

    iput p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    .line 799
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public n(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 570
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 571
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/request/g;->n(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 574
    :cond_0
    iput-object p1, p0, Lcom/bumptech/glide/request/g;->aIo:Landroid/graphics/drawable/Drawable;

    .line 575
    iget p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    or-int/lit8 p1, p1, 0x40

    iput p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    .line 577
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public o(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 616
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 617
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/request/g;->o(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 620
    :cond_0
    iput-object p1, p0, Lcom/bumptech/glide/request/g;->aIt:Landroid/graphics/drawable/Drawable;

    .line 621
    iget p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    or-int/lit16 p1, p1, 0x2000

    iput p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    .line 623
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public p(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/g;
    .locals 1
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 661
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->aIw:Z

    if-eqz v0, :cond_0

    .line 662
    invoke-virtual {p0}, Lcom/bumptech/glide/request/g;->Aq()Lcom/bumptech/glide/request/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/request/g;->p(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1

    .line 665
    :cond_0
    iput-object p1, p0, Lcom/bumptech/glide/request/g;->aIm:Landroid/graphics/drawable/Drawable;

    .line 666
    iget p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    or-int/lit8 p1, p1, 0x10

    iput p1, p0, Lcom/bumptech/glide/request/g;->aIk:I

    .line 668
    invoke-direct {p0}, Lcom/bumptech/glide/request/g;->AG()Lcom/bumptech/glide/request/g;

    move-result-object p1

    return-object p1
.end method

.method public final xV()Ljava/lang/Class;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 1580
    iget-object v0, p0, Lcom/bumptech/glide/request/g;->ayQ:Ljava/lang/Class;

    return-object v0
.end method

.method public final xk()Lcom/bumptech/glide/load/engine/h;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1585
    iget-object v0, p0, Lcom/bumptech/glide/request/g;->ayW:Lcom/bumptech/glide/load/engine/h;

    return-object v0
.end method

.method public final xl()Lcom/bumptech/glide/Priority;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1642
    iget-object v0, p0, Lcom/bumptech/glide/request/g;->ayV:Lcom/bumptech/glide/Priority;

    return-object v0
.end method

.method public final xm()Lcom/bumptech/glide/load/g;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1575
    iget-object v0, p0, Lcom/bumptech/glide/request/g;->ayO:Lcom/bumptech/glide/load/g;

    return-object v0
.end method

.method public final xn()Lcom/bumptech/glide/load/d;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1633
    iget-object v0, p0, Lcom/bumptech/glide/request/g;->ayM:Lcom/bumptech/glide/load/d;

    return-object v0
.end method

.method xr()Z
    .locals 1

    .line 1662
    iget-boolean v0, p0, Lcom/bumptech/glide/request/g;->ayY:Z

    return v0
.end method
