.class public Ldef/amp;
.super Ljava/lang/Object;
.source "DownloadTask.java"

# interfaces
.implements Ldef/amm;
.implements Ldef/amm$b;
.implements Ldef/amq$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/amp$a;
    }
.end annotation


# static fields
.field public static final buK:I = 0xa


# instance fields
.field private final buR:Ldef/ann;

.field private final buS:Ldef/ann$a;

.field private buT:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldef/amm$a;",
            ">;"
        }
    .end annotation
.end field

.field private buU:Ljava/lang/String;

.field private buV:Z

.field private buW:Lcom/liulishuo/filedownloader/model/FileDownloadHeader;

.field private buX:Ldef/amx;

.field private buY:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private buZ:I

.field private bva:Z

.field private bvb:Z

.field private bvc:I

.field private bvd:I

.field private bve:Z

.field volatile bvf:I

.field private bvg:Z

.field private final bvh:Ljava/lang/Object;

.field private final bvi:Ljava/lang/Object;

.field private volatile bvj:Z

.field private mId:I

.field private mPath:Ljava/lang/String;

.field private mTag:Ljava/lang/Object;

.field private final mUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 56
    iput v0, p0, Ldef/amp;->buZ:I

    .line 63
    iput-boolean v0, p0, Ldef/amp;->bva:Z

    .line 65
    iput-boolean v0, p0, Ldef/amp;->bvb:Z

    const/16 v1, 0x64

    .line 68
    iput v1, p0, Ldef/amp;->bvc:I

    const/16 v1, 0xa

    .line 69
    iput v1, p0, Ldef/amp;->bvd:I

    .line 71
    iput-boolean v0, p0, Ldef/amp;->bve:Z

    .line 73
    iput v0, p0, Ldef/amp;->bvf:I

    .line 74
    iput-boolean v0, p0, Ldef/amp;->bvg:Z

    .line 534
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Ldef/amp;->bvi:Ljava/lang/Object;

    .line 556
    iput-boolean v0, p0, Ldef/amp;->bvj:Z

    .line 77
    iput-object p1, p0, Ldef/amp;->mUrl:Ljava/lang/String;

    .line 78
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/amp;->bvh:Ljava/lang/Object;

    .line 79
    new-instance p1, Ldef/amq;

    iget-object v0, p0, Ldef/amp;->bvh:Ljava/lang/Object;

    invoke-direct {p1, p0, v0}, Ldef/amq;-><init>(Ldef/amq$a;Ljava/lang/Object;)V

    .line 81
    iput-object p1, p0, Ldef/amp;->buR:Ldef/ann;

    .line 82
    iput-object p1, p0, Ldef/amp;->buS:Ldef/ann$a;

    return-void
.end method

