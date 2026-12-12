.class Ldef/anf;
.super Lcom/liulishuo/filedownloader/services/a;
.source "FileDownloadServiceUIGuard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/anf$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/liulishuo/filedownloader/services/a<",
        "Ldef/anf$a;",
        "Ldef/aos;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 1

    .line 52
    const-class v0, Lcom/liulishuo/filedownloader/services/FileDownloadService$SeparateProcessService;

    invoke-direct {p0, v0}, Lcom/liulishuo/filedownloader/services/a;-><init>(Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public I(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 134
    invoke-virtual {p0}, Ldef/anf;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    .line 135
    invoke-static {p1, p2}, Ldef/aoy;->I(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 139
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ldef/anf;->UX()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Ldef/aos;

    invoke-interface {v0, p1, p2}, Ldef/aos;->K(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 141
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method public SS()V
    .locals 1

    .line 197
    invoke-virtual {p0}, Ldef/anf;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    .line 198
    invoke-static {}, Ldef/aoy;->SS()V

    return-void

    .line 203
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ldef/anf;->UX()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Ldef/aos;

    invoke-interface {v0}, Ldef/aos;->SS()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 205
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public ST()V
    .locals 1

    .line 289
    invoke-virtual {p0}, Ldef/anf;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    .line 290
    invoke-static {}, Ldef/aoy;->Vv()Z

    return-void

    .line 295
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ldef/anf;->UX()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Ldef/aos;

    invoke-interface {v0}, Ldef/aos;->ST()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 297
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method protected SW()Ldef/anf$a;
    .locals 1

    .line 57
    new-instance v0, Ldef/anf$a;

    invoke-direct {v0}, Ldef/anf$a;-><init>()V

    return-object v0
.end method

.method protected synthetic SX()Landroid/os/Binder;
    .locals 1

    .line 47
    invoke-virtual {p0}, Ldef/anf;->SW()Ldef/anf$a;

    move-result-object v0

    return-object v0
.end method

.method protected synthetic a(Landroid/os/IInterface;Landroid/os/Binder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 47
    check-cast p1, Ldef/aos;

    check-cast p2, Ldef/anf$a;

    invoke-virtual {p0, p1, p2}, Ldef/anf;->b(Ldef/aos;Ldef/anf$a;)V

    return-void
.end method

.method protected a(Ldef/aos;Ldef/anf$a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 69
    invoke-interface {p1, p2}, Ldef/aos;->a(Ldef/aor;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;ZIIIZLcom/liulishuo/filedownloader/model/FileDownloadHeader;Z)Z
    .locals 11

    .line 101
    invoke-virtual {p0}, Ldef/anf;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    .line 102
    invoke-static {p1, p2, p3}, Ldef/aoy;->c(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    return v0

    .line 106
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ldef/anf;->UX()Landroid/os/IInterface;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ldef/aos;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    invoke-interface/range {v1 .. v10}, Ldef/aos;->b(Ljava/lang/String;Ljava/lang/String;ZIIIZLcom/liulishuo/filedownloader/model/FileDownloadHeader;Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    .line 110
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method protected b(Landroid/os/IBinder;)Ldef/aos;
    .locals 0

    .line 62
    invoke-static {p1}, Ldef/aos$a;->b(Landroid/os/IBinder;)Ldef/aos;

    move-result-object p1

    return-object p1
.end method

.method protected synthetic b(Landroid/os/IInterface;Landroid/os/Binder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 47
    check-cast p1, Ldef/aos;

    check-cast p2, Ldef/anf$a;

    invoke-virtual {p0, p1, p2}, Ldef/anf;->a(Ldef/aos;Ldef/anf$a;)V

    return-void
.end method

.method protected b(Ldef/aos;Ldef/anf$a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 76
    invoke-interface {p1, p2}, Ldef/aos;->b(Ldef/aor;)V

    return-void
.end method

.method protected synthetic c(Landroid/os/IBinder;)Landroid/os/IInterface;
    .locals 0

    .line 47
    invoke-virtual {p0, p1}, Ldef/anf;->b(Landroid/os/IBinder;)Ldef/aos;

    move-result-object p1

    return-object p1
.end method

.method public hQ(I)J
    .locals 4

    .line 165
    invoke-virtual {p0}, Ldef/anf;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    .line 166
    invoke-static {p1}, Ldef/aoy;->hQ(I)J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    .line 171
    :try_start_0
    invoke-virtual {p0}, Ldef/anf;->UX()Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Ldef/aos;

    invoke-interface {v2, p1}, Ldef/aos;->hQ(I)J

    move-result-wide v2
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move-wide v0, v2

    goto :goto_0

    :catch_0
    move-exception p1

    .line 173
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_0
    return-wide v0
.end method

.method public hZ(I)Z
    .locals 1

    .line 119
    invoke-virtual {p0}, Ldef/anf;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    .line 120
    invoke-static {p1}, Ldef/aoy;->hZ(I)Z

    move-result p1

    return p1

    .line 124
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ldef/anf;->UX()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Ldef/aos;

    invoke-interface {v0, p1}, Ldef/aos;->hZ(I)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 126
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method public ia(I)J
    .locals 4

    .line 149
    invoke-virtual {p0}, Ldef/anf;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    .line 150
    invoke-static {p1}, Ldef/aoy;->ia(I)J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    .line 155
    :try_start_0
    invoke-virtual {p0}, Ldef/anf;->UX()Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Ldef/aos;

    invoke-interface {v2, p1}, Ldef/aos;->ia(I)J

    move-result-wide v2
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move-wide v0, v2

    goto :goto_0

    :catch_0
    move-exception p1

    .line 157
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_0
    return-wide v0
.end method

.method public ib(I)B
    .locals 2

    .line 181
    invoke-virtual {p0}, Ldef/anf;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    .line 182
    invoke-static {p1}, Ldef/aoy;->ib(I)B

    move-result p1

    return p1

    :cond_0
    const/4 v0, 0x0

    .line 187
    :try_start_0
    invoke-virtual {p0}, Ldef/anf;->UX()Landroid/os/IInterface;

    move-result-object v1

    check-cast v1, Ldef/aos;

    invoke-interface {v1, p1}, Ldef/aos;->ib(I)B

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 189
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public ic(I)Z
    .locals 1

    .line 259
    invoke-virtual {p0}, Ldef/anf;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    .line 260
    invoke-static {p1}, Ldef/aoy;->ic(I)Z

    move-result p1

    return p1

    .line 264
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ldef/anf;->UX()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Ldef/aos;

    invoke-interface {v0, p1}, Ldef/aos;->ic(I)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 266
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method public id(I)Z
    .locals 1

    .line 274
    invoke-virtual {p0}, Ldef/anf;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    .line 275
    invoke-static {p1}, Ldef/aoy;->id(I)Z

    move-result p1

    return p1

    .line 279
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ldef/anf;->UX()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Ldef/aos;

    invoke-interface {v0, p1}, Ldef/aos;->id(I)Z

    move-result p1
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 281
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method public isIdle()Z
    .locals 1

    .line 214
    invoke-virtual {p0}, Ldef/anf;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    .line 215
    invoke-static {}, Ldef/aoy;->isIdle()Z

    move-result v0

    return v0

    .line 219
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ldef/anf;->UX()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Ldef/aos;

    invoke-interface {v0}, Ldef/aos;->isIdle()Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 221
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public startForeground(ILandroid/app/Notification;)V
    .locals 1

    .line 229
    invoke-virtual {p0}, Ldef/anf;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    .line 230
    invoke-static {p1, p2}, Ldef/aoy;->startForeground(ILandroid/app/Notification;)V

    return-void

    .line 235
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ldef/anf;->UX()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Ldef/aos;

    invoke-interface {v0, p1, p2}, Ldef/aos;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 237
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public stopForeground(Z)V
    .locals 2

    .line 243
    invoke-virtual {p0}, Ldef/anf;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    .line 244
    invoke-static {p1}, Ldef/aoy;->stopForeground(Z)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 249
    :try_start_0
    invoke-virtual {p0}, Ldef/anf;->UX()Landroid/os/IInterface;

    move-result-object v1

    check-cast v1, Ldef/aos;

    invoke-interface {v1, p1}, Ldef/aos;->stopForeground(Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 251
    :try_start_1
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 253
    :goto_0
    iput-boolean v0, p0, Ldef/anf;->bwp:Z

    return-void

    :goto_1
    iput-boolean v0, p0, Ldef/anf;->bwp:Z

    throw p1
.end method
