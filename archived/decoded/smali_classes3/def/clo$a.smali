.class Ldef/clo$a;
.super Landroid/os/AsyncTask;
.source "SkinCompatManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/clo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/Void;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private final egr:Ldef/clo$b;

.field private final egs:Ldef/clo$c;

.field final synthetic egt:Ldef/clo;


# direct methods
.method constructor <init>(Ldef/clo;Ldef/clo$b;Ldef/clo$c;)V
    .locals 0
    .param p2    # Ldef/clo$b;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Ldef/clo$c;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 359
    iput-object p1, p0, Ldef/clo$a;->egt:Ldef/clo;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 360
    iput-object p2, p0, Ldef/clo$a;->egr:Ldef/clo$b;

    .line 361
    iput-object p3, p0, Ldef/clo$a;->egs:Ldef/clo$c;

    return-void
.end method


# virtual methods
.method protected varargs C([Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 372
    iget-object v0, p0, Ldef/clo$a;->egt:Ldef/clo;

    invoke-static {v0}, Ldef/clo;->a(Ldef/clo;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 373
    :goto_0
    :try_start_0
    iget-object v1, p0, Ldef/clo$a;->egt:Ldef/clo;

    invoke-static {v1}, Ldef/clo;->b(Ldef/clo;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 375
    :try_start_1
    iget-object v1, p0, Ldef/clo$a;->egt:Ldef/clo;

    invoke-static {v1}, Ldef/clo;->a(Ldef/clo;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 377
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 380
    :cond_0
    iget-object v1, p0, Ldef/clo$a;->egt:Ldef/clo;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Ldef/clo;->a(Ldef/clo;Z)Z

    .line 381
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 383
    :try_start_3
    array-length v0, p1

    if-ne v0, v2, :cond_2

    .line 384
    iget-object v0, p0, Ldef/clo$a;->egs:Ldef/clo$c;

    iget-object v1, p0, Ldef/clo$a;->egt:Ldef/clo;

    invoke-static {v1}, Ldef/clo;->c(Ldef/clo;)Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v3, p1, v2

    invoke-interface {v0, v1, v3}, Ldef/clo$c;->az(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 385
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 386
    invoke-static {}, Ldef/clw;->bbK()Ldef/clw;

    move-result-object v0

    iget-object v1, p0, Ldef/clo$a;->egs:Ldef/clo$c;

    invoke-virtual {v0, v1}, Ldef/clw;->b(Ldef/clo$c;)V

    .line 388
    :cond_1
    aget-object p1, p1, v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    return-object p1

    :catch_1
    move-exception p1

    .line 391
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 393
    :cond_2
    invoke-static {}, Ldef/clw;->bbK()Ldef/clw;

    move-result-object p1

    invoke-virtual {p1}, Ldef/clw;->reset()V

    const/4 p1, 0x0

    return-object p1

    :catchall_0
    move-exception p1

    .line 381
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1
.end method

.method protected synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 355
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Ldef/clo$a;->C([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 355
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ldef/clo$a;->pV(Ljava/lang/String;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 1

    .line 365
    iget-object v0, p0, Ldef/clo$a;->egr:Ldef/clo$b;

    if-eqz v0, :cond_0

    .line 366
    iget-object v0, p0, Ldef/clo$a;->egr:Ldef/clo$b;

    invoke-interface {v0}, Ldef/clo$b;->onStart()V

    :cond_0
    return-void
.end method

.method protected pV(Ljava/lang/String;)V
    .locals 2

    .line 398
    iget-object v0, p0, Ldef/clo$a;->egt:Ldef/clo;

    invoke-static {v0}, Ldef/clo;->a(Ldef/clo;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    if-eqz p1, :cond_0

    .line 401
    :try_start_0
    invoke-static {}, Ldef/cmp;->bcm()Ldef/cmp;

    move-result-object v1

    invoke-virtual {v1, p1}, Ldef/cmp;->qq(Ljava/lang/String;)Ldef/cmp;

    move-result-object p1

    iget-object v1, p0, Ldef/clo$a;->egs:Ldef/clo$c;

    invoke-interface {v1}, Ldef/clo$c;->getType()I

    move-result v1

    invoke-virtual {p1, v1}, Ldef/cmp;->tp(I)Ldef/cmp;

    move-result-object p1

    invoke-virtual {p1}, Ldef/cmp;->bcq()V

    .line 402
    iget-object p1, p0, Ldef/clo$a;->egt:Ldef/clo;

    invoke-virtual {p1}, Ldef/clo;->bcj()V

    .line 403
    iget-object p1, p0, Ldef/clo$a;->egr:Ldef/clo$b;

    if-eqz p1, :cond_1

    iget-object p1, p0, Ldef/clo$a;->egr:Ldef/clo$b;

    invoke-interface {p1}, Ldef/clo$b;->onSuccess()V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    .line 405
    :cond_0
    invoke-static {}, Ldef/cmp;->bcm()Ldef/cmp;

    move-result-object p1

    const-string v1, ""

    invoke-virtual {p1, v1}, Ldef/cmp;->qq(Ljava/lang/String;)Ldef/cmp;

    move-result-object p1

    const/4 v1, -0x1

    invoke-virtual {p1, v1}, Ldef/cmp;->tp(I)Ldef/cmp;

    move-result-object p1

    invoke-virtual {p1}, Ldef/cmp;->bcq()V

    .line 406
    iget-object p1, p0, Ldef/clo$a;->egr:Ldef/clo$b;

    if-eqz p1, :cond_1

    iget-object p1, p0, Ldef/clo$a;->egr:Ldef/clo$b;

    const-string v1, "\u76ae\u80a4\u8d44\u6e90\u83b7\u53d6\u5931\u8d25"

    invoke-interface {p1, v1}, Ldef/clo$b;->onFailed(Ljava/lang/String;)V

    .line 408
    :cond_1
    :goto_0
    iget-object p1, p0, Ldef/clo$a;->egt:Ldef/clo;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Ldef/clo;->a(Ldef/clo;Z)Z

    .line 409
    iget-object p1, p0, Ldef/clo$a;->egt:Ldef/clo;

    invoke-static {p1}, Ldef/clo;->a(Ldef/clo;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 410
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