.method private Sn()I
    .locals 4

    .line 312
    invoke-virtual {p0}, Ldef/amp;->Ry()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 313
    invoke-virtual {p0}, Ldef/amp;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 314
    new-instance v0, Ljava/lang/IllegalStateException;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 317
    invoke-virtual {p0}, Ldef/amp;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v2, "This task is running %d, if you want to start the same task, please create a new one by FileDownloader.create"

    .line 315
    invoke-static {v2, v1}, Ldef/apf;->h(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 319
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "This task is dirty to restart, If you want to reuse this task, please invoke #reuse method manually and retry to restart again."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/amp;->buR:Ldef/ann;

    .line 321
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 325
    :cond_1
    invoke-virtual {p0}, Ldef/amp;->Rz()Z

    move-result v0

    if-nez v0, :cond_2

    .line 326
    invoke-virtual {p0}, Ldef/amp;->Sd()V

    .line 329
    :cond_2
    iget-object v0, p0, Ldef/amp;->buR:Ldef/ann;

    invoke-interface {v0}, Ldef/ann;->St()V

    .line 331
    invoke-virtual {p0}, Ldef/amp;->getId()I

    move-result v0

    return v0
.end method

.method private So()V
    .locals 2

    .line 537
    iget-object v0, p0, Ldef/amp;->buW:Lcom/liulishuo/filedownloader/model/FileDownloadHeader;

    if-nez v0, :cond_1

    .line 538
    iget-object v0, p0, Ldef/amp;->bvi:Ljava/lang/Object;

    monitor-enter v0

    .line 539
    :try_start_0
    iget-object v1, p0, Ldef/amp;->buW:Lcom/liulishuo/filedownloader/model/FileDownloadHeader;

    if-nez v1, :cond_0

    .line 540
    new-instance v1, Lcom/liulishuo/filedownloader/model/FileDownloadHeader;

    invoke-direct {v1}, Lcom/liulishuo/filedownloader/model/FileDownloadHeader;-><init>()V

    iput-object v1, p0, Ldef/amp;->buW:Lcom/liulishuo/filedownloader/model/FileDownloadHeader;

    .line 542
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic a(Ldef/amp;Z)Z
    .locals 0

    .line 35
    iput-boolean p1, p0, Ldef/amp;->bvg:Z

    return p1
.end method


# virtual methods
.method public H(Ljava/lang/String;Ljava/lang/String;)Ldef/amm;
    .locals 1

    .line 201
    invoke-direct {p0}, Ldef/amp;->So()V

    .line 202
    iget-object v0, p0, Ldef/amp;->buW:Lcom/liulishuo/filedownloader/model/FileDownloadHeader;

    invoke-virtual {v0, p1, p2}, Lcom/liulishuo/filedownloader/model/FileDownloadHeader;->add(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public RA()I
    .locals 1

    .line 370
    invoke-virtual {p0}, Ldef/amp;->getId()I

    move-result v0

    return v0
.end method

.method public RB()I
    .locals 1

    .line 380
    iget v0, p0, Ldef/amp;->bvc:I

    return v0
.end method

.method public RC()I
    .locals 1

    .line 385
    iget v0, p0, Ldef/amp;->bvd:I

    return v0
.end method

.method public RD()Z
    .locals 1

    .line 395
    iget-boolean v0, p0, Ldef/amp;->buV:Z

    return v0
.end method

.method public RE()Ljava/lang/String;
    .locals 1

    .line 400
    iget-object v0, p0, Ldef/amp;->buU:Ljava/lang/String;

    return-object v0
.end method

.method public RF()Ldef/amx;
    .locals 1

    .line 410
    iget-object v0, p0, Ldef/amp;->buX:Ldef/amx;

    return-object v0
.end method

.method public RG()I
    .locals 1

    .line 415
    invoke-virtual {p0}, Ldef/amp;->RH()I

    move-result v0

    return v0
.end method

.method public RH()I
    .locals 5

    .line 420
    iget-object v0, p0, Ldef/amp;->buR:Ldef/ann;

    invoke-interface {v0}, Ldef/ann;->Su()J

    move-result-wide v0

    const-wide/32 v2, 0x7fffffff

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const v0, 0x7fffffff

    return v0

    .line 423
    :cond_0
    iget-object v0, p0, Ldef/amp;->buR:Ldef/ann;

    invoke-interface {v0}, Ldef/ann;->Su()J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method public RI()J
    .locals 2

    .line 428
    iget-object v0, p0, Ldef/amp;->buR:Ldef/ann;

    invoke-interface {v0}, Ldef/ann;->Su()J

    move-result-wide v0

    return-wide v0
.end method

.method public RJ()I
    .locals 1

    .line 433
    invoke-virtual {p0}, Ldef/amp;->RK()I

    move-result v0

    return v0
.end method

.method public RK()I
    .locals 5

    .line 438
    iget-object v0, p0, Ldef/amp;->buR:Ldef/ann;

    invoke-interface {v0}, Ldef/ann;->getTotalBytes()J

    move-result-wide v0

    const-wide/32 v2, 0x7fffffff

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const v0, 0x7fffffff

    return v0

    .line 442
    :cond_0
    iget-object v0, p0, Ldef/amp;->buR:Ldef/ann;

    invoke-interface {v0}, Ldef/ann;->getTotalBytes()J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method public RL()J
    .locals 2

    .line 447
    iget-object v0, p0, Ldef/amp;->buR:Ldef/ann;

    invoke-interface {v0}, Ldef/ann;->getTotalBytes()J

    move-result-wide v0

    return-wide v0
.end method

.method public RM()I
    .locals 1

    .line 452
    iget-object v0, p0, Ldef/amp;->buR:Ldef/ann;

    invoke-interface {v0}, Ldef/ann;->RM()I

    move-result v0

    return v0
.end method

.method public RN()B
    .locals 1

    .line 457
    iget-object v0, p0, Ldef/amp;->buR:Ldef/ann;

    invoke-interface {v0}, Ldef/ann;->RN()B

    move-result v0

    return v0
.end method

.method public RO()Z
    .locals 1

    .line 462
    iget-boolean v0, p0, Ldef/amp;->bve:Z

    return v0
.end method

.method public RP()Ljava/lang/Throwable;
    .locals 1

    .line 467
    invoke-virtual {p0}, Ldef/amp;->RQ()Ljava/lang/Throwable;

    move-result-object v0

    return-object v0
.end method

.method public RQ()Ljava/lang/Throwable;
    .locals 1

    .line 472
    iget-object v0, p0, Ldef/amp;->buR:Ldef/ann;

    invoke-interface {v0}, Ldef/ann;->RQ()Ljava/lang/Throwable;

    move-result-object v0

    return-object v0
.end method

.method public RR()Z
    .locals 1

    .line 477
    iget-object v0, p0, Ldef/amp;->buR:Ldef/ann;

    invoke-interface {v0}, Ldef/ann;->RR()Z

    move-result v0

    return v0
.end method

.method public RS()Z
    .locals 1

    .line 496
    invoke-virtual {p0}, Ldef/amp;->RT()Z

    move-result v0

    return v0
.end method

.method public RT()Z
    .locals 1

    .line 501
    iget-object v0, p0, Ldef/amp;->buR:Ldef/ann;

    invoke-interface {v0}, Ldef/ann;->RT()Z

    move-result v0

    return v0
.end method

.method public RU()I
    .locals 1

    .line 511
    iget v0, p0, Ldef/amp;->buZ:I

    return v0
.end method

.method public RV()I
    .locals 1

    .line 516
    iget-object v0, p0, Ldef/amp;->buR:Ldef/ann;

    invoke-interface {v0}, Ldef/ann;->RV()I

    move-result v0

    return v0
.end method

.method public RW()Z
    .locals 1

    .line 521
    iget-boolean v0, p0, Ldef/amp;->bva:Z

    return v0
.end method

.method public RX()Z
    .locals 1

    .line 526
    iget-object v0, p0, Ldef/amp;->buR:Ldef/ann;

    invoke-interface {v0}, Ldef/ann;->RX()Z

    move-result v0

    return v0
.end method

.method public RY()Z
    .locals 1

    .line 531
    iget-boolean v0, p0, Ldef/amp;->bvb:Z

    return v0
.end method

.method public RZ()Ldef/amm;
    .locals 0

    return-object p0
.end method

.method public Ru()Ldef/amm;
    .locals 1

    const/4 v0, -0x1

    .line 141
    invoke-virtual {p0, v0}, Ldef/amp;->hJ(I)Ldef/amm;

    move-result-object v0

    return-object v0
.end method

.method public Rv()I
    .locals 1

    .line 243
    invoke-virtual {p0}, Ldef/amp;->Rw()Ldef/amm$c;

    move-result-object v0

    invoke-interface {v0}, Ldef/amm$c;->Sk()I

    move-result v0

    return v0
.end method

.method public Rw()Ldef/amm$c;
    .locals 2

    .line 248
    new-instance v0, Ldef/amp$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ldef/amp$a;-><init>(Ldef/amp;Ldef/amp$1;)V

    return-object v0
.end method

.method public Rx()Z
    .locals 4

    .line 253
    invoke-virtual {p0}, Ldef/amp;->isRunning()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const-string v0, "This task[%d] is running, if you want start the same task, please create a new one by FileDownloader#create"

    .line 254
    new-array v1, v1, [Ljava/lang/Object;

    .line 255
    invoke-virtual {p0}, Ldef/amp;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    .line 254
    invoke-static {p0, v0, v1}, Ldef/apc;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    return v2

    .line 259
    :cond_0
    iput v2, p0, Ldef/amp;->bvf:I

    .line 260
    iput-boolean v2, p0, Ldef/amp;->bvg:Z

    .line 261
    iput-boolean v2, p0, Ldef/amp;->bvj:Z

    .line 262
    iget-object v0, p0, Ldef/amp;->buR:Ldef/ann;

    invoke-interface {v0}, Ldef/ann;->reset()V

    return v1
.end method

.method public Ry()Z
    .locals 1

    .line 269
    iget-object v0, p0, Ldef/amp;->buR:Ldef/ann;

    invoke-interface {v0}, Ldef/ann;->RN()B

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public Rz()Z
    .locals 1

    .line 285
    iget v0, p0, Ldef/amp;->bvf:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public Sa()Ldef/ann$a;
    .locals 1

    .line 622
    iget-object v0, p0, Ldef/amp;->buS:Ldef/ann$a;

    return-object v0
.end method

.method public Sb()Z
    .locals 1

    .line 637
    invoke-virtual {p0}, Ldef/amp;->RN()B

    move-result v0

    invoke-static {v0}, Lcom/liulishuo/filedownloader/model/b;->iG(I)Z

    move-result v0

    return v0
.end method

.method public Sc()I
    .locals 1

    .line 642
    iget v0, p0, Ldef/amp;->bvf:I

    return v0
.end method

.method public Sd()V
    .locals 1

    .line 653
    invoke-virtual {p0}, Ldef/amp;->RF()Ldef/amx;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 654
    invoke-virtual {p0}, Ldef/amp;->RF()Ldef/amx;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_0

    .line 656
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    .line 658
    :goto_0
    iput v0, p0, Ldef/amp;->bvf:I

    return-void
.end method

.method public Se()Z
    .locals 1

    .line 597
    iget-boolean v0, p0, Ldef/amp;->bvj:Z

    return v0
.end method

.method public Sf()V
    .locals 1

    const/4 v0, 0x1

    .line 560
    iput-boolean v0, p0, Ldef/amp;->bvj:Z

    return-void
.end method

.method public Sg()V
    .locals 0

    .line 573
    invoke-direct {p0}, Ldef/amp;->Sn()I

    return-void
.end method

.method public Sh()V
    .locals 0

    .line 581
    invoke-direct {p0}, Ldef/amp;->Sn()I

    return-void
.end method

.method public Si()Ljava/lang/Object;
    .locals 1

    .line 586
    iget-object v0, p0, Ldef/amp;->bvh:Ljava/lang/Object;

    return-object v0
.end method

.method public Sj()Z
    .locals 1

    .line 591
    iget-object v0, p0, Ldef/amp;->buT:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/amp;->buT:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public Sp()Lcom/liulishuo/filedownloader/model/FileDownloadHeader;
    .locals 1

    .line 548
    iget-object v0, p0, Ldef/amp;->buW:Lcom/liulishuo/filedownloader/model/FileDownloadHeader;

    return-object v0
.end method

.method public Sq()Ldef/amm$b;
    .locals 0

    return-object p0
.end method

.method public Sr()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ldef/amm$a;",
            ">;"
        }
    .end annotation

    .line 612
    iget-object v0, p0, Ldef/amp;->buT:Ljava/util/ArrayList;

    return-object v0
.end method

.method public a(Ldef/amm$a;)Ldef/amm;
    .locals 0

    .line 171
    invoke-virtual {p0, p1}, Ldef/amp;->b(Ldef/amm$a;)Ldef/amm;

    return-object p0
.end method

.method public a(Ldef/amx;)Ldef/amm;
    .locals 3

    .line 119
    iput-object p1, p0, Ldef/amp;->buX:Ldef/amx;

    .line 121
    sget-boolean v0, Ldef/apc;->bBo:Z

    if-eqz v0, :cond_0

    const-string v0, "setListener %s"

    const/4 v1, 0x1

    .line 122
    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p0, v0, v1}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-object p0
.end method

.method public ag(Ljava/lang/Object;)Ldef/amm;
    .locals 3

    .line 146
    iput-object p1, p0, Ldef/amp;->mTag:Ljava/lang/Object;

    .line 147
    sget-boolean v0, Ldef/apc;->bBo:Z

    if-eqz v0, :cond_0

    const-string v0, "setTag %s"

    const/4 v1, 0x1

    .line 148
    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p0, v0, v1}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-object p0
