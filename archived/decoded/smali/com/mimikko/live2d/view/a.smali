.class public abstract Lcom/mimikko/live2d/view/a;
.super Ljava/lang/Object;
.source "Live2dManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/live2d/view/a$a;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "Live2dManager"


# instance fields
.field protected bMR:F

.field protected bQt:Z

.field protected bQu:Ldef/aud;

.field protected bQv:Lcom/mimikko/live2d/view/Live2dView;

.field private bQw:Z

.field private bQx:Ljava/lang/String;

.field private bQy:Z

.field private bQz:Lcom/mimikko/mimikkoui/servant_service/ServantOrder;

.field protected mContext:Landroid/content/Context;

.field protected mTag:Ljava/lang/String;

.field private mViewType:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput-boolean v0, p0, Lcom/mimikko/live2d/view/a;->bQt:Z

    const/4 v1, 0x0

    .line 44
    iput-object v1, p0, Lcom/mimikko/live2d/view/a;->bQu:Ldef/aud;

    .line 45
    iput-object v1, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    .line 46
    iput-boolean v0, p0, Lcom/mimikko/live2d/view/a;->bQw:Z

    const/4 v1, 0x0

    .line 47
    iput v1, p0, Lcom/mimikko/live2d/view/a;->bMR:F

    const-string v1, "Live2dManager"

    .line 66
    iput-object v1, p0, Lcom/mimikko/live2d/view/a;->mTag:Ljava/lang/String;

    .line 67
    iput v0, p0, Lcom/mimikko/live2d/view/a;->mViewType:I

    .line 69
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/live2d/view/a;->mContext:Landroid/content/Context;

    .line 70
    invoke-static {}, Ljp/live2d/Live2D;->init()V

    .line 71
    new-instance p1, Ldef/aue;

    invoke-direct {p1}, Ldef/aue;-><init>()V

    invoke-static {p1}, Lcom/mimikko/live2d/framework/o;->a(Lcom/mimikko/live2d/framework/b;)V

    return-void
.end method

