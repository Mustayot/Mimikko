.class public final Ldef/hl$a;
.super Ldef/aah;
.source "LauncherLogProto.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/hl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/hl$a$a;,
        Ldef/hl$a$b;,
        Ldef/hl$a$c;,
        Ldef/hl$a$d;
    }
.end annotation


# static fields
.field private static volatile akE:[Ldef/hl$a;


# instance fields
.field public akF:I

.field public akG:I

.field public akH:I

.field public akI:Z

.field public type:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 493
    invoke-direct {p0}, Ldef/aah;-><init>()V

    .line 494
    invoke-virtual {p0}, Ldef/hl$a;->sJ()Ldef/hl$a;

    return-void
.end method

.method public static k(Ldef/zy;)Ldef/hl$a;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 636
    new-instance v0, Ldef/hl$a;

    invoke-direct {v0}, Ldef/hl$a;-><init>()V

    invoke-virtual {v0, p0}, Ldef/hl$a;->j(Ldef/zy;)Ldef/hl$a;

    move-result-object p0

    return-object p0
.end method

.method public static l([B)Ldef/hl$a;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/aaf;
        }
    .end annotation

    .line 630
    new-instance v0, Ldef/hl$a;

    invoke-direct {v0}, Ldef/hl$a;-><init>()V

    invoke-static {v0, p0}, Ldef/aah;->a(Ldef/aah;[B)Ldef/aah;

    move-result-object p0

    check-cast p0, Ldef/hl$a;

    return-object p0
.end method

.method public static sI()[Ldef/hl$a;
    .locals 2

    .line 467
    sget-object v0, Ldef/hl$a;->akE:[Ldef/hl$a;

    if-nez v0, :cond_1

    .line 468
    sget-object v0, Ldef/aae;->aZP:Ljava/lang/Object;

    monitor-enter v0

    .line 470
    :try_start_0
    sget-object v1, Ldef/hl$a;->akE:[Ldef/hl$a;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 471
    new-array v1, v1, [Ldef/hl$a;

    sput-object v1, Ldef/hl$a;->akE:[Ldef/hl$a;

    .line 473
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 475
    :cond_1
    :goto_0
    sget-object v0, Ldef/hl$a;->akE:[Ldef/hl$a;

    return-object v0
.end method


# virtual methods
.method public a(Ldef/zz;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 510
    iget v0, p0, Ldef/hl$a;->type:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 511
    iget v1, p0, Ldef/hl$a;->type:I

    invoke-virtual {p1, v0, v1}, Ldef/zz;->aD(II)V

    .line 513
    :cond_0
    iget v0, p0, Ldef/hl$a;->akF:I

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    .line 514
    iget v1, p0, Ldef/hl$a;->akF:I

    invoke-virtual {p1, v0, v1}, Ldef/zz;->aD(II)V

    .line 516
    :cond_1
    iget v0, p0, Ldef/hl$a;->akG:I

    if-eqz v0, :cond_2

    const/4 v0, 0x3

    .line 517
    iget v1, p0, Ldef/hl$a;->akG:I

    invoke-virtual {p1, v0, v1}, Ldef/zz;->aD(II)V

    .line 519
    :cond_2
    iget v0, p0, Ldef/hl$a;->akH:I

    if-eqz v0, :cond_3

    const/4 v0, 0x4

    .line 520
    iget v1, p0, Ldef/hl$a;->akH:I

    invoke-virtual {p1, v0, v1}, Ldef/zz;->aD(II)V

    .line 522
    :cond_3
    iget-boolean v0, p0, Ldef/hl$a;->akI:Z

    if-eqz v0, :cond_4

    const/4 v0, 0x5

    .line 523
    iget-boolean v1, p0, Ldef/hl$a;->akI:Z

    invoke-virtual {p1, v0, v1}, Ldef/zz;->g(IZ)V

    .line 525
    :cond_4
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

    .line 426
    invoke-virtual {p0, p1}, Ldef/hl$a;->j(Ldef/zy;)Ldef/hl$a;

    move-result-object p1

    return-object p1
.end method

.method public j(Ldef/zy;)Ldef/hl$a;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 559
    :cond_0
    :goto_0
    invoke-virtual {p1}, Ldef/zy;->IR()I

    move-result v0

    if-eqz v0, :cond_6

    const/16 v1, 0x8

    if-eq v0, v1, :cond_5

    const/16 v1, 0x10

    if-eq v0, v1, :cond_4

    const/16 v1, 0x18

    if-eq v0, v1, :cond_3

    const/16 v1, 0x20

    if-eq v0, v1, :cond_2

    const/16 v1, 0x28

    if-eq v0, v1, :cond_1

    .line 564
    invoke-static {p1, v0}, Ldef/aak;->b(Ldef/zy;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 621
    :cond_1
    invoke-virtual {p1}, Ldef/zy;->IY()Z

    move-result v0

    iput-boolean v0, p0, Ldef/hl$a;->akI:Z

    goto :goto_0

    .line 608
    :cond_2
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 615
    :pswitch_0
    iput v0, p0, Ldef/hl$a;->akH:I

    goto :goto_0

    .line 595
    :cond_3
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    packed-switch v0, :pswitch_data_1

    goto :goto_0

    .line 602
    :pswitch_1
    iput v0, p0, Ldef/hl$a;->akG:I

    goto :goto_0

    .line 581
    :cond_4
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    packed-switch v0, :pswitch_data_2

    goto :goto_0

    .line 589
    :pswitch_2
    iput v0, p0, Ldef/hl$a;->akF:I

    goto :goto_0

    .line 570
    :cond_5
    invoke-virtual {p1}, Ldef/zy;->IV()I

    move-result v0

    packed-switch v0, :pswitch_data_3

    goto :goto_0

    .line 575
    :pswitch_3
    iput v0, p0, Ldef/hl$a;->type:I

    goto :goto_0

    :cond_6
    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x0
        :pswitch_3
        :pswitch_3
        :pswitch_3
    .end packed-switch
.end method

.method protected rK()I
    .locals 3

    .line 530
    invoke-super {p0}, Ldef/aah;->rK()I

    move-result v0

    .line 531
    iget v1, p0, Ldef/hl$a;->type:I

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    .line 532
    iget v2, p0, Ldef/hl$a;->type:I

    .line 533
    invoke-static {v1, v2}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 535
    :cond_0
    iget v1, p0, Ldef/hl$a;->akF:I

    if-eqz v1, :cond_1

    const/4 v1, 0x2

    .line 536
    iget v2, p0, Ldef/hl$a;->akF:I

    .line 537
    invoke-static {v1, v2}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 539
    :cond_1
    iget v1, p0, Ldef/hl$a;->akG:I

    if-eqz v1, :cond_2

    const/4 v1, 0x3

    .line 540
    iget v2, p0, Ldef/hl$a;->akG:I

    .line 541
    invoke-static {v1, v2}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 543
    :cond_2
    iget v1, p0, Ldef/hl$a;->akH:I

    if-eqz v1, :cond_3

    const/4 v1, 0x4

    .line 544
    iget v2, p0, Ldef/hl$a;->akH:I

    .line 545
    invoke-static {v1, v2}, Ldef/zz;->aJ(II)I

    move-result v1

    add-int/2addr v0, v1

    .line 547
    :cond_3
    iget-boolean v1, p0, Ldef/hl$a;->akI:Z

    if-eqz v1, :cond_4

    const/4 v1, 0x5

    .line 548
    iget-boolean v2, p0, Ldef/hl$a;->akI:Z

    .line 549
    invoke-static {v1, v2}, Ldef/zz;->h(IZ)I

    move-result v1

    add-int/2addr v0, v1

    :cond_4
    return v0
.end method

.method public sJ()Ldef/hl$a;
    .locals 1

    const/4 v0, 0x0

    .line 498
    iput v0, p0, Ldef/hl$a;->type:I

    .line 499
    iput v0, p0, Ldef/hl$a;->akF:I

    .line 500
    iput v0, p0, Ldef/hl$a;->akG:I

    .line 501
    iput v0, p0, Ldef/hl$a;->akH:I

    .line 502
    iput-boolean v0, p0, Ldef/hl$a;->akI:Z

    const/4 v0, -0x1

    .line 503
    iput v0, p0, Ldef/hl$a;->aZR:I

    return-object p0
.end method