.end method

.method public b(Ldef/amm$a;)Ldef/amm;
    .locals 1

    .line 178
    iget-object v0, p0, Ldef/amp;->buT:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 179
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldef/amp;->buT:Ljava/util/ArrayList;

    .line 182
    :cond_0
    iget-object v0, p0, Ldef/amp;->buT:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 183
    iget-object v0, p0, Ldef/amp;->buT:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-object p0
.end method

.method public b(Ldef/amx;)Z
    .locals 1

    .line 632
    invoke-virtual {p0}, Ldef/amp;->RF()Ldef/amx;

    move-result-object v0

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public c(Ldef/amm$a;)Z
    .locals 1

    .line 190
    iget-object v0, p0, Ldef/amp;->buT:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/amp;->buT:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public cancel()Z
    .locals 1

    .line 347
    invoke-virtual {p0}, Ldef/amp;->pause()Z

    move-result v0

    return v0
.end method

.method public cg(Z)Ldef/amm;
    .locals 0

    .line 164
    iput-boolean p1, p0, Ldef/amp;->bve:Z

    return-object p0
.end method

.method public ch(Z)Ldef/amm;
    .locals 0

    .line 231
    iput-boolean p1, p0, Ldef/amp;->bva:Z

    return-object p0
.end method

.method public ci(Z)Ldef/amm;
    .locals 0

    .line 237
    iput-boolean p1, p0, Ldef/amp;->bvb:Z

    return-object p0
