.class public final Ldef/hf$d;
.super Ldef/aah;
.source "LauncherDumpProto.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/hf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# static fields
.field private static volatile afx:[Ldef/hf$d;


# instance fields
.field public afy:[Ldef/hf$b;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 335
    invoke-direct {p0}, Ldef/aah;-><init>()V

    .line 336
    invoke-virtual {p0}, Ldef/hf$d;->rM()Ldef/hf$d;

    return-void
.end method

.method public static e(Ldef/zy;)Ldef/hf$d;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 421
    new-instance v0, Ldef/hf$d;

    invoke-direct {v0}, Ldef/hf$d;-><init>()V

    invoke-virtual {v0, p0}, Ldef/hf$d;->d(Ldef/zy;)Ldef/hf$d;

    move-result-object p0

    return-object p0
.end method

.method public static i([B)Ldef/hf$d;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/aaf;
        }
    .end annotation

    .line 415
    new-instance v0, Ldef/hf$d;

    invoke-direct {v0}, Ldef/hf$d;-><init>()V

    invoke-static {v0, p0}, Ldef/aah;->a(Ldef/aah;[B)Ldef/aah;

    move-result-object p0

    check-cast p0, Ldef/hf$d;

    return-object p0
.end method

.method public static rL()[Ldef/hf$d;
    .locals 2

    .line 321
    sget-object v0, Ldef/hf$d;->afx:[Ldef/hf$d;

    if-nez v0, :cond_1

    .line 322
    sget-object v0, Ldef/aae;->aZP:Ljava/lang/Object;

    monitor-enter v0

    .line 324
    :try_start_0
    sget-object v1, Ldef/hf$d;->afx:[Ldef/hf$d;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 325
    new-array v1, v1, [Ldef/hf$d;

    sput-object v1, Ldef/hf$d;->afx:[Ldef/hf$d;

    .line 327
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 329
    :cond_1
    :goto_0
    sget-object v0, Ldef/hf$d;->afx:[Ldef/hf$d;

    return-object v0
.end method


# virtual methods
.method public a(Ldef/zz;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 348
    iget-object v0, p0, Ldef/hf$d;->afy:[Ldef/hf$b;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/hf$d;->afy:[Ldef/hf$b;

    array-length v0, v0

    if-lez v0, :cond_1

    const/4 v0, 0x0

    .line 349
    :goto_0
    iget-object v1, p0, Ldef/hf$d;->afy:[Ldef/hf$b;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 350
    iget-object v1, p0, Ldef/hf$d;->afy:[Ldef/hf$b;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    .line 352
    invoke-virtual {p1, v2, v1}, Ldef/zz;->b(ILdef/aah;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 356
    :cond_1
    invoke-super {p0, p1}, Ldef/aah;->a(Ldef/zz;)V

    return-void
.end method

.method public synthetic c(Ldef/zy;)Ldef/aah;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 315
    invoke-virtual {p0, p1}, Ldef/hf$d;->d(Ldef/zy;)Ldef/hf$d;

    move-result-object p1

    return-object p1
.end method

.method public d(Ldef/zy;)Ldef/hf$d;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 379
    :cond_0
    :goto_0
    invoke-virtual {p1}, Ldef/zy;->IR()I

    move-result v0

    if-eqz v0, :cond_5

    const/16 v1, 0xa

    if-eq v0, v1, :cond_1

    .line 384
    invoke-static {p1, v0}, Ldef/aak;->b(Ldef/zy;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 391
    :cond_1
    invoke-static {p1, v1}, Ldef/aak;->c(Ldef/zy;I)I

    move-result v0

    .line 392
    iget-object v1, p0, Ldef/hf$d;->afy:[Ldef/hf$b;

    const/4 v2, 0x0

    if-nez v1, :cond_2

    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    iget-object v1, p0, Ldef/hf$d;->afy:[Ldef/hf$b;

    array-length v1, v1

    :goto_1
    add-int/2addr v0, v1

    .line 393
    new-array v0, v0, [Ldef/hf$b;

    if-eqz v1, :cond_3

    .line 396
    iget-object v3, p0, Ldef/hf$d;->afy:[Ldef/hf$b;

    invoke-static {v3, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 398
    :cond_3
    :goto_2
    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_4

    .line 399
    new-instance v2, Ldef/hf$b;

    invoke-direct {v2}, Ldef/hf$b;-><init>()V

    aput-object v2, v0, v1

    .line 400
    aget-object v2, v0, v1

    invoke-virtual {p1, v2}, Ldef/zy;->a(Ldef/aah;)V

    .line 401
    invoke-virtual {p1}, Ldef/zy;->IR()I

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 404
    :cond_4
    new-instance v2, Ldef/hf$b;

    invoke-direct {v2}, Ldef/hf$b;-><init>()V

    aput-object v2, v0, v1

    .line 405
    aget-object v1, v0, v1

    invoke-virtual {p1, v1}, Ldef/zy;->a(Ldef/aah;)V

    .line 406
    iput-object v0, p0, Ldef/hf$d;->afy:[Ldef/hf$b;

    goto :goto_0

    :cond_5
    return-object p0
.end method

.method protected rK()I
    .locals 4

    .line 361
    invoke-super {p0}, Ldef/aah;->rK()I

    move-result v0

    .line 362
    iget-object v1, p0, Ldef/hf$d;->afy:[Ldef/hf$b;

    if-eqz v1, :cond_1

    iget-object v1, p0, Ldef/hf$d;->afy:[Ldef/hf$b;

    array-length v1, v1

    if-lez v1, :cond_1

    const/4 v1, 0x0

    .line 363
    :goto_0
    iget-object v2, p0, Ldef/hf$d;->afy:[Ldef/hf$b;

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 364
    iget-object v2, p0, Ldef/hf$d;->afy:[Ldef/hf$b;

    aget-object v2, v2, v1

    if-eqz v2, :cond_0

    const/4 v3, 0x1

    .line 367
    invoke-static {v3, v2}, Ldef/zz;->d(ILdef/aah;)I

    move-result v2

    add-int/2addr v0, v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public rM()Ldef/hf$d;
    .locals 1

    .line 340
    invoke-static {}, Ldef/hf$b;->rI()[Ldef/hf$b;

    move-result-object v0

    iput-object v0, p0, Ldef/hf$d;->afy:[Ldef/hf$b;

    const/4 v0, -0x1

    .line 341
    iput v0, p0, Ldef/hf$d;->aZR:I

    return-object p0
.end method
