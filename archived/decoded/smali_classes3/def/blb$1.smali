.class Ldef/blb$1;
.super Ldef/amt;
.source "DownloadFileTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/blb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic djw:Ldef/blb;


# direct methods
.method constructor <init>(Ldef/blb;)V
    .locals 0

    .line 36
    iput-object p1, p0, Ldef/blb$1;->djw:Ldef/blb;

    invoke-direct {p0}, Ldef/amt;-><init>()V

    return-void
.end method


# virtual methods
.method protected a(Ldef/amm;JJ)V
    .locals 2

    const-string p1, "DownloadFileTask"

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " pending... soFarBytes "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " totalBytes "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected a(Ldef/amm;Ljava/lang/String;ZJJ)V
    .locals 0

    const-string p1, "DownloadFileTask"

    .line 49
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, " connected... soFarBytes "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, " totalBytes "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p6, p7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    iget-object p1, p0, Ldef/blb$1;->djw:Ldef/blb;

    invoke-virtual {p1, p4, p5, p6, p7}, Ldef/blb;->y(JJ)V

    return-void
.end method

.method protected a(Ldef/amm;Ljava/lang/Throwable;)V
    .locals 1

    const-string p1, "DownloadFileTask"

    const-string v0, " error... "

    .line 74
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    iget-object p1, p0, Ldef/blb$1;->djw:Ldef/blb;

    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p1, v0}, Ldef/blb;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method protected b(Ldef/amm;)V
    .locals 1

    const-string p1, "DownloadFileTask"

    const-string v0, " FileDownloadLargeFileListener started ... "

    .line 44
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected b(Ldef/amm;JJ)V
    .locals 2

    const-string p1, "DownloadFileTask"

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " progress... soFarBytes "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " totalBytes "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    iget-object p1, p0, Ldef/blb$1;->djw:Ldef/blb;

    invoke-virtual {p1, p2, p3, p4, p5}, Ldef/blb;->y(JJ)V

    return-void
.end method

.method protected c(Ldef/amm;JJ)V
    .locals 2

    const-string p1, "DownloadFileTask"

    .line 62
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " paused... soFarBytes "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " totalBytes "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    iget-object p1, p0, Ldef/blb$1;->djw:Ldef/blb;

    invoke-virtual {p1}, Ldef/blb;->onPause()V

    return-void
.end method

.method protected d(Ldef/amm;)V
    .locals 2

    const-string v0, "DownloadFileTask"

    const-string v1, " completed... "

    .line 68
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    iget-object v0, p0, Ldef/blb$1;->djw:Ldef/blb;

    invoke-interface {p1}, Ldef/amm;->getTargetFilePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/blb;->ga(Ljava/lang/String;)V

    return-void
.end method

.method protected e(Ldef/amm;)V
    .locals 1

    const-string p1, "DownloadFileTask"

    const-string v0, " warn... "

    .line 80
    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
