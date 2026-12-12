.class public Ldef/anh;
.super Ljava/lang/Object;
.source "FileDownloader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/anh$a;
    }
.end annotation


# static fields
.field private static final bwA:Ljava/lang/Object;

.field private static final bwy:Ljava/lang/Object;


# instance fields
.field private bwB:Ldef/anl;

.field private bwz:Ldef/anm;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 732
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ldef/anh;->bwy:Ljava/lang/Object;

    .line 746
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ldef/anh;->bwA:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Tc()Ldef/anh;
    .locals 1

    .line 134
    invoke-static {}, Ldef/anh$a;->Tp()Ldef/anh;

    move-result-object v0

    return-object v0
.end method

.method public static Td()V
    .locals 1

    const/16 v0, 0xa

    .line 189
    invoke-static {v0}, Ldef/anh;->ie(I)V

    return-void
.end method

.method public static Te()V
    .locals 1

    const/4 v0, -0x1

    .line 200
    invoke-static {v0}, Ldef/anh;->ie(I)V

    return-void
.end method

.method public static Tf()Z
    .locals 1

    .line 210
    invoke-static {}, Ldef/amy;->SE()Z

    move-result v0

    return v0
.end method

.method public static a(Landroid/content/Context;Lcom/liulishuo/filedownloader/services/c$a;)V
    .locals 4

    .line 115
    sget-boolean v0, Ldef/apc;->bBo:Z

    if-eqz v0, :cond_0

    .line 116
    const-class v0, Ldef/anh;

    const-string v1, "init Downloader with params: %s %s"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v3, 0x1

    aput-object p1, v2, v3

    invoke-static {v0, v1, v2}, Ldef/apc;->c(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    if-eqz p0, :cond_1

    .line 124
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Ldef/apb;->bG(Landroid/content/Context;)V

    .line 126
    invoke-static {}, Ldef/aof;->TO()Ldef/aof;

    move-result-object p0

    invoke-virtual {p0, p1}, Ldef/aof;->a(Lcom/liulishuo/filedownloader/services/c$a;)V

    return-void

    .line 121
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "the provided context must not be null!"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static bD(Landroid/content/Context;)V
    .locals 0

    .line 58
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Ldef/apb;->bG(Landroid/content/Context;)V

    return-void
.end method

.method public static d(Landroid/app/Application;)Lcom/liulishuo/filedownloader/services/c$a;
    .locals 1

    .line 88
    invoke-virtual {p0}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 89
    invoke-static {p0}, Ldef/apb;->bG(Landroid/content/Context;)V

    .line 91
    new-instance p0, Lcom/liulishuo/filedownloader/services/c$a;

    invoke-direct {p0}, Lcom/liulishuo/filedownloader/services/c$a;-><init>()V

    .line 93
    invoke-static {}, Ldef/aof;->TO()Ldef/aof;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/aof;->a(Lcom/liulishuo/filedownloader/services/c$a;)V

    return-object p0
.end method

.method public static ie(I)V
    .locals 0

    .line 156
    sput p0, Ldef/amy;->bvR:I

    return-void
.end method

.method public static if(I)V
    .locals 1

    if-lez p0, :cond_0

    .line 178
    sput p0, Ldef/amy;->bvS:I

    return-void

    .line 176
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "sub package size must more than 0"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 106
    invoke-static {p0}, Ldef/anh;->bD(Landroid/content/Context;)V

    return-void

    .line 103
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "the provided context must not be null!"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public J(Ljava/lang/String;Ljava/lang/String;)B
    .locals 0

    .line 398
    invoke-static {p1, p2}, Ldef/apf;->M(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Ldef/anh;->n(ILjava/lang/String;)B

    move-result p1

    return p1
.end method

.method public ST()V
    .locals 1

    .line 349
    invoke-virtual {p0}, Ldef/anh;->Tg()V

    .line 351
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v0

    invoke-virtual {v0}, Ldef/and;->ST()V

    return-void
.end method

.method public Tg()V
    .locals 4

    .line 261
    invoke-static {}, Ldef/ang;->SY()Ldef/ang;

    move-result-object v0

    invoke-virtual {v0}, Ldef/ang;->SZ()V

    .line 262
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v0

    invoke-virtual {v0}, Ldef/amw;->SB()[Ldef/amm$b;

    move-result-object v0

    .line 263
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 264
    invoke-interface {v3}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v3

    invoke-interface {v3}, Ldef/amm;->pause()Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 268
    :cond_0
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v0

    invoke-virtual {v0}, Ldef/and;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 269
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v0

    invoke-virtual {v0}, Ldef/and;->SS()V

    goto :goto_1

    .line 271
    :cond_1
    invoke-static {}, Ldef/anr;->Ts()V

    :goto_1
    return-void
.end method

.method public Th()V
    .locals 2

    .line 481
    invoke-virtual {p0}, Ldef/anh;->Tk()Z

    move-result v0

    if-nez v0, :cond_0

    .line 482
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v0

    .line 483
    invoke-static {}, Ldef/apb;->getAppContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/and;->bB(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public Ti()V
    .locals 2

    .line 513
    invoke-virtual {p0}, Ldef/anh;->Tk()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 514
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v0

    invoke-static {}, Ldef/apb;->getAppContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/and;->bC(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public Tj()Z
    .locals 2

    .line 526
    invoke-virtual {p0}, Ldef/anh;->Tk()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 530
    :cond_0
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v0

    invoke-virtual {v0}, Ldef/amw;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 531
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v0

    invoke-virtual {v0}, Ldef/and;->isIdle()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 532
    invoke-virtual {p0}, Ldef/anh;->Ti()V

    const/4 v0, 0x1

    return v0

    :cond_1
    return v1
.end method

.method public Tk()Z
    .locals 1

    .line 543
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v0

    invoke-virtual {v0}, Ldef/and;->isConnected()Z

    move-result v0

    return v0
.end method

.method public Tl()Ldef/amu;
    .locals 1

    .line 713
    new-instance v0, Ldef/amu;

    invoke-direct {v0}, Ldef/amu;-><init>()V

    return-object v0
.end method

.method public Tm()Ldef/amv;
    .locals 1

    .line 729
    new-instance v0, Ldef/amv;

    invoke-direct {v0}, Ldef/amv;-><init>()V

    return-object v0
.end method

.method Tn()Ldef/anm;
    .locals 2

    .line 736
    iget-object v0, p0, Ldef/anh;->bwz:Ldef/anm;

    if-nez v0, :cond_1

    .line 737
    sget-object v0, Ldef/anh;->bwy:Ljava/lang/Object;

    monitor-enter v0

    .line 738
    :try_start_0
    iget-object v1, p0, Ldef/anh;->bwz:Ldef/anm;

    if-nez v1, :cond_0

    .line 739
    new-instance v1, Ldef/ans;

    invoke-direct {v1}, Ldef/ans;-><init>()V

    iput-object v1, p0, Ldef/anh;->bwz:Ldef/anm;

    .line 741
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 743
    :cond_1
    :goto_0
    iget-object v0, p0, Ldef/anh;->bwz:Ldef/anm;

    return-object v0
.end method

.method To()Ldef/anl;
    .locals 2

    .line 750
    iget-object v0, p0, Ldef/anh;->bwB:Ldef/anl;

    if-nez v0, :cond_1

    .line 751
    sget-object v0, Ldef/anh;->bwA:Ljava/lang/Object;

    monitor-enter v0

    .line 752
    :try_start_0
    iget-object v1, p0, Ldef/anh;->bwB:Ldef/anl;

    if-nez v1, :cond_0

    .line 753
    new-instance v1, Ldef/anp;

    invoke-direct {v1}, Ldef/anp;-><init>()V

    iput-object v1, p0, Ldef/anh;->bwB:Ldef/anl;

    .line 754
    iget-object v1, p0, Ldef/anh;->bwB:Ldef/anl;

    check-cast v1, Ldef/amr;

    invoke-virtual {p0, v1}, Ldef/anh;->a(Ldef/amr;)V

    .line 756
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 759
    :cond_1
    :goto_0
    iget-object v0, p0, Ldef/anh;->bwB:Ldef/anl;

    return-object v0
.end method

.method public Y(Ljava/util/List;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/liulishuo/filedownloader/model/FileDownloadTaskAtom;",
            ">;)Z"
        }
    .end annotation

    const-string p1, "If you invoked this method, please remove it directly feel free, it doesn\'t need any longer"

    const/4 v0, 0x0

    .line 667
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, p1, v0}, Ldef/apc;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method

.method public a(Ljava/lang/String;Ldef/amx;)I
    .locals 1

    .line 437
    invoke-static {p1}, Ldef/apf;->dN(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0, p2}, Ldef/anh;->a(Ljava/lang/String;Ljava/lang/String;Ldef/amx;)I

    move-result p1

    return p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ldef/amx;)I
    .locals 0

    .line 449
    invoke-static {p1, p2}, Ldef/apf;->M(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1, p3}, Ldef/anh;->b(ILdef/amx;)I

    move-result p1

    return p1
.end method

.method public a(Ldef/amr;)V
    .locals 2

    .line 554
    invoke-static {}, Ldef/ams;->Sy()Ldef/ams;

    move-result-object v0

    const-string v1, "event.service.connect.changed"

    invoke-virtual {v0, v1, p1}, Ldef/ams;->a(Ljava/lang/String;Lcom/liulishuo/filedownloader/event/e;)Z

    return-void
.end method

.method public a(Ldef/amx;Z)Z
    .locals 2

    if-nez p1, :cond_0

    const-string p1, "Tasks with the listener can\'t start, because the listener provided is null: [null, %B]"

    const/4 v0, 0x1

    .line 230
    new-array v0, v0, [Ljava/lang/Object;

    .line 231
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    const/4 v1, 0x0

    aput-object p2, v0, v1

    .line 230
    invoke-static {p0, p1, v0}, Ldef/apc;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1

    :cond_0
    if-eqz p2, :cond_1

    .line 237
    invoke-virtual {p0}, Ldef/anh;->Tn()Ldef/anm;

    move-result-object p2

    invoke-interface {p2, p1}, Ldef/anm;->i(Ldef/amx;)Z

    move-result p1

    goto :goto_0

    .line 238
    :cond_1
    invoke-virtual {p0}, Ldef/anh;->Tn()Ldef/anm;

    move-result-object p2

    invoke-interface {p2, p1}, Ldef/anm;->h(Ldef/amx;)Z

    move-result p1

    :goto_0
    return p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;J)Z
    .locals 0

    const-string p1, "If you invoked this method, please remove it directly feel free, it doesn\'t need any longer"

    const/4 p2, 0x0

    .line 640
    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p0, p1, p2}, Ldef/apc;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method

.method public b(ILdef/amx;)I
    .locals 1

    .line 461
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/amw;->hS(I)Ldef/amm$b;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 466
    :cond_0
    invoke-interface {p1}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v0

    invoke-interface {v0, p2}, Ldef/amm;->a(Ldef/amx;)Ldef/amm;

    .line 467
    invoke-interface {p1}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object p1

    invoke-interface {p1}, Ldef/amm;->getId()I

    move-result p1

    return p1
.end method

.method public b(Ldef/amr;)V
    .locals 2

    .line 566
    invoke-static {}, Ldef/ams;->Sy()Ldef/ams;

    move-result-object v0

    const-string v1, "event.service.connect.changed"

    invoke-virtual {v0, v1, p1}, Ldef/ams;->b(Ljava/lang/String;Lcom/liulishuo/filedownloader/event/e;)Z

    return-void
.end method

.method public dt(Ljava/lang/String;)Ldef/amm;
    .locals 1

    .line 217
    new-instance v0, Ldef/amp;

    invoke-direct {v0, p1}, Ldef/amp;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public g(Ldef/amx;)V
    .locals 1

    .line 249
    invoke-static {}, Ldef/ang;->SY()Ldef/ang;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/ang;->e(Ldef/amx;)V

    .line 251
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/amw;->d(Ldef/amx;)Ljava/util/List;

    move-result-object p1

    .line 252
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/amm$b;

    .line 253
    invoke-interface {v0}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v0

    invoke-interface {v0}, Ldef/amm;->pause()Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public hP(I)J
    .locals 2

    .line 358
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/amw;->hS(I)Ldef/amm$b;

    move-result-object v0

    if-nez v0, :cond_0

    .line 360
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/and;->ia(I)J

    move-result-wide v0

    return-wide v0

    .line 363
    :cond_0
    invoke-interface {v0}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object p1

    invoke-interface {p1}, Ldef/amm;->RI()J

    move-result-wide v0

    return-wide v0
.end method

.method public hQ(I)J
    .locals 2

    .line 370
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/amw;->hS(I)Ldef/amm$b;

    move-result-object v0

    if-nez v0, :cond_0

    .line 372
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/and;->hQ(I)J

    move-result-wide v0

    return-wide v0

    .line 375
    :cond_0
    invoke-interface {v0}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object p1

    invoke-interface {p1}, Ldef/amm;->RL()J

    move-result-wide v0

    return-wide v0
.end method

.method public ic(I)Z
    .locals 2

    .line 682
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v0

    invoke-virtual {v0}, Ldef/amw;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "Can\'t change the max network thread count, because there are actively executing tasks in FileDownloader, please try again after all actively executing tasks are completed or invoking FileDownloader#pauseAll directly."

    const/4 v0, 0x0

    .line 683
    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p0, p1, v1}, Ldef/apc;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0

    .line 690
    :cond_0
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/and;->ic(I)Z

    move-result p1

    return p1
.end method

.method public ig(I)I
    .locals 3

    .line 283
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v0

    .line 284
    invoke-virtual {v0, p1}, Ldef/amw;->hU(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 285
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 290
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/amm$b;

    .line 291
    invoke-interface {v1}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object v1

    invoke-interface {v1}, Ldef/amm;->pause()Z

    goto :goto_0

    .line 294
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    return p1

    :cond_2
    :goto_1
    const-string v0, "request pause but not exist %d"

    const/4 v1, 0x1

    .line 286
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p0, v0, v1}, Ldef/apc;->d(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    return v2
.end method

.method public ih(I)B
    .locals 1

    const/4 v0, 0x0

    .line 387
    invoke-virtual {p0, p1, v0}, Ldef/anh;->n(ILjava/lang/String;)B

    move-result p1

    return p1
.end method

.method public n(ILjava/lang/String;)B
    .locals 1

    .line 411
    invoke-static {}, Ldef/amw;->SA()Ldef/amw;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/amw;->hS(I)Ldef/amm$b;

    move-result-object v0

    if-nez v0, :cond_0

    .line 413
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/and;->ib(I)B

    move-result p1

    goto :goto_0

    .line 415
    :cond_0
    invoke-interface {v0}, Ldef/amm$b;->RZ()Ldef/amm;

    move-result-object p1

    invoke-interface {p1}, Ldef/amm;->RN()B

    move-result p1

    :goto_0
    if-eqz p2, :cond_1

    if-nez p1, :cond_1

    .line 419
    invoke-static {}, Ldef/apb;->getAppContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/apf;->bJ(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 420
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 p1, -0x3

    :cond_1
    return p1
.end method

.method public o(ILjava/lang/String;)Z
    .locals 1

    .line 316
    invoke-virtual {p0, p1}, Ldef/anh;->ig(I)I

    .line 318
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/and;->id(I)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 321
    new-instance p1, Ljava/io/File;

    invoke-static {p2}, Ldef/apf;->dQ(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 322
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 324
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 327
    :cond_0
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 328
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 330
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method public s(Ljava/lang/Runnable;)V
    .locals 2

    .line 501
    invoke-virtual {p0}, Ldef/anh;->Tk()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 502
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 504
    :cond_0
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v0

    .line 505
    invoke-static {}, Ldef/apb;->getAppContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ldef/and;->b(Landroid/content/Context;Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method public startForeground(ILandroid/app/Notification;)V
    .locals 1

    .line 593
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ldef/and;->startForeground(ILandroid/app/Notification;)V

    return-void
.end method

.method public stopForeground(Z)V
    .locals 1

    .line 607
    invoke-static {}, Ldef/and;->SQ()Ldef/and;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/and;->stopForeground(Z)V

    return-void
.end method