.method private declared-synchronized Zi()V
    .locals 1

    monitor-enter p0

    .line 163
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQu:Ldef/aud;

    if-eqz v0, :cond_0

    .line 164
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQu:Ldef/aud;

    invoke-virtual {v0}, Ldef/aud;->release()V

    const/4 v0, 0x0

    .line 165
    iput-object v0, p0, Lcom/mimikko/live2d/view/a;->bQu:Ldef/aud;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 167
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 162
    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized a(Landroid/content/Context;IFF)V
    .locals 1

    monitor-enter p0

    .line 270
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQu:Ldef/aud;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/mimikko/live2d/view/a;->isTouchable()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 273
    :cond_0
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQu:Ldef/aud;

    invoke-virtual {v0, p3, p4}, Ldef/aud;->y(FF)Lcom/mimikko/live2d/framework/a;

    move-result-object p3

    if-eqz p3, :cond_1

    .line 274
    invoke-virtual {p3}, Lcom/mimikko/live2d/framework/a;->getAction()I

    move-result p4

    if-ne p4, p2, :cond_1

    .line 276
    invoke-static {}, Ldef/auc;->Yt()Ldef/auc;

    move-result-object p2

    invoke-virtual {p3}, Lcom/mimikko/live2d/framework/a;->getActionName()Ljava/lang/String;

    move-result-object p3

    const/4 p4, 0x1

    invoke-virtual {p2, p1, p3, p4}, Ldef/auc;->c(Landroid/content/Context;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 278
    :cond_1
    monitor-exit p0

    return-void

    .line 271
    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 269
    monitor-exit p0

    throw p1
.end method


# virtual methods
.method protected Zf()Z
    .locals 1

    .line 106
    iget-boolean v0, p0, Lcom/mimikko/live2d/view/a;->bQy:Z

    return v0
.end method

.method public Zg()V
    .locals 1

    const/4 v0, 0x1

    .line 114
    iput-boolean v0, p0, Lcom/mimikko/live2d/view/a;->bQw:Z

    return-void
.end method

.method public declared-synchronized Zh()V
    .locals 2

    monitor-enter p0

    .line 123
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->mTag:Ljava/lang/String;

    const-string v1, "releaseView..."

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    invoke-direct {p0}, Lcom/mimikko/live2d/view/a;->Zi()V

    .line 125
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    invoke-virtual {v0}, Lcom/mimikko/live2d/view/Live2dView;->onDestroy()V

    const/4 v0, 0x0

    .line 126
    iput-object v0, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 128
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 122
    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized Zj()Z
    .locals 1

    monitor-enter p0

    .line 177
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQu:Ldef/aud;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method protected abstract Zk()[F
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation
.end method

.method protected Zl()I
    .locals 2

    .line 241
    iget v0, p0, Lcom/mimikko/live2d/view/a;->mViewType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public Zm()Ldef/aud;
    .locals 1

    .line 245
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQu:Ldef/aud;

    return-object v0
.end method

.method public Zn()V
    .locals 2

    .line 288
    sget-boolean v0, Ldef/aub;->bOU:Z

    if-eqz v0, :cond_0

    .line 289
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->mTag:Ljava/lang/String;

    const-string v1, "Max scale event."

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public Zo()V
    .locals 2

    .line 298
    sget-boolean v0, Ldef/aub;->bOU:Z

    if-eqz v0, :cond_0

    .line 299
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->mTag:Ljava/lang/String;

    const-string v1, "Min scale event."

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method protected Zp()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public Zq()V
    .locals 0

    return-void
.end method

.method public Zr()V
    .locals 0

    return-void
.end method

.method public Zs()V
    .locals 0

    return-void
.end method

.method protected Zt()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public declared-synchronized a(Landroid/content/Context;Lcom/mimikko/live2d/view/a$a;)Lcom/mimikko/live2d/view/Live2dView;
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    .line 93
    :try_start_0
    iput v0, p0, Lcom/mimikko/live2d/view/a;->bMR:F

    .line 95
    new-instance v0, Lcom/mimikko/live2d/view/Live2dView;

    invoke-direct {v0, p1}, Lcom/mimikko/live2d/view/Live2dView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    .line 96
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    invoke-virtual {v0, p0}, Lcom/mimikko/live2d/view/Live2dView;->setLive2DManager(Lcom/mimikko/live2d/view/a;)V

    .line 97
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    invoke-virtual {v0, p1}, Lcom/mimikko/live2d/view/Live2dView;->cA(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 98
    invoke-virtual {p0, p1}, Lcom/mimikko/live2d/view/a;->cI(Z)V

    .line 99
    invoke-virtual {p0, p2}, Lcom/mimikko/live2d/view/a;->a(Lcom/mimikko/live2d/view/a$a;)V

    .line 100
    iget-object p1, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 92
    monitor-exit p0

    throw p1
.end method

.method public abstract a(Lcom/mimikko/live2d/view/a$a;)V
.end method

.method public a(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .locals 0

    .line 355
    iput-object p1, p0, Lcom/mimikko/live2d/view/a;->bQz:Lcom/mimikko/mimikkoui/servant_service/ServantOrder;

    return-void
.end method

.method protected a(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;Z)V
    .locals 3

    .line 220
    invoke-virtual {p0, p1}, Lcom/mimikko/live2d/view/a;->playSound(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V

    .line 221
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQu:Ldef/aud;

    if-nez v0, :cond_0

    return-void

    .line 224
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->isSoundExist()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p2, :cond_1

    .line 225
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQu:Ldef/aud;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getSoundPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/aud;->eS(Ljava/lang/String;)V

    :cond_1
    if-eqz p2, :cond_2

    .line 227
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getMotionPath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ldef/auh;->eT(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 228
    iget-object p2, p0, Lcom/mimikko/live2d/view/a;->bQu:Ldef/aud;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getMotionPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getFadeInMsec()I

    move-result v1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getFadeOutMsec()I

    move-result v2

    invoke-virtual {p2, v0, v1, v2}, Ldef/aud;->c(Ljava/lang/String;II)V

    .line 230
    :cond_2
    iget-object p2, p0, Lcom/mimikko/live2d/view/a;->mTag:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "playMotion start load idle. duration:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getDurMsec()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    invoke-static {}, Ldef/auc;->Yt()Ldef/auc;

    move-result-object p2

    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getDurMsec()I

    move-result p1

    int-to-long v1, p1

    invoke-virtual {p2, v0, v1, v2}, Ldef/auc;->d(Landroid/content/Context;J)V

    .line 232
    iget-object p1, p0, Lcom/mimikko/live2d/view/a;->bQu:Ldef/aud;

    iget p2, p0, Lcom/mimikko/live2d/view/a;->bMR:F

    invoke-virtual {p1, p2}, Ldef/aud;->aC(F)V

    return-void
.end method

.method public a(Landroid/content/Context;FF)Z
    .locals 3

    .line 257
    sget-boolean v0, Ldef/aub;->bOU:Z

    if-eqz v0, :cond_0

    .line 258
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "tapEvent view x:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " y:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x1

    .line 259
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/mimikko/live2d/view/a;->a(Landroid/content/Context;IFF)V

    return v0
.end method

.method public b(Landroid/content/Context;FF)V
    .locals 3

    .line 264
    sget-boolean v0, Ldef/aub;->bOU:Z

    if-eqz v0, :cond_0

    .line 265
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "flick x:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " y:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x2

    .line 266
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/mimikko/live2d/view/a;->a(Landroid/content/Context;IFF)V

    return-void
.end method

.method public b(Lcom/mimikko/live2d/view/a$a;)V
    .locals 1

    .line 131
    invoke-virtual {p0}, Lcom/mimikko/live2d/view/a;->Zf()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 132
    invoke-virtual {p0}, Lcom/mimikko/live2d/view/a;->onResume()V

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 134
    invoke-virtual {p0, p1}, Lcom/mimikko/live2d/view/a;->a(Lcom/mimikko/live2d/view/a$a;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected cI(Z)V
    .locals 0

    .line 110
    iput-boolean p1, p0, Lcom/mimikko/live2d/view/a;->bQy:Z

    return-void
.end method

.method public cz(Landroid/content/Context;)V
    .locals 3

    .line 309
    sget-boolean v0, Ldef/aub;->bOU:Z

    if-eqz v0, :cond_0

    .line 310
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->mTag:Ljava/lang/String;

    const-string v1, "Shake event."

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    :cond_0
    invoke-static {}, Ldef/auc;->Yt()Ldef/auc;

    move-result-object v0

    const-string v1, "shake"

    invoke-virtual {p0}, Lcom/mimikko/live2d/view/a;->Zp()Z

    move-result v2

    invoke-virtual {v0, p1, v1, v2}, Ldef/auc;->c(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method public declared-synchronized eW(Ljava/lang/String;)V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x1

    .line 118
    :try_start_0
    iput-boolean v0, p0, Lcom/mimikko/live2d/view/a;->bQw:Z

    .line 119
    iput-object p1, p0, Lcom/mimikko/live2d/view/a;->bQx:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 120
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 117
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized f(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 2

    monitor-enter p0

    .line 191
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    if-eqz v0, :cond_0

    .line 192
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    invoke-virtual {v0}, Lcom/mimikko/live2d/view/Live2dView;->update()V

    .line 194
    :cond_0
    iget-boolean v0, p0, Lcom/mimikko/live2d/view/a;->bQw:Z

    if-eqz v0, :cond_2

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mimikko/live2d/view/a;->mTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#reload"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 197
    iput-boolean v0, p0, Lcom/mimikko/live2d/view/a;->bQw:Z

    .line 198
    invoke-direct {p0}, Lcom/mimikko/live2d/view/a;->Zi()V

    .line 199
    new-instance v0, Ldef/aud;

    invoke-direct {v0}, Ldef/aud;-><init>()V

    iput-object v0, p0, Lcom/mimikko/live2d/view/a;->bQu:Ldef/aud;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 201
    :try_start_1
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQu:Ldef/aud;

    iget-object v1, p0, Lcom/mimikko/live2d/view/a;->bQx:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Ldef/aud;->a(Ljavax/microedition/khronos/opengles/GL10;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 203
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 205
    :goto_0
    iget-object p1, p0, Lcom/mimikko/live2d/view/a;->bQu:Ldef/aud;

    invoke-virtual {p1}, Ldef/aud;->Yu()V

    .line 207
    invoke-virtual {p0}, Lcom/mimikko/live2d/view/a;->Zk()[F

    move-result-object p1

    .line 208
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    if-eqz v0, :cond_1

    .line 209
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    invoke-virtual {v0}, Lcom/mimikko/live2d/view/Live2dView;->getViewMatrix()Lcom/mimikko/live2d/framework/n;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mimikko/live2d/framework/n;->e([F)V

    .line 211
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->mTag:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "#reload"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldef/bhr;->end(Ljava/lang/String;)V

    .line 213
    :cond_2
    iget-object p1, p0, Lcom/mimikko/live2d/view/a;->bQz:Lcom/mimikko/mimikkoui/servant_service/ServantOrder;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/mimikko/live2d/view/a;->bQu:Ldef/aud;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    if-eqz p1, :cond_3

    .line 214
    iget-object p1, p0, Lcom/mimikko/live2d/view/a;->bQz:Lcom/mimikko/mimikkoui/servant_service/ServantOrder;

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/live2d/view/a;->a(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;Z)V

    const/4 p1, 0x0

    .line 215
    iput-object p1, p0, Lcom/mimikko/live2d/view/a;->bQz:Lcom/mimikko/mimikkoui/servant_service/ServantOrder;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 217
    :cond_3
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 190
    monitor-exit p0

    throw p1
.end method

.method public getViewMatrix()Lcom/mimikko/live2d/framework/n;
    .locals 1

    .line 331
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 334
    :cond_0
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    invoke-virtual {v0}, Lcom/mimikko/live2d/view/Live2dView;->getViewMatrix()Lcom/mimikko/live2d/framework/n;

    move-result-object v0

    return-object v0
.end method

.method public getViewType()I
    .locals 1

    .line 83
    iget v0, p0, Lcom/mimikko/live2d/view/a;->mViewType:I

    return v0
.end method

.method public declared-synchronized i(FFF)V
    .locals 1

    monitor-enter p0

    .line 319
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQu:Ldef/aud;

    if-eqz v0, :cond_0

    .line 320
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQu:Ldef/aud;

    invoke-virtual {v0, p1, p2, p3}, Ldef/aud;->i(FFF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 322
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 318
    monitor-exit p0

    throw p1
.end method

.method public isLocked()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected isTouchable()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public jI(I)V
    .locals 0

    .line 79
    iput p1, p0, Lcom/mimikko/live2d/view/a;->mViewType:I

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 151
    sget-boolean v0, Ldef/aub;->bOU:Z

    if-eqz v0, :cond_0

    .line 152
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->mTag:Ljava/lang/String;

    const-string v1, "onPause"

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    :cond_0
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    if-eqz v0, :cond_1

    .line 155
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    invoke-virtual {v0}, Lcom/mimikko/live2d/view/Live2dView;->onPause()V

    .line 157
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/live2d/view/a;->Zt()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 158
    iput-boolean v0, p0, Lcom/mimikko/live2d/view/a;->bQt:Z

    :cond_2
    return-void
.end method

.method public onResume()V
    .locals 2

    .line 139
    sget-boolean v0, Ldef/aub;->bOU:Z

    if-eqz v0, :cond_0

    .line 140
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->mTag:Ljava/lang/String;

    const-string v1, "onResume"

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    :cond_0
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    if-eqz v0, :cond_1

    .line 143
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    invoke-virtual {v0}, Lcom/mimikko/live2d/view/Live2dView;->onResume()V

    .line 145
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/live2d/view/a;->Zt()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    .line 146
    iput-boolean v0, p0, Lcom/mimikko/live2d/view/a;->bQt:Z

    :cond_2
    return-void
.end method

.method public declared-synchronized onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 2

    monitor-enter p0

    .line 249
    :try_start_0
    sget-boolean p1, Ldef/aub;->bOU:Z

    if-eqz p1, :cond_0

    .line 250
    iget-object p1, p0, Lcom/mimikko/live2d/view/a;->mTag:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSurfaceChanged "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    :cond_0
    iget-object p1, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    if-eqz p1, :cond_1

    .line 252
    iget-object p1, p0, Lcom/mimikko/live2d/view/a;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    invoke-virtual {p1, p2, p3}, Lcom/mimikko/live2d/view/Live2dView;->setupView(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 254
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 248
    monitor-exit p0

    throw p1
.end method

.method protected abstract playSound(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
.end method

.method public declared-synchronized s(FF)V
    .locals 1

    monitor-enter p0

    .line 325
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQu:Ldef/aud;

    if-eqz v0, :cond_0

    .line 326
    iget-object v0, p0, Lcom/mimikko/live2d/view/a;->bQu:Ldef/aud;

    invoke-virtual {v0, p1, p2}, Ldef/aud;->s(FF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 328
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 324
    monitor-exit p0

    throw p1
.end method