.end method

.method public do(Ljava/lang/String;)Ldef/amm;
    .locals 1

    const/4 v0, 0x0

    .line 93
    invoke-virtual {p0, p1, v0}, Ldef/amp;->e(Ljava/lang/String;Z)Ldef/amm;

    move-result-object p1

    return-object p1
.end method

.method public dp(Ljava/lang/String;)Ldef/amm;
    .locals 1

    .line 208
    invoke-direct {p0}, Ldef/amp;->So()V

    .line 209
    iget-object v0, p0, Ldef/amp;->buW:Lcom/liulishuo/filedownloader/model/FileDownloadHeader;

    invoke-virtual {v0, p1}, Lcom/liulishuo/filedownloader/model/FileDownloadHeader;->ci(Ljava/lang/String;)V

    return-object p0
.end method

.method public dq(Ljava/lang/String;)Ldef/amm;
    .locals 2

    .line 215
    iget-object v0, p0, Ldef/amp;->buW:Lcom/liulishuo/filedownloader/model/FileDownloadHeader;

    if-nez v0, :cond_1

    .line 216
    iget-object v0, p0, Ldef/amp;->bvi:Ljava/lang/Object;

    monitor-enter v0

    .line 218
    :try_start_0
    iget-object v1, p0, Ldef/amp;->buW:Lcom/liulishuo/filedownloader/model/FileDownloadHeader;

    if-nez v1, :cond_0

    .line 219
    monitor-exit v0

    return-object p0

    .line 221
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 225
    :cond_1
    :goto_0
    iget-object v0, p0, Ldef/amp;->buW:Lcom/liulishuo/filedownloader/model/FileDownloadHeader;

    invoke-virtual {v0, p1}, Lcom/liulishuo/filedownloader/model/FileDownloadHeader;->dD(Ljava/lang/String;)V

    return-object p0
