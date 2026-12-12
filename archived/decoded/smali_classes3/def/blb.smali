.class public Ldef/blb;
.super Lcom/mimikko/servant/service/filesystem/task/a;
.source "DownloadFileTask.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "DownloadFileTask"


# instance fields
.field dju:Ldef/amm;

.field djv:Ldef/amt;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/service/filesystem/task/a;-><init>(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V

    .line 36
    new-instance p1, Ldef/blb$1;

    invoke-direct {p1, p0}, Ldef/blb$1;-><init>(Ldef/blb;)V

    iput-object p1, p0, Ldef/blb;->djv:Ldef/amt;

    .line 30
    invoke-static {}, Ldef/anh;->Tc()Ldef/anh;

    move-result-object p1

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/anh;->dt(Ljava/lang/String;)Ldef/amm;

    move-result-object p1

    iput-object p1, p0, Ldef/blb;->dju:Ldef/amm;

    .line 31
    iget-object p1, p0, Ldef/blb;->dju:Ldef/amm;

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayB()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ldef/amm;->do(Ljava/lang/String;)Ldef/amm;

    .line 32
    iget-object p1, p0, Ldef/blb;->dju:Ldef/amm;

    iget-object v0, p0, Ldef/blb;->djv:Ldef/amt;

    invoke-interface {p1, v0}, Ldef/amm;->a(Ldef/amx;)Ldef/amm;

    const-string p1, "DownloadFileTask"

    .line 33
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " in taskInfo "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public ayx()V
    .locals 0

    .line 88
    invoke-super {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->ayx()V

    .line 89
    invoke-virtual {p0}, Ldef/blb;->onStart()V

    return-void
.end method

.method public ga(Ljava/lang/String;)V
    .locals 3

    const-string v0, "DownloadFileTask"

    .line 114
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " onComplete path + "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    invoke-virtual {p0}, Ldef/blb;->onComplete()V

    return-void
.end method

.method public onCancel()V
    .locals 1

    .line 109
    iget-object v0, p0, Ldef/blb;->dju:Ldef/amm;

    invoke-interface {v0}, Ldef/amm;->cancel()Z

    .line 110
    invoke-super {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->onCancel()V

    return-void
.end method

.method public onComplete()V
    .locals 5

    .line 120
    invoke-virtual {p0}, Ldef/blb;->ayz()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getMd5()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 121
    invoke-virtual {p0}, Ldef/blb;->ayz()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayB()Ljava/lang/String;

    move-result-object v0

    .line 122
    invoke-static {v0}, Ldef/bhb;->in(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "DownloadFileTask"

    .line 123
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onDownload check md5 file target.md5="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldef/blb;->ayz()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getMd5()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", file.md5="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    invoke-virtual {p0}, Ldef/blb;->ayz()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getMd5()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 126
    invoke-static {v0}, Ldef/bgw;->deleteFile(Ljava/lang/String;)Z

    .line 127
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "file md5 is not match url="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldef/blb;->ayz()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", target.md5="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    invoke-virtual {p0}, Ldef/blb;->ayz()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getMd5()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", file.md5="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 127
    invoke-virtual {p0, v0}, Ldef/blb;->onError(Ljava/lang/Throwable;)V

    return-void

    .line 132
    :cond_0
    invoke-super {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->onComplete()V

    return-void
.end method

.method public onPause()V
    .locals 1

    .line 103
    iget-object v0, p0, Ldef/blb;->dju:Ldef/amm;

    invoke-interface {v0}, Ldef/amm;->pause()Z

    .line 104
    invoke-super {p0}, Lcom/mimikko/servant/service/filesystem/task/a;->onPause()V

    return-void
.end method

.method public onStart()V
    .locals 1

    .line 94
    iget-object v0, p0, Ldef/blb;->dju:Ldef/amm;

    invoke-interface {v0}, Ldef/amm;->Ry()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 95
    iget-object v0, p0, Ldef/blb;->dju:Ldef/amm;

    invoke-interface {v0}, Ldef/amm;->Rx()Z

    goto :goto_0

    .line 97
    :cond_0
    iget-object v0, p0, Ldef/blb;->dju:Ldef/amm;

    invoke-interface {v0}, Ldef/amm;->start()I

    :goto_0
    return-void
.end method
