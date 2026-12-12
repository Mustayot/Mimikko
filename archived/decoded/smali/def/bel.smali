.class public Ldef/bel;
.super Ljava/lang/Object;
.source "ServantTeaseReceiverManager.java"


# static fields
.field private static cKU:Ldef/bel;


# instance fields
.field private cKV:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ldef/bek;",
            ">;"
        }
    .end annotation
.end field

.field private cKW:Z

.field private cKX:Lcom/mimikko/mimikkoui/servant_service/IServantService;

.field private mContext:Landroid/content/Context;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ldef/bel;->cKV:Ljava/util/Set;

    const/4 v0, 0x0

    .line 26
    iput-boolean v0, p0, Ldef/bel;->cKW:Z

    .line 42
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Ldef/bel;->mContext:Landroid/content/Context;

    return-void
.end method

.method private aa(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 94
    invoke-virtual {p0}, Ldef/bel;->asp()Lcom/mimikko/mimikkoui/servant_service/IServantService;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 95
    invoke-virtual {p0}, Ldef/bel;->asp()Lcom/mimikko/mimikkoui/servant_service/IServantService;

    move-result-object v0

    iget-object v1, p0, Ldef/bel;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/mimikko/mimikkoui/servant_service/ServantRecord;

    .line 96
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-direct {v2, p1, v3, v4, p2}, Lcom/mimikko/mimikkoui/servant_service/ServantRecord;-><init>(Ljava/lang/String;JLjava/lang/String;)V

    .line 95
    invoke-interface {v0, v1, v2}, Lcom/mimikko/mimikkoui/servant_service/IServantService;->saveServantRecords(Landroid/content/Context;Lcom/mimikko/mimikkoui/servant_service/ServantRecord;)V

    :cond_0
    return-void
.end method

.method public static ft(Landroid/content/Context;)Ldef/bel;
    .locals 2

    .line 31
    sget-object v0, Ldef/bel;->cKU:Ldef/bel;

    if-nez v0, :cond_1

    .line 32
    const-class v0, Ldef/bel;

    monitor-enter v0

    .line 33
    :try_start_0
    sget-object v1, Ldef/bel;->cKU:Ldef/bel;

    if-nez v1, :cond_0

    .line 34
    new-instance v1, Ldef/bel;

    invoke-direct {v1, p0}, Ldef/bel;-><init>(Landroid/content/Context;)V

    sput-object v1, Ldef/bel;->cKU:Ldef/bel;

    .line 36
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 38
    :cond_1
    :goto_0
    sget-object p0, Ldef/bel;->cKU:Ldef/bel;

    return-object p0
.end method


# virtual methods
.method public a(Ldef/bek;)V
    .locals 1
    .param p1    # Ldef/bek;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 46
    iget-object v0, p0, Ldef/bel;->cKV:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 49
    :cond_0
    iget-object v0, p0, Ldef/bel;->cKV:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 50
    iget-boolean p1, p0, Ldef/bel;->cKW:Z

    if-nez p1, :cond_1

    const/4 p1, 0x1

    .line 51
    iput-boolean p1, p0, Ldef/bel;->cKW:Z

    .line 52
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public asp()Lcom/mimikko/mimikkoui/servant_service/IServantService;
    .locals 1

    .line 101
    iget-object v0, p0, Ldef/bel;->cKX:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    if-nez v0, :cond_0

    .line 102
    const-class v0, Lcom/mimikko/mimikkoui/servant_service/IServantService;

    invoke-static {v0}, Ldef/bhj;->ac(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/servant_service/IServantService;

    iput-object v0, p0, Ldef/bel;->cKX:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    .line 104
    :cond_0
    iget-object v0, p0, Ldef/bel;->cKX:Lcom/mimikko/mimikkoui/servant_service/IServantService;

    return-object v0
.end method

.method public b(Ldef/bek;)V
    .locals 1
    .param p1    # Ldef/bek;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 57
    iget-object v0, p0, Ldef/bel;->cKV:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 58
    iget-object p1, p0, Ldef/bel;->cKV:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 59
    iput-boolean p1, p0, Ldef/bel;->cKW:Z

    .line 60
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public d(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .locals 2
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30022
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    if-eqz p1, :cond_4

    .line 77
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getActionName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 78
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getActionName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/beo;->hN(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 81
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getSoundStr()Ljava/lang/String;

    move-result-object v0

    .line 82
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->isSoundExist()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 87
    :cond_1
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getServantId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getSoundStr()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Ldef/bel;->aa(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    iget-object v0, p0, Ldef/bel;->cKV:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bek;

    .line 89
    invoke-interface {v1, p1}, Ldef/bek;->c(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V

    goto :goto_0

    :cond_2
    return-void

    .line 83
    :cond_3
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyServantTease invalide sound "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldef/bjm;->d(Ljava/lang/String;)V

    return-void

    :cond_4
    :goto_2
    return-void
.end method

.method public hI(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30023
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 66
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 69
    :cond_0
    iget-object v0, p0, Ldef/bel;->cKV:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/bek;

    .line 70
    invoke-interface {v1, p1}, Ldef/bek;->hH(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method