.end method

.method public dr(Ljava/lang/String;)V
    .locals 0

    .line 607
    iput-object p1, p0, Ldef/amp;->buU:Ljava/lang/String;

    return-void
.end method

.method public e(Ljava/lang/String;Z)Ldef/amm;
    .locals 3

    .line 98
    iput-object p1, p0, Ldef/amp;->mPath:Ljava/lang/String;

    .line 99
    sget-boolean v0, Ldef/apc;->bBo:Z

    if-eqz v0, :cond_0

    const-string v0, "setPath %s"

    const/4 v1, 0x1

    .line 100
    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p0, v0, v1}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 103
    :cond_0
    iput-boolean p2, p0, Ldef/amp;->buV:Z

    if-eqz p2, :cond_1

    const/4 p1, 0x0

    .line 109
    iput-object p1, p0, Ldef/amp;->buU:Ljava/lang/String;

    goto :goto_0

    .line 111
    :cond_1
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/amp;->buU:Ljava/lang/String;

    :goto_0
    return-object p0
.end method

.method public free()V
    .locals 1

    .line 565
    iget-object v0, p0, Ldef/amp;->buR:Ldef/ann;

    invoke-interface {v0}, Ldef/ann;->free()V

    .line 566
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/amw;->a(Ldef/amm$b;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 567
    iput-boolean v0, p0, Ldef/amp;->bvj:Z

    :cond_0
    return-void
.end method

.method public g(ILjava/lang/Object;)Ldef/amm;
    .locals 2

    .line 155
    iget-object v0, p0, Ldef/amp;->buY:Landroid/util/SparseArray;

    if-nez v0, :cond_0

    .line 156
    new-instance v0, Landroid/util/SparseArray;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Ldef/amp;->buY:Landroid/util/SparseArray;

    .line 158
    :cond_0
    iget-object v0, p0, Ldef/amp;->buY:Landroid/util/SparseArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-object p0
.end method

.method public getEtag()Ljava/lang/String;
    .locals 1

    .line 506
    iget-object v0, p0, Ldef/amp;->buR:Ldef/ann;

    invoke-interface {v0}, Ldef/ann;->getEtag()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getId()I
    .locals 3

    .line 354
    iget v0, p0, Ldef/amp;->mId:I

    if-eqz v0, :cond_0

    .line 355
    iget v0, p0, Ldef/amp;->mId:I

    return v0

    .line 358
    :cond_0
    iget-object v0, p0, Ldef/amp;->mPath:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Ldef/amp;->mUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 359
    iget-object v0, p0, Ldef/amp;->mUrl:Ljava/lang/String;

    iget-object v1, p0, Ldef/amp;->mPath:Ljava/lang/String;

    iget-boolean v2, p0, Ldef/amp;->buV:Z

    invoke-static {v0, v1, v2}, Ldef/apf;->b(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v0

    iput v0, p0, Ldef/amp;->mId:I

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 390
    iget-object v0, p0, Ldef/amp;->mPath:Ljava/lang/String;

    return-object v0
.end method

.method public getTag()Ljava/lang/Object;
    .locals 1

    .line 482
    iget-object v0, p0, Ldef/amp;->mTag:Ljava/lang/Object;

    return-object v0
.end method

.method public getTag(I)Ljava/lang/Object;
    .locals 1

    .line 487
    iget-object v0, p0, Ldef/amp;->buY:Landroid/util/SparseArray;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/amp;->buY:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public getTargetFilePath()Ljava/lang/String;
    .locals 3

    .line 405
    invoke-virtual {p0}, Ldef/amp;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ldef/amp;->RD()Z

    move-result v1

    invoke-virtual {p0}, Ldef/amp;->RE()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Ldef/apf;->a(Ljava/lang/String;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 375
    iget-object v0, p0, Ldef/amp;->mUrl:Ljava/lang/String;

    return-object v0
.end method

.method public hI(I)Ldef/amm;
    .locals 1

    .line 87
    iget-object v0, p0, Ldef/amp;->buR:Ldef/ann;

    invoke-interface {v0, p1}, Ldef/ann;->hO(I)V

    return-object p0
.end method

.method public hJ(I)Ldef/amm;
    .locals 0

    .line 129
    iput p1, p0, Ldef/amp;->bvc:I

    return-object p0
.end method

.method public hK(I)Ldef/amm;
    .locals 0

    .line 135
    iput p1, p0, Ldef/amp;->bvd:I

    return-object p0
.end method

.method public hL(I)Ldef/amm;
    .locals 0

    .line 195
    iput p1, p0, Ldef/amp;->buZ:I

    return-object p0
.end method

.method public hM(I)Z
    .locals 1

    .line 627
    invoke-virtual {p0}, Ldef/amp;->getId()I

    move-result v0

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public hN(I)V
    .locals 0

    .line 647
    iput p1, p0, Ldef/amp;->bvf:I

    return-void
.end method

.method public isRunning()Z
    .locals 1

    .line 276
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object v0

    invoke-virtual {v0}, Ldef/anh;->To()Ldef/anl;

    move-result-object v0

    invoke-interface {v0, p0}, Ldef/anl;->d(Ldef/amm$b;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    .line 280
    :cond_0
    invoke-virtual {p0}, Ldef/amp;->RN()B

    move-result v0

    invoke-static {v0}, Lcom/liulishuo/filedownloader/model/b;->iH(I)Z

    move-result v0

    return v0
.end method

.method public pause()Z
    .locals 2

    .line 340
    iget-object v0, p0, Ldef/amp;->bvh:Ljava/lang/Object;

    monitor-enter v0

    .line 341
    :try_start_0
    iget-object v1, p0, Ldef/amp;->buR:Ldef/ann;

    invoke-interface {v1}, Ldef/ann;->pause()Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 342
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public start()I
    .locals 2

    .line 290
    iget-boolean v0, p0, Ldef/amp;->bvg:Z

    if-nez v0, :cond_0

    .line 308
    invoke-direct {p0}, Ldef/amp;->Sn()I

    move-result v0

    return v0

    .line 291
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "If you start the task manually, it means this task doesn\'t belong to a queue, so you must not invoke BaseDownloadTask#ready() or InQueueTask#enqueue() before you start() this method. For detail: If this task doesn\'t belong to a queue, what is just an isolated task, you just need to invoke BaseDownloadTask#start() to start this task, that\'s all. In other words, If this task doesn\'t belong to a queue, you must not invoke BaseDownloadTask#ready() method or InQueueTask#enqueue() method before invoke BaseDownloadTask#start(), If you do that and if there is the same listener object to start a queue in another thread, this task may be assembled by the queue, in that case, when you invoke BaseDownloadTask#start() manually to start this task or this task is started by the queue, there is an exception buried in there, because this task object is started two times without declare BaseDownloadTask#reuse() : 1. you invoke BaseDownloadTask#start() manually;  2. the queue start this task automatically."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    const-string v0, "%d@%s"

    const/4 v1, 0x2

    .line 663
    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0}, Ldef/amp;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ldef/apf;->h(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
