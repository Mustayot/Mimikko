.class public Ldef/bkx;
.super Lcom/mimikko/live2d/view/a;
.source "ServantManager.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "ServantManager"


# instance fields
.field private bYn:Landroid/content/ServiceConnection;

.field private dhS:Lcom/mimikko/live2d/view/a$a;

.field private dhT:Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

.field private dhU:Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;

.field private dhV:Z

.field private dhW:Ljava/lang/Runnable;

.field private mId:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 129
    invoke-direct {p0, p1}, Lcom/mimikko/live2d/view/a;-><init>(Landroid/content/Context;)V

    .line 55
    new-instance v0, Ldef/bkx$1;

    invoke-direct {v0, p0}, Ldef/bkx$1;-><init>(Ldef/bkx;)V

    iput-object v0, p0, Ldef/bkx;->bYn:Landroid/content/ServiceConnection;

    .line 88
    new-instance v0, Ldef/bkx$2;

    invoke-direct {v0, p0}, Ldef/bkx$2;-><init>(Ldef/bkx;)V

    iput-object v0, p0, Ldef/bkx;->dhU:Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;

    const/4 v0, 0x0

    .line 116
    iput-boolean v0, p0, Ldef/bkx;->dhV:Z

    .line 118
    new-instance v0, Ldef/bkx$3;

    invoke-direct {v0, p0}, Ldef/bkx$3;-><init>(Ldef/bkx;)V

    iput-object v0, p0, Ldef/bkx;->dhW:Ljava/lang/Runnable;

    .line 130
    invoke-static {p1}, Lcom/mimikko/mimikkoui/servant_library/utils/c;->fD(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Ldef/bkx;->mId:I

    .line 131
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ServantManager#"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ldef/bkx;->mId:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/bkx;->mTag:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Ldef/bkx;Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;)Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;
    .locals 0

    .line 46
    iput-object p1, p0, Ldef/bkx;->dhT:Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    return-object p1
.end method

.method static synthetic a(Ldef/bkx;)Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;
    .locals 0

    .line 46
    iget-object p0, p0, Ldef/bkx;->dhU:Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;

    return-object p0
.end method

.method static synthetic a(Ldef/bkx;Lcom/mimikko/mimikkoui/servant_service/ServantOrder;Z)V
    .locals 0

    .line 46
    invoke-virtual {p0, p1, p2}, Ldef/bkx;->a(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;Z)V

    return-void
.end method

.method static synthetic a(Ldef/bkx;Z)V
    .locals 0

    .line 46
    invoke-virtual {p0, p1}, Ldef/bkx;->cI(Z)V

    return-void
.end method

.method static synthetic b(Ldef/bkx;)I
    .locals 0

    .line 46
    iget p0, p0, Ldef/bkx;->mId:I

    return p0
.end method

.method static synthetic b(Ldef/bkx;Z)V
    .locals 0

    .line 46
    invoke-virtual {p0, p1}, Ldef/bkx;->cI(Z)V

    return-void
.end method

.method static synthetic c(Ldef/bkx;)Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;
    .locals 0

    .line 46
    iget-object p0, p0, Ldef/bkx;->dhT:Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    return-object p0
.end method

.method static synthetic d(Ldef/bkx;)Lcom/mimikko/live2d/view/a$a;
    .locals 0

    .line 46
    iget-object p0, p0, Ldef/bkx;->dhS:Lcom/mimikko/live2d/view/a$a;

    return-object p0
.end method

.method static synthetic e(Ldef/bkx;)Z
    .locals 0

    .line 46
    iget-boolean p0, p0, Ldef/bkx;->dhV:Z

    return p0
.end method

.method static synthetic f(Ldef/bkx;)Lcom/mimikko/live2d/view/Live2dView;
    .locals 0

    .line 46
    iget-object p0, p0, Ldef/bkx;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    return-object p0
.end method

.method static synthetic g(Ldef/bkx;)Ljava/lang/String;
    .locals 0

    .line 46
    iget-object p0, p0, Ldef/bkx;->mTag:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic h(Ldef/bkx;)Ljava/lang/Runnable;
    .locals 0

    .line 46
    iget-object p0, p0, Ldef/bkx;->dhW:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic i(Ldef/bkx;)Lcom/mimikko/live2d/view/Live2dView;
    .locals 0

    .line 46
    iget-object p0, p0, Ldef/bkx;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    return-object p0
.end method

.method static synthetic j(Ldef/bkx;)Ljava/lang/String;
    .locals 0

    .line 46
    iget-object p0, p0, Ldef/bkx;->mTag:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic k(Ldef/bkx;)Lcom/mimikko/live2d/view/Live2dView;
    .locals 0

    .line 46
    iget-object p0, p0, Ldef/bkx;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    return-object p0
.end method

.method static synthetic l(Ldef/bkx;)Ldef/aud;
    .locals 0

    .line 46
    iget-object p0, p0, Ldef/bkx;->bQu:Ldef/aud;

    return-object p0
.end method

.method static synthetic m(Ldef/bkx;)Landroid/content/Context;
    .locals 0

    .line 46
    iget-object p0, p0, Ldef/bkx;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic n(Ldef/bkx;)Ljava/lang/String;
    .locals 0

    .line 46
    iget-object p0, p0, Ldef/bkx;->mTag:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic o(Ldef/bkx;)Z
    .locals 0

    .line 46
    iget-boolean p0, p0, Ldef/bkx;->bQt:Z

    return p0
.end method

.method static synthetic p(Ldef/bkx;)Ljava/lang/String;
    .locals 0

    .line 46
    iget-object p0, p0, Ldef/bkx;->mTag:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public declared-synchronized Zh()V
    .locals 3

    monitor-enter p0

    const/4 v0, 0x0

    .line 181
    :try_start_0
    iput-boolean v0, p0, Ldef/bkx;->dhV:Z

    .line 182
    iget-object v1, p0, Ldef/bkx;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    if-eqz v1, :cond_0

    .line 183
    iget-object v1, p0, Ldef/bkx;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    iget-object v2, p0, Ldef/bkx;->dhW:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Lcom/mimikko/live2d/view/Live2dView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 185
    :cond_0
    invoke-super {p0}, Lcom/mimikko/live2d/view/a;->Zh()V

    .line 186
    invoke-virtual {p0}, Ldef/bkx;->Zf()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 187
    iget-object v1, p0, Ldef/bkx;->mContext:Landroid/content/Context;

    if-eqz v1, :cond_2

    .line 188
    invoke-virtual {p0, v0}, Ldef/bkx;->cI(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 190
    :try_start_1
    iget-object v0, p0, Ldef/bkx;->mTag:Ljava/lang/String;

    const-string v1, "releaseView... unbindService"

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    iget-object v0, p0, Ldef/bkx;->dhT:Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    if-eqz v0, :cond_1

    .line 192
    iget-object v0, p0, Ldef/bkx;->dhT:Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    iget-object v1, p0, Ldef/bkx;->dhU:Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;

    iget v2, p0, Ldef/bkx;->mId:I

    invoke-interface {v0, v1, v2}, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;->unregisterUpdateServantEvent(Lcom/mimikko/mimikkoui/servant_service/IUpdateServantEvent;I)V

    :cond_1
    const/4 v0, 0x0

    .line 194
    iput-object v0, p0, Ldef/bkx;->dhS:Lcom/mimikko/live2d/view/a$a;

    .line 195
    iget-object v0, p0, Ldef/bkx;->mContext:Landroid/content/Context;

    iget-object v1, p0, Ldef/bkx;->bYn:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 197
    :try_start_2
    iget-object v1, p0, Ldef/bkx;->mTag:Ljava/lang/String;

    const-string v2, "releaseView"

    invoke-static {v1, v2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 202
    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 180
    monitor-exit p0

    throw v0
.end method

.method protected Zk()[F
    .locals 2

    .line 241
    iget-object v0, p0, Ldef/bkx;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Ldef/bkx;->Zl()I

    move-result v1

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/servant_library/utils/c;->B(Landroid/content/Context;I)[F

    move-result-object v0

    return-object v0
.end method

.method protected Zp()Z
    .locals 3

    .line 274
    iget-object v0, p0, Ldef/bkx;->mContext:Landroid/content/Context;

    const-string v1, "key_servant_gravity_notice"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->e(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public Zq()V
    .locals 4

    .line 278
    iget-object v0, p0, Ldef/bkx;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    if-nez v0, :cond_0

    return-void

    .line 281
    :cond_0
    invoke-virtual {p0}, Ldef/bkx;->getViewMatrix()Lcom/mimikko/live2d/framework/n;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 282
    invoke-virtual {v0}, Lcom/mimikko/live2d/framework/n;->getArray()[F

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "ServantManager"

    .line 285
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "saveViewMatrix...type="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldef/bkx;->getViewType()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 286
    iget-object v1, p0, Ldef/bkx;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Ldef/bkx;->Zl()I

    move-result v2

    invoke-virtual {v0}, Lcom/mimikko/live2d/framework/n;->getArray()[F

    move-result-object v0

    invoke-static {v1, v2, v0}, Lcom/mimikko/mimikkoui/servant_library/utils/c;->a(Landroid/content/Context;I[F)V

    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method public Zr()V
    .locals 3

    .line 295
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const v2, 0x30021

    invoke-virtual {v0, v2, v1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    return-void
.end method

.method public Zs()V
    .locals 3

    .line 300
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const v2, 0x30021

    invoke-virtual {v0, v2, v1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    return-void
.end method

.method protected Zt()Z
    .locals 1

    .line 236
    iget-object v0, p0, Ldef/bkx;->dhT:Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public declared-synchronized a(Landroid/content/Context;Lcom/mimikko/live2d/view/a$a;)Lcom/mimikko/live2d/view/Live2dView;
    .locals 1

    monitor-enter p0

    const/4 v0, 0x1

    .line 136
    :try_start_0
    iput-boolean v0, p0, Ldef/bkx;->dhV:Z

    .line 137
    invoke-super {p0, p1, p2}, Lcom/mimikko/live2d/view/a;->a(Landroid/content/Context;Lcom/mimikko/live2d/view/a$a;)Lcom/mimikko/live2d/view/Live2dView;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 135
    monitor-exit p0

    throw p1
.end method

.method public a(Lcom/mimikko/live2d/view/a$a;)V
    .locals 4

    .line 141
    iget-object v0, p0, Ldef/bkx;->mTag:Ljava/lang/String;

    const-string v1, "in bindControllerService"

    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    iget-object v0, p0, Ldef/bkx;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/c;->fC(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "ServantManager"

    const-string v0, "bindControllerService not has servant"

    .line 143
    invoke-static {p1, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 146
    :cond_0
    invoke-virtual {p0}, Ldef/bkx;->Zf()Z

    move-result v0

    if-nez v0, :cond_2

    .line 147
    iget-object v0, p0, Ldef/bkx;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    .line 149
    invoke-virtual {p0, v0}, Ldef/bkx;->cI(Z)V

    .line 151
    :try_start_0
    iget-object v1, p0, Ldef/bkx;->mTag:Ljava/lang/String;

    const-string v2, "in bindControllerService start bind"

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    iget-object v1, p0, Ldef/bkx;->mContext:Landroid/content/Context;

    const-class v2, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    invoke-static {v1, v2}, Ldef/bhj;->b(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v1

    .line 153
    iget-object v2, p0, Ldef/bkx;->mContext:Landroid/content/Context;

    iget-object v3, p0, Ldef/bkx;->bYn:Landroid/content/ServiceConnection;

    invoke-virtual {v2, v1, v3, v0}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 154
    iput-object p1, p0, Ldef/bkx;->dhS:Lcom/mimikko/live2d/view/a$a;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "ServantManager"

    const-string v2, "bindControllerService"

    .line 156
    invoke-static {v1, v2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    if-eqz p1, :cond_1

    .line 158
    invoke-interface {p1}, Lcom/mimikko/live2d/view/a$a;->Zv()V

    :cond_1
    const/4 p1, 0x0

    .line 160
    invoke-virtual {p0, p1}, Ldef/bkx;->cI(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method public declared-synchronized aj(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    monitor-enter p0

    .line 169
    :try_start_0
    iget-object v0, p0, Ldef/bkx;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/mimikko/servant/utils/g;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 171
    iget-object v1, p0, Ldef/bkx;->mTag:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ";FileUtils.isFileExist(path):"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ldef/auh;->eT(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ";appearanceId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ";colorId:"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    invoke-static {v0}, Ldef/auh;->eT(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 174
    invoke-virtual {p0, v0}, Ldef/bkx;->eW(Ljava/lang/String;)V

    goto :goto_0

    .line 176
    :cond_0
    iget-object p1, p0, Ldef/bkx;->mContext:Landroid/content/Context;

    sget p2, Lcom/mimikko/servant/b$n;->servant_change_failed:I

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 178
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 168
    monitor-exit p0

    throw p1
.end method

.method public ayo()V
    .locals 2

    .line 258
    iget-object v0, p0, Ldef/bkx;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/servant/utils/g;->ka(Ljava/lang/String;)[F

    move-result-object v0

    .line 260
    iget-object v1, p0, Ldef/bkx;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    if-eqz v1, :cond_0

    .line 261
    iget-object v1, p0, Ldef/bkx;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    invoke-virtual {v1}, Lcom/mimikko/live2d/view/Live2dView;->getViewMatrix()Lcom/mimikko/live2d/framework/n;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mimikko/live2d/framework/n;->e([F)V

    .line 263
    :cond_0
    invoke-virtual {p0}, Ldef/bkx;->Zq()V

    return-void
.end method

.method public isLocked()Z
    .locals 3

    .line 290
    iget-object v0, p0, Ldef/bkx;->mContext:Landroid/content/Context;

    const-string v1, "key_servant_locked"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->e(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method protected isTouchable()Z
    .locals 3

    .line 268
    iget-object v0, p0, Ldef/bkx;->mContext:Landroid/content/Context;

    const-string v1, "key_servant_touchable"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->e(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public onPause()V
    .locals 2

    .line 223
    invoke-super {p0}, Lcom/mimikko/live2d/view/a;->onPause()V

    .line 224
    iget-object v0, p0, Ldef/bkx;->dhT:Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    if-nez v0, :cond_0

    return-void

    .line 228
    :cond_0
    :try_start_0
    iget-object v0, p0, Ldef/bkx;->dhT:Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    iget v1, p0, Ldef/bkx;->mId:I

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;->sendClientPausedNotification(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 230
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public onResume()V
    .locals 3

    .line 205
    invoke-super {p0}, Lcom/mimikko/live2d/view/a;->onResume()V

    .line 206
    invoke-static {}, Ldef/bgp;->afV()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bkx;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    if-eqz v0, :cond_0

    .line 207
    iget-object v0, p0, Ldef/bkx;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fw(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "key_servant_SHAKE"

    const/high16 v2, 0x40000000    # 2.0f

    .line 208
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    .line 209
    iget-object v1, p0, Ldef/bkx;->bQv:Lcom/mimikko/live2d/view/Live2dView;

    invoke-virtual {v1, v0}, Lcom/mimikko/live2d/view/Live2dView;->setShakeValue(F)V

    .line 211
    :cond_0
    iget-object v0, p0, Ldef/bkx;->dhT:Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 212
    iput-boolean v0, p0, Ldef/bkx;->bQt:Z

    .line 213
    iget-object v0, p0, Ldef/bkx;->mContext:Landroid/content/Context;

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Lcom/mimikko/servant/utils/g;->d(Landroid/content/Context;J)V

    .line 215
    :try_start_0
    iget-object v0, p0, Ldef/bkx;->dhT:Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    iget v1, p0, Ldef/bkx;->mId:I

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;->sendClientResumedNotification(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 217
    iget-object v1, p0, Ldef/bkx;->mTag:Ljava/lang/String;

    const-string v2, "RemoteException"

    invoke-static {v1, v2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public playSound(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .locals 2

    .line 245
    iget-object v0, p0, Ldef/bkx;->dhT:Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    if-nez v0, :cond_0

    .line 246
    iget-object p1, p0, Ldef/bkx;->mTag:Ljava/lang/String;

    const-string v0, "playSound mControllerService has lost"

    invoke-static {p1, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 250
    :cond_0
    :try_start_0
    iget-object v0, p0, Ldef/bkx;->dhT:Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/servant_service/IServantControllerService;->playSound(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 252
    :catch_0
    iget-object v0, p0, Ldef/bkx;->mTag:Ljava/lang/String;

    const-string v1, "playSound..."

    invoke-static {v0, v1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    iget-object v0, p0, Ldef/bkx;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/mimikko/servant/utils/g;->a(Landroid/content/Context;Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)Z

    :goto_0
    return-void
.end method
