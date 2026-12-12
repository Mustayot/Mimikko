.class public Ldef/axl;
.super Ljava/lang/Object;
.source "BackupImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/axl$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "BackupImpl"

.field private static final bcm:I = 0x800

.field private static final cel:Ljava/lang/String; = ".version."

.field private static final cem:Ljava/lang/String; = "wallpaper/"

.field private static final cen:Ljava/lang/String; = "current_wallpaper.png"

.field private static final ceo:Ljava/lang/String; = "wallpaper/current_wallpaper.png"

.field public static final cep:I = 0x1

.field public static final ceq:I = 0x1

.field public static final cer:I = 0x2

.field public static final ces:I = 0x4

.field public static final cet:I = 0x8


# instance fields
.field private ceA:I

.field ceB:Ldef/axm;

.field private ceu:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cev:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cew:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cex:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cey:[B

.field private cez:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ldef/axl$a;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private mUri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 1

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Ldef/axl;->ceu:Ljava/util/Set;

    .line 73
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Ldef/axl;->cev:Ljava/util/Set;

    .line 74
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Ldef/axl;->cew:Ljava/util/Set;

    .line 75
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Ldef/axl;->cex:Ljava/util/Set;

    const/16 v0, 0x800

    .line 76
    new-array v0, v0, [B

    iput-object v0, p0, Ldef/axl;->cey:[B

    const/4 v0, -0x1

    .line 78
    iput v0, p0, Ldef/axl;->ceA:I

    .line 85
    iput-object p1, p0, Ldef/axl;->mContext:Landroid/content/Context;

    .line 86
    iput-object p2, p0, Ldef/axl;->mUri:Landroid/net/Uri;

    return-void
.end method

.method private R(Ljava/io/File;)I
    .locals 3

    .line 260
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 263
    iget-object v0, p0, Ldef/axl;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "db_version_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 264
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1

    :cond_0
    const/4 v0, 0x0

    .line 266
    invoke-static {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->openOrCreateDatabase(Ljava/io/File;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    .line 267
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->getVersion()I

    move-result v0

    .line 268
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    return v0
.end method

.method private S(Ljava/io/File;)V
    .locals 8
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "MissingPermission"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 415
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 419
    :cond_0
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v4, v0, v3

    const-string v5, "current_wallpaper.png"

    .line 420
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 421
    iget-object v5, p0, Ldef/axl;->mContext:Landroid/content/Context;

    invoke-direct {p0, v5, v4}, Ldef/axl;->d(Landroid/content/Context;Ljava/io/File;)Z

    goto/16 :goto_1

    .line 422
    :cond_1
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Ldef/axl;->fT(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    const/4 v5, 0x2

    .line 423
    new-array v5, v5, [Ljava/lang/String;

    iget-object v7, p0, Ldef/axl;->mContext:Landroid/content/Context;

    invoke-static {v7}, Ldef/bgw;->ga(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v2

    const-string v7, "wallpapers"

    aput-object v7, v5, v6

    invoke-static {v5}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 425
    new-instance v6, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 426
    invoke-virtual {v4, v6}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    const-string v5, "BackupImpl"

    .line 427
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u56fe\u7247\u6587\u4ef6 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u5df2\u88ab\u6062\u590d"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 429
    :cond_2
    iget-object v5, p0, Ldef/axl;->cez:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldef/axl$a;

    if-nez v5, :cond_3

    goto :goto_1

    .line 433
    :cond_3
    invoke-static {v5}, Ldef/axl$a;->a(Ldef/axl$a;)Ljava/io/File;

    move-result-object v7

    .line 435
    invoke-static {v7}, Ldef/bgw;->deleteFile(Ljava/io/File;)Z

    .line 436
    invoke-static {v5}, Ldef/axl$a;->a(Ldef/axl$a;)Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 437
    iget-object v5, p0, Ldef/axl;->cez:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldef/axl$a;

    invoke-virtual {v4, v6}, Ldef/axl$a;->dn(Z)V

    const-string v4, "BackupImpl"

    .line 438
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u6570\u636e\u5e93\u6587\u4ef6 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u5df2\u88ab\u6062\u590d"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 441
    :cond_4
    invoke-static {p1}, Ldef/bgw;->deleteFile(Ljava/io/File;)Z

    return-void
.end method

.method private a(Ljava/io/File;Ljava/lang/String;Ljava/io/InputStream;)Ljava/io/File;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 388
    iget v0, p0, Ldef/axl;->ceA:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_0

    const-string v0, "wallpaper/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "wallpaper/"

    .line 389
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 390
    :cond_0
    iget-object v0, p0, Ldef/axl;->cez:Ljava/util/HashMap;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    const/4 p1, 0x0

    return-object p1

    .line 393
    :cond_1
    :goto_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 394
    invoke-static {v0}, Ldef/bgw;->deleteFile(Ljava/io/File;)Z

    .line 395
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    const-string p1, "BackupImpl"

    .line 396
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "createTempFile "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 397
    iget-object p1, p0, Ldef/axl;->ceB:Ldef/axm;

    invoke-virtual {p1}, Ldef/axm;->getVersion()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_2

    .line 399
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 400
    invoke-static {p3, p1}, Ldef/bgw;->e(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 401
    invoke-static {p1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    goto :goto_1

    .line 403
    :cond_2
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 404
    invoke-static {p3, p1}, Lcom/mimikko/common/utils/a;->c(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 405
    invoke-static {p1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    :goto_1
    const-string p1, "BackupImpl"

    .line 407
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " \u5df2\u590d\u5236\u5230\u4e34\u65f6\u76ee\u5f55\u4e0b"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private a(Ljava/util/zip/ZipOutputStream;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    and-int/lit8 p2, p2, 0x4

    if-nez p2, :cond_0

    return-void

    .line 202
    :cond_0
    invoke-direct {p0}, Ldef/axl;->agi()Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 204
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "wallpaper/current_wallpaper.png"

    .line 205
    invoke-direct {p0, p1, v0}, Ldef/axl;->a(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;)V

    .line 206
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 207
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x64

    invoke-virtual {p2, v1, v2, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 208
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    .line 209
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 210
    invoke-static {v0, p1}, Lcom/mimikko/common/utils/a;->b(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    const-string p2, "BackupImpl"

    const-string v0, "\u5907\u4efd\u5f53\u524d\u58c1\u7eb8 wallpaper/current_wallpaper.png"

    .line 211
    invoke-static {p2, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 214
    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Ldef/axl;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bgw;->ga(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "wallpapers"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 215
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 217
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    const/4 v0, 0x1

    .line 218
    invoke-direct {p0, p1, p2, v0}, Ldef/axl;->a(Ljava/util/zip/ZipOutputStream;Ljava/util/List;Z)V

    :cond_2
    return-void
.end method

.method private a(Ljava/util/zip/ZipOutputStream;Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 276
    invoke-direct {p0, p2}, Ldef/axl;->R(Ljava/io/File;)I

    move-result v0

    .line 277
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".version."

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 278
    invoke-direct {p0, p1, p2}, Ldef/axl;->a(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;)V

    const-string p1, "BackupImpl"

    .line 279
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u521b\u5efa\u6570\u636e\u5e93\u7248\u672c\u6587\u4ef6 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 223
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p2}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 224
    invoke-virtual {p1, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    return-void
.end method

.method private a(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "lcbkp"

    .line 155
    invoke-direct {p0, p1, v0}, Ldef/axl;->a(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;)V

    .line 156
    new-instance v0, Ldef/axm;

    invoke-direct {p0}, Ldef/axl;->agj()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p2, p3, v1}, Ldef/axm;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 157
    invoke-virtual {v0}, Ldef/axm;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/zip/ZipOutputStream;->write([B)V

    const-string p1, "BackupImpl"

    .line 158
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u5907\u4efdmeta\u6570\u636e = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/util/zip/ZipOutputStream;Ljava/util/List;Z)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/zip/ZipOutputStream;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 233
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 234
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    or-int/2addr v1, v2

    if-eqz v1, :cond_0

    goto :goto_0

    .line 237
    :cond_0
    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    if-eqz p3, :cond_1

    .line 240
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "wallpaper/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 242
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    :goto_1
    const-string v3, "BackupImpl"

    .line 244
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u6b63\u5728\u5907\u4efd\u7684\u6587\u4ef6\u540d(\u5185\u5bb9\u52a0\u5bc6) "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    invoke-direct {p0, p1, v2}, Ldef/axl;->a(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;)V

    .line 246
    invoke-static {v1, p1}, Lcom/mimikko/common/utils/a;->b(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    if-nez p3, :cond_2

    .line 247
    invoke-direct {p0, v2}, Ldef/axl;->fS(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 248
    invoke-direct {p0, p1, v0}, Ldef/axl;->a(Ljava/util/zip/ZipOutputStream;Ljava/io/File;)V

    .line 250
    :cond_2
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    goto :goto_0

    :cond_3
    return-void
.end method

.method private a(Ljava/io/File;Ljava/lang/String;Ljava/util/HashMap;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 371
    invoke-virtual {p3, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    if-eqz p3, :cond_1

    .line 372
    invoke-direct {p0, p1, p3}, Ldef/axl;->i(Ljava/io/File;Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_1

    .line 374
    iget-object p3, p0, Ldef/axl;->cez:Ljava/util/HashMap;

    invoke-virtual {p3, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldef/axl$a;

    const/4 p3, 0x0

    if-eqz p2, :cond_0

    .line 376
    invoke-virtual {p2, p3}, Ldef/axl$a;->dm(Z)V

    .line 379
    :cond_0
    invoke-static {p1}, Ldef/bgw;->deleteFile(Ljava/io/File;)Z

    const-string p2, "BackupImpl"

    .line 380
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6570\u636e\u5e93\u6587\u4ef6 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u8bfb\u53d6\u6709\u8bef!!"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return p3

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method private agi()Landroid/graphics/Bitmap;
    .locals 2

    .line 283
    iget-object v0, p0, Ldef/axl;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bhw;->gv(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 284
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    if-lez v1, :cond_0

    .line 285
    invoke-static {v0}, Ldef/bgq;->D(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private agj()Ljava/lang/String;
    .locals 3

    .line 291
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss"

    sget-object v2, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 292
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private agk()Z
    .locals 2

    .line 367
    iget v0, p0, Ldef/axl;->ceA:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-nez v0, :cond_1

    iget v0, p0, Ldef/axl;->ceA:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method private agl()Ljava/util/HashMap;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 506
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 508
    iget v1, p0, Ldef/axl;->ceA:I

    and-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_0

    const-string v1, "schedule"

    const-string v2, "Schedule"

    .line 509
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "launcher.db"

    const-string v2, "favorites"

    .line 510
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "weather_plugin"

    const-string v2, "WeatherPlugin"

    .line 512
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 515
    :cond_0
    iget v1, p0, Ldef/axl;->ceA:I

    and-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_1

    const-string v1, "mimikko_note.db"

    const-string v2, "note"

    .line 516
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method private agm()V
    .locals 3

    const/4 v0, 0x2

    .line 525
    new-array v0, v0, [Ljava/lang/String;

    iget-object v1, p0, Ldef/axl;->mContext:Landroid/content/Context;

    invoke-static {v1}, Ldef/bgw;->ga(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "wallpapers"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 527
    iget v1, p0, Ldef/axl;->ceA:I

    and-int/lit8 v1, v1, 0x4

    if-lez v1, :cond_1

    .line 528
    invoke-static {v0}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 529
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    const-string v1, "BackupImpl"

    .line 530
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " mkdirs"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 532
    :cond_0
    invoke-static {v0}, Ldef/bgw;->deleteFile(Ljava/lang/String;)Z

    const-string v1, "BackupImpl"

    .line 533
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u8def\u5f84\u4e0b\u6587\u4ef6\u5df2\u88ab\u6e05\u7a7a"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private agn()Ljava/util/HashMap;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ldef/axl$a;",
            ">;"
        }
    .end annotation

    const-string v0, "shared_prefs/%s"

    .line 543
    iget-object v1, p0, Ldef/axl;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    .line 545
    new-instance v2, Ljava/util/HashMap;

    const/16 v3, 0xa

    invoke-direct {v2, v3}, Ljava/util/HashMap;-><init>(I)V

    .line 546
    iget v3, p0, Ldef/axl;->ceA:I

    const/4 v4, 0x1

    and-int/2addr v3, v4

    if-eqz v3, :cond_0

    .line 547
    iget-object v3, p0, Ldef/axl;->ceu:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 548
    new-instance v6, Ldef/axl$a;

    iget-object v7, p0, Ldef/axl;->mContext:Landroid/content/Context;

    invoke-virtual {v7, v5}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    invoke-direct {v6, v7, v4}, Ldef/axl$a;-><init>(Ljava/io/File;Z)V

    .line 549
    invoke-virtual {v2, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 552
    :cond_0
    iget v3, p0, Ldef/axl;->ceA:I

    and-int/lit8 v3, v3, 0x2

    const/4 v5, 0x0

    if-eqz v3, :cond_1

    .line 553
    iget-object v3, p0, Ldef/axl;->cev:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 554
    new-array v7, v4, [Ljava/lang/Object;

    aput-object v6, v7, v5

    invoke-static {v0, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 555
    new-instance v8, Ldef/axl$a;

    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v1, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v8, v9, v4}, Ldef/axl$a;-><init>(Ljava/io/File;Z)V

    .line 556
    invoke-virtual {v2, v6, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 559
    :cond_1
    iget v3, p0, Ldef/axl;->ceA:I

    and-int/lit8 v3, v3, 0x8

    if-eqz v3, :cond_3

    .line 560
    iget-object v3, p0, Ldef/axl;->cex:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const-string v7, ".db"

    .line 561
    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 562
    new-instance v7, Ldef/axl$a;

    iget-object v8, p0, Ldef/axl;->mContext:Landroid/content/Context;

    invoke-virtual {v8, v6}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    invoke-direct {v7, v8, v4}, Ldef/axl$a;-><init>(Ljava/io/File;Z)V

    .line 563
    invoke-virtual {v2, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 565
    :cond_2
    new-array v7, v4, [Ljava/lang/Object;

    aput-object v6, v7, v5

    invoke-static {v0, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 566
    new-instance v8, Ldef/axl$a;

    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v1, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v8, v9, v4}, Ldef/axl$a;-><init>(Ljava/io/File;Z)V

    .line 567
    invoke-virtual {v2, v6, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 571
    :cond_3
    iget v3, p0, Ldef/axl;->ceA:I

    and-int/lit8 v3, v3, 0x4

    if-eqz v3, :cond_4

    .line 572
    iget-object v3, p0, Ldef/axl;->cew:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 573
    new-array v7, v4, [Ljava/lang/Object;

    aput-object v6, v7, v5

    invoke-static {v0, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 574
    new-instance v8, Ldef/axl$a;

    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v1, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v8, v9, v4}, Ldef/axl$a;-><init>(Ljava/io/File;Z)V

    .line 575
    invoke-virtual {v2, v6, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_4
    const-string v0, "BackupImpl"

    .line 578
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "init RestoreFileMap "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2
.end method

.method private synthetic agp()V
    .locals 2

    .line 474
    iget-object v0, p0, Ldef/axl;->mContext:Landroid/content/Context;

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->restore_db_failed_low_version:I

    invoke-static {v0, v1}, Ldef/bht;->K(Landroid/content/Context;I)V

    return-void
.end method

.method private convertStreamToString(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4

    .line 617
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0x800

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 619
    :try_start_0
    iget-object v1, p0, Ldef/axl;->cey:[B

    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v1

    :goto_0
    if-ltz v1, :cond_0

    .line 621
    iget-object v2, p0, Ldef/axl;->cey:[B

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 622
    iget-object v1, p0, Ldef/axl;->cey:[B

    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v1, "BackupImpl"

    .line 625
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "convertStreamToString "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 627
    :cond_0
    new-instance p1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p1
.end method

.method private d(Landroid/content/Context;Ljava/io/File;)Z
    .locals 4

    .line 631
    invoke-static {p1}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v0

    .line 632
    invoke-static {p1}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result v1

    .line 633
    invoke-static {p1}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object p1

    .line 634
    invoke-virtual {p1, v0, v1}, Landroid/app/WallpaperManager;->suggestDesiredDimensions(II)V

    const/4 v0, 0x0

    .line 637
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 638
    :try_start_1
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    const/4 v3, 0x1

    if-lt p2, v2, :cond_0

    .line 639
    invoke-virtual {p1, v1, v0, v3, v3}, Landroid/app/WallpaperManager;->setStream(Ljava/io/InputStream;Landroid/graphics/Rect;ZI)I

    goto :goto_0

    .line 641
    :cond_0
    invoke-virtual {p1, v1}, Landroid/app/WallpaperManager;->setStream(Ljava/io/InputStream;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 647
    :goto_0
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    return v3

    :catchall_0
    move-exception p1

    move-object v0, v1

    goto :goto_2

    :catch_0
    move-exception p1

    move-object v0, v1

    goto :goto_1

    :catchall_1
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p1

    :goto_1
    :try_start_2
    const-string p2, "BackupImpl"

    const-string v1, "setWallpaperByStream"

    .line 644
    invoke-static {p2, v1, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const/4 p1, 0x0

    .line 647
    invoke-static {v0}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    return p1

    :goto_2
    invoke-static {v0}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 648
    throw p1
.end method

.method private fS(Ljava/lang/String;)Z
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 296
    iget-object v0, p0, Ldef/axl;->ceu:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "mimikko_note.db"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private fT(Ljava/lang/String;)Z
    .locals 2

    .line 445
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "webp"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const-string v0, "png"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method private fU(Ljava/lang/String;)Z
    .locals 7

    const-string v0, ".version."

    .line 456
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 457
    iget-object v1, p0, Ldef/axl;->cez:Ljava/util/HashMap;

    const/4 v2, 0x0

    aget-object v3, v0, v2

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/axl$a;

    const/4 v3, 0x1

    .line 459
    :try_start_0
    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v4, "BackupImpl"

    .line 461
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "checkBackupDbFilesIsLegal "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v1, :cond_0

    .line 464
    invoke-virtual {v1, v2}, Ldef/axl$a;->dm(Z)V

    return v2

    :cond_0
    const/4 v0, -0x1

    :goto_0
    if-eqz v1, :cond_1

    .line 469
    invoke-static {v1}, Ldef/axl$a;->a(Ldef/axl$a;)Ljava/io/File;

    move-result-object v4

    invoke-direct {p0, v4}, Ldef/axl;->R(Ljava/io/File;)I

    move-result v4

    if-le v0, v4, :cond_1

    .line 472
    invoke-virtual {v1, v2}, Ldef/axl$a;->dm(Z)V

    const-string v1, "BackupImpl"

    .line 473
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " version \u7248\u672c\u592a\u4f4e \u65e0\u6cd5\u6062\u590d\uff01currentVersion = "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " backupVersion = "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 474
    new-instance p1, Ldef/-$$Lambda$axl$zsUi9nV61mTq66zjqWDPJUVRXcg;

    invoke-direct {p1, p0}, Ldef/-$$Lambda$axl$zsUi9nV61mTq66zjqWDPJUVRXcg;-><init>(Ldef/axl;)V

    invoke-static {p1}, Ldef/bhp;->F(Ljava/lang/Runnable;)V

    return v2

    :cond_1
    return v3
.end method

.method private i(Ljava/io/File;Ljava/lang/String;)Z
    .locals 10

    const/4 v0, 0x0

    .line 485
    :try_start_0
    invoke-static {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->openOrCreateDatabase(Ljava/io/File;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v1, p1

    move-object v2, p2

    .line 486
    :try_start_1
    invoke-virtual/range {v1 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v0, 0x1

    .line 496
    invoke-static {p1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 497
    invoke-static {p2}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    return v0

    :catchall_0
    move-exception p2

    goto :goto_1

    :catch_0
    move-exception p2

    goto :goto_0

    :catchall_1
    move-exception p2

    move-object p1, v0

    goto :goto_1

    :catch_1
    move-exception p2

    move-object p1, v0

    :goto_0
    :try_start_2
    const-string v1, "BackupImpl"

    .line 493
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5907\u4efd\u7684\u6570\u636e\u5e93\u6709\u95ee\u9898 \u8bfb\u53d6\u4e0d\u4e86\uff08\u51fa\u73b0\u5728Android9.0 SQLite WAL\u6a21\u5f0f\u5f00\u542f\u7684\u5907\u4efd\uff09 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 p2, 0x0

    .line 496
    invoke-static {p1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 497
    invoke-static {v0}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    return p2

    .line 496
    :goto_1
    invoke-static {p1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 497
    invoke-static {v0}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 498
    throw p2
.end method

.method public static synthetic lambda$zsUi9nV61mTq66zjqWDPJUVRXcg(Ldef/axl;)V
    .locals 0

    invoke-direct {p0}, Ldef/axl;->agp()V

    return-void
.end method

.method private u(Landroid/content/Context;I)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 165
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 166
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/shared_prefs/%s"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    and-int/lit8 v2, p2, 0x1

    if-eqz v2, :cond_0

    .line 168
    iget-object v2, p0, Ldef/axl;->ceu:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 169
    invoke-virtual {p1, v3}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    and-int/lit8 v2, p2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    .line 173
    iget-object v2, p0, Ldef/axl;->cev:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 174
    new-instance v6, Ljava/io/File;

    new-array v7, v4, [Ljava/lang/Object;

    aput-object v5, v7, v3

    invoke-static {v1, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    and-int/lit8 v2, p2, 0x8

    if-eqz v2, :cond_3

    .line 178
    iget-object v2, p0, Ldef/axl;->cex:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const-string v6, ".db"

    .line 179
    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 180
    invoke-virtual {p1, v5}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 182
    :cond_2
    new-instance v6, Ljava/io/File;

    new-array v7, v4, [Ljava/lang/Object;

    aput-object v5, v7, v3

    invoke-static {v1, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    and-int/lit8 p1, p2, 0x4

    if-eqz p1, :cond_4

    .line 187
    iget-object p1, p0, Ldef/axl;->cew:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 188
    new-instance v2, Ljava/io/File;

    new-array v5, v4, [Ljava/lang/Object;

    aput-object p2, v5, v3

    invoke-static {v1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v2, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_4
    const-string p1, "BackupImpl"

    .line 191
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "initBackupFileList "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method a(Ljava/lang/String;Landroid/net/Uri;I)Z
    .locals 8

    .line 114
    iget-object v0, p0, Ldef/axl;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0, p3}, Ldef/axl;->u(Landroid/content/Context;I)Ljava/util/List;

    move-result-object v0

    const-string v1, ""

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 120
    :try_start_0
    invoke-static {p2}, Ldef/bgv;->A(Landroid/net/Uri;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 121
    iget-object v4, p0, Ldef/axl;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "w"

    invoke-virtual {v4, p2, v5}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-eqz p2, :cond_0

    .line 123
    :try_start_1
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v7, v4

    move-object v4, v1

    move-object v1, v7

    goto :goto_0

    :catchall_0
    move-exception p1

    move-object v1, v2

    goto/16 :goto_4

    :catch_0
    move-exception p1

    move-object p3, p2

    move-object p2, v2

    goto :goto_2

    .line 143
    :cond_0
    invoke-static {v2}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 144
    invoke-static {v2}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 145
    invoke-static {p2}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    return v3

    .line 128
    :cond_1
    :try_start_2
    iget-object v4, p0, Ldef/axl;->mContext:Landroid/content/Context;

    invoke-static {v4, p2}, Ldef/bgv;->k(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p2
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_4
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 129
    :try_start_3
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    move-object v4, p2

    move-object p2, v2

    .line 131
    :goto_0
    :try_start_4
    new-instance v5, Ljava/util/zip/ZipOutputStream;

    new-instance v6, Ljava/io/BufferedOutputStream;

    invoke-direct {v6, v1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v5, v6}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 133
    :try_start_5
    invoke-direct {p0, v5, p1, p3}, Ldef/axl;->a(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;I)V

    .line 135
    invoke-direct {p0, v5, p3}, Ldef/axl;->a(Ljava/util/zip/ZipOutputStream;I)V

    .line 137
    invoke-direct {p0, v5, v0, v3}, Ldef/axl;->a(Ljava/util/zip/ZipOutputStream;Ljava/util/List;Z)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    const/4 v3, 0x1

    .line 143
    invoke-static {v5}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 144
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 145
    invoke-static {p2}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    goto :goto_3

    :catchall_1
    move-exception p1

    move-object v2, v5

    goto :goto_4

    :catch_1
    move-exception p1

    move-object p3, p2

    move-object p2, v1

    move-object v1, v4

    move-object v2, v5

    goto :goto_2

    :catchall_2
    move-exception p1

    goto :goto_4

    :catch_2
    move-exception p1

    move-object p3, p2

    move-object p2, v1

    move-object v1, v4

    goto :goto_2

    :catch_3
    move-exception p1

    move-object v1, p2

    goto :goto_1

    :catchall_3
    move-exception p1

    move-object p2, v2

    move-object v1, p2

    goto :goto_4

    :catch_4
    move-exception p1

    :goto_1
    move-object p2, v2

    move-object p3, p2

    :goto_2
    :try_start_6
    const-string v0, "BackupImpl"

    const-string v4, "Failed to create backup"

    .line 140
    invoke-static {v0, v4, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 141
    invoke-static {v1}, Ldef/bgw;->deleteFile(Ljava/lang/String;)Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 143
    invoke-static {v2}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 144
    invoke-static {p2}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 145
    invoke-static {p3}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    :goto_3
    return v3

    :catchall_4
    move-exception p1

    move-object v1, p2

    move-object p2, p3

    .line 143
    :goto_4
    invoke-static {v2}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 144
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 145
    invoke-static {p2}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 146
    throw p1
.end method

.method ago()Ldef/axm;
    .locals 8

    const/4 v0, 0x0

    .line 588
    :try_start_0
    iget-object v1, p0, Ldef/axl;->mUri:Landroid/net/Uri;

    invoke-static {v1}, Ldef/bgv;->A(Landroid/net/Uri;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 589
    iget-object v1, p0, Ldef/axl;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Ldef/axl;->mUri:Landroid/net/Uri;

    const-string v3, "r"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 590
    :try_start_1
    new-instance v2, Ljava/io/FileInputStream;

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    move-object v3, v1

    move-object v1, v0

    goto/16 :goto_4

    :catch_0
    move-exception v2

    move-object v3, v1

    move-object v1, v0

    goto/16 :goto_2

    .line 592
    :cond_0
    :try_start_2
    iget-object v1, p0, Ldef/axl;->mContext:Landroid/content/Context;

    iget-object v2, p0, Ldef/axl;->mUri:Landroid/net/Uri;

    invoke-static {v1, v2}, Ldef/bgv;->k(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    .line 593
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    move-object v1, v0

    .line 595
    :goto_0
    :try_start_3
    new-instance v3, Ljava/util/zip/ZipInputStream;

    invoke-direct {v3, v2}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 597
    :cond_1
    :try_start_4
    invoke-virtual {v3}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    const-string v4, "lcbkp"

    .line 601
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 602
    invoke-direct {p0, v3}, Ldef/axl;->convertStreamToString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/axm;->fW(Ljava/lang/String;)Ldef/axm;

    move-result-object v0

    iput-object v0, p0, Ldef/axl;->ceB:Ldef/axm;
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 609
    :goto_1
    invoke-static {v3}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 610
    invoke-static {v2}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 611
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object v7, v2

    move-object v2, v0

    move-object v0, v3

    move-object v3, v1

    move-object v1, v7

    goto :goto_4

    :catch_1
    move-exception v0

    move-object v7, v2

    move-object v2, v0

    move-object v0, v3

    move-object v3, v1

    move-object v1, v7

    goto :goto_2

    :catchall_2
    move-exception v3

    move-object v7, v3

    move-object v3, v1

    move-object v1, v2

    move-object v2, v7

    goto :goto_4

    :catch_2
    move-exception v3

    move-object v7, v3

    move-object v3, v1

    move-object v1, v2

    move-object v2, v7

    goto :goto_2

    :catchall_3
    move-exception v2

    move-object v1, v0

    move-object v3, v1

    goto :goto_4

    :catch_3
    move-exception v2

    move-object v1, v0

    move-object v3, v1

    :goto_2
    :try_start_5
    const-string v4, "BackupImpl"

    .line 607
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getMeta "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 609
    invoke-static {v0}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 610
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 611
    invoke-static {v3}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 613
    :goto_3
    iget-object v0, p0, Ldef/axl;->ceB:Ldef/axm;

    return-object v0

    :catchall_4
    move-exception v2

    .line 609
    :goto_4
    invoke-static {v0}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 610
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 611
    invoke-static {v3}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 612
    throw v2
.end method

.method fO(Ljava/lang/String;)V
    .locals 1

    .line 94
    iget-object v0, p0, Ldef/axl;->ceu:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method fP(Ljava/lang/String;)V
    .locals 1

    .line 98
    iget-object v0, p0, Ldef/axl;->cev:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method fQ(Ljava/lang/String;)V
    .locals 1

    .line 102
    iget-object v0, p0, Ldef/axl;->cew:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method fR(Ljava/lang/String;)V
    .locals 1

    .line 106
    iget-object v0, p0, Ldef/axl;->cex:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getUri()Landroid/net/Uri;
    .locals 1

    .line 90
    iget-object v0, p0, Ldef/axl;->mUri:Landroid/net/Uri;

    return-object v0
.end method

.method kK(I)Z
    .locals 9

    .line 300
    iput p1, p0, Ldef/axl;->ceA:I

    .line 301
    invoke-direct {p0}, Ldef/axl;->agn()Ljava/util/HashMap;

    move-result-object p1

    iput-object p1, p0, Ldef/axl;->cez:Ljava/util/HashMap;

    .line 302
    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Ldef/axl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "database_temp"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 308
    :try_start_0
    iget-object v1, p0, Ldef/axl;->mUri:Landroid/net/Uri;

    invoke-static {v1}, Ldef/bgv;->A(Landroid/net/Uri;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 309
    iget-object v1, p0, Ldef/axl;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v3, p0, Ldef/axl;->mUri:Landroid/net/Uri;

    const-string v4, "r"

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-eqz v1, :cond_0

    .line 311
    :try_start_1
    new-instance v3, Ljava/io/FileInputStream;

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    move-object v3, v0

    goto/16 :goto_3

    :catch_0
    move-exception v2

    move-object v4, v0

    goto/16 :goto_4

    .line 359
    :cond_0
    invoke-static {v0}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 360
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 361
    invoke-static {v0}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    return v2

    .line 316
    :cond_1
    :try_start_2
    iget-object v1, p0, Ldef/axl;->mContext:Landroid/content/Context;

    iget-object v3, p0, Ldef/axl;->mUri:Landroid/net/Uri;

    invoke-static {v1, v3}, Ldef/bgv;->k(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    .line 317
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    move-object v1, v0

    .line 319
    :goto_0
    :try_start_3
    new-instance v4, Ljava/util/zip/ZipInputStream;

    invoke-direct {v4, v3}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 322
    :try_start_4
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 323
    invoke-static {p1}, Ldef/bgw;->deleteFile(Ljava/io/File;)Z

    .line 325
    :cond_2
    invoke-static {p1}, Ldef/bgw;->Z(Ljava/io/File;)Z

    const-string v0, "BackupImpl"

    .line 326
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "temp files path is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 328
    invoke-direct {p0}, Ldef/axl;->agl()Ljava/util/HashMap;

    move-result-object v0

    .line 329
    :cond_3
    :goto_1
    invoke-virtual {v4}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v5

    if-eqz v5, :cond_7

    .line 330
    invoke-virtual {v5}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "lcbkp"

    .line 331
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    const-string v5, "BackupImpl"

    const-string v6, "restore: FILE_NAME"

    .line 332
    invoke-static {v5, v6}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 333
    :cond_4
    invoke-direct {p0}, Ldef/axl;->agk()Z

    move-result v6

    if-eqz v6, :cond_5

    const-string v6, ".version."

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 334
    invoke-direct {p0, v5}, Ldef/axl;->fU(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 335
    invoke-static {p1}, Ldef/bgw;->deleteFile(Ljava/io/File;)Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 359
    invoke-static {v3}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 360
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 361
    invoke-static {v4}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    return v2

    .line 339
    :cond_5
    :try_start_5
    invoke-direct {p0, p1, v5, v4}, Ldef/axl;->a(Ljava/io/File;Ljava/lang/String;Ljava/io/InputStream;)Ljava/io/File;

    move-result-object v6

    if-nez v6, :cond_6

    const-string v6, "BackupImpl"

    .line 342
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u7528\u6237\u5e76\u672a\u9009\u62e9\u6062\u590d "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 346
    :cond_6
    invoke-direct {p0}, Ldef/axl;->agk()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-direct {p0, v6, v5, v0}, Ldef/axl;->a(Ljava/io/File;Ljava/lang/String;Ljava/util/HashMap;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 347
    invoke-static {p1}, Ldef/bgw;->deleteFile(Ljava/io/File;)Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 359
    invoke-static {v3}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 360
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 361
    invoke-static {v4}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    return v2

    .line 352
    :cond_7
    :try_start_6
    invoke-direct {p0}, Ldef/axl;->agm()V

    .line 354
    invoke-direct {p0, p1}, Ldef/axl;->S(Ljava/io/File;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 359
    invoke-static {v3}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    goto :goto_5

    :catchall_1
    move-exception p1

    goto :goto_6

    :catch_1
    move-exception v2

    goto :goto_2

    :catchall_2
    move-exception p1

    move-object v4, v0

    goto :goto_6

    :catch_2
    move-exception v2

    move-object v4, v0

    :goto_2
    move-object v0, v3

    goto :goto_4

    :catchall_3
    move-exception p1

    move-object v1, v0

    move-object v3, v1

    :goto_3
    move-object v4, v3

    goto :goto_6

    :catch_3
    move-exception v2

    move-object v1, v0

    move-object v4, v1

    :goto_4
    :try_start_7
    const-string v3, "BackupImpl"

    .line 356
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "checkBackupDbFilesIsLegal "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 357
    invoke-static {p1}, Ldef/bgw;->deleteFile(Ljava/io/File;)Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 359
    invoke-static {v0}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 360
    :goto_5
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 361
    invoke-static {v4}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    const/4 p1, 0x1

    return p1

    :catchall_4
    move-exception p1

    move-object v3, v0

    .line 359
    :goto_6
    invoke-static {v3}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 360
    invoke-static {v1}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 361
    invoke-static {v4}, Ldef/bgy;->b(Ljava/io/Closeable;)V

    .line 362
    throw p1
.end method
