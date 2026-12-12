.class public Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;
.super Lcom/android/launcher3/LauncherModel;
.source "MimikkoLauncherModel.java"

# interfaces
.implements Ldef/azq;


# static fields
.field public static final cqT:Ljava/lang/Object;


# instance fields
.field private cqU:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 27
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->cqT:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/ad;Lcom/android/launcher3/t;Lcom/android/launcher3/d;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/LauncherModel;-><init>(Lcom/android/launcher3/ad;Lcom/android/launcher3/t;Lcom/android/launcher3/d;)V

    const/4 p1, 0x0

    .line 37
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->cqU:Z

    return-void
.end method

.method private static synthetic a(Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    .line 123
    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method private synthetic alA()V
    .locals 0

    .line 132
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->rE()V

    return-void
.end method

.method private aly()V
    .locals 8

    .line 101
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->alv()Ljava/util/List;

    move-result-object v0

    .line 102
    new-instance v7, Lcom/mimikko/mimikkoui/launcher3/customization/model/d;

    .line 105
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/4 v1, 0x0

    invoke-direct {v7, v1, v1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/d;-><init>(Ljava/lang/Runnable;Ljava/lang/Runnable;[Ljava/lang/String;)V

    .line 106
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->CG:Lcom/android/launcher3/ad;

    sget-object v4, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->CO:Lcom/android/launcher3/model/c;

    iget-object v5, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->CN:Lcom/android/launcher3/b;

    iget-object v6, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->CF:Lcom/android/launcher3/ap;

    move-object v1, v7

    move-object v3, p0

    invoke-virtual/range {v1 .. v6}, Lcom/mimikko/mimikkoui/launcher3/customization/model/d;->a(Lcom/android/launcher3/ad;Lcom/android/launcher3/LauncherModel;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;Ljava/util/concurrent/Executor;)V

    .line 107
    invoke-virtual {v7}, Lcom/mimikko/mimikkoui/launcher3/customization/model/d;->run()V

    return-void
.end method

.method public static synthetic lambda$RfyqRCLDFu2Ck_PNleAgLF3ysMk(Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->a(Ljava/util/concurrent/CountDownLatch;)V

    return-void
.end method

.method public static synthetic lambda$zQ5Dd5vISQuv-MQbjX1sltGV-TM(Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->alA()V

    return-void
.end method

.method private rE()V
    .locals 5

    const-string v0, "Launcher.Model#updateIconCache"

    .line 139
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 141
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 142
    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->CO:Lcom/android/launcher3/model/c;

    monitor-enter v1

    .line 143
    :try_start_0
    sget-object v2, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->CO:Lcom/android/launcher3/model/c;

    iget-object v2, v2, Lcom/android/launcher3/model/c;->acS:Lcom/android/launcher3/util/n;

    invoke-virtual {v2}, Lcom/android/launcher3/util/n;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/launcher3/aa;

    .line 144
    instance-of v4, v3, Lcom/android/launcher3/bb;

    if-eqz v4, :cond_1

    .line 145
    check-cast v3, Lcom/android/launcher3/bb;

    .line 146
    invoke-virtual {v3}, Lcom/android/launcher3/bb;->mr()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Lcom/android/launcher3/bb;->iQ()Landroid/content/ComponentName;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 147
    invoke-virtual {v3}, Lcom/android/launcher3/bb;->iQ()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 149
    :cond_1
    instance-of v4, v3, Lcom/android/launcher3/af;

    if-eqz v4, :cond_0

    .line 150
    check-cast v3, Lcom/android/launcher3/af;

    const/4 v4, 0x2

    .line 151
    invoke-virtual {v3, v4}, Lcom/android/launcher3/af;->ac(I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 152
    iget-object v3, v3, Lcom/android/launcher3/af;->Cm:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 156
    :cond_2
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 157
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v1}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/launcher3/t;->b(Ljava/util/Set;)V

    const-string v0, "Launcher.Model#updateIconCache"

    .line 158
    invoke-static {v0}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception v0

    .line 156
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)V
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->CG:Lcom/android/launcher3/ad;

    invoke-virtual {v0}, Lcom/android/launcher3/ad;->ky()Lcom/mimikko/mimikkoui/launcher3/customization/model/a;

    move-result-object v0

    .line 80
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->alw()Lcom/mimikko/mimikkoui/launcher3/customization/b;

    move-result-object v1

    .line 81
    invoke-virtual {v1, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/b;->a(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)V

    const/4 v1, 0x0

    .line 82
    invoke-interface {p1, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;->N(Z)V

    .line 83
    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/a;->a(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)V

    const/4 p1, 0x1

    .line 84
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->dS(Z)V

    return-void
.end method

.method public alv()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->CN:Lcom/android/launcher3/b;

    invoke-virtual {v0}, Lcom/android/launcher3/b;->size()I

    move-result v0

    .line 46
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 48
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->CN:Lcom/android/launcher3/b;

    invoke-virtual {v3, v2}, Lcom/android/launcher3/b;->K(I)Lcom/android/launcher3/e;

    move-result-object v3

    .line 49
    iget-object v4, v3, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    if-eqz v4, :cond_0

    .line 50
    iget-object v3, v3, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public alw()Lcom/mimikko/mimikkoui/launcher3/customization/b;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->CN:Lcom/android/launcher3/b;

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/b;

    return-object v0
.end method

.method public alx()Z
    .locals 1

    .line 88
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->cqU:Z

    return v0
.end method

.method public alz()V
    .locals 4

    .line 121
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 122
    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/c;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/c;-><init>()V

    .line 123
    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/customization/model/-$$Lambda$MimikkoLauncherModel$RfyqRCLDFu2Ck_PNleAgLF3ysMk;

    invoke-direct {v2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/-$$Lambda$MimikkoLauncherModel$RfyqRCLDFu2Ck_PNleAgLF3ysMk;-><init>(Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/model/c;->z(Ljava/lang/Runnable;)V

    .line 124
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    const-wide/16 v1, 0x1e

    .line 126
    :try_start_0
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 128
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 132
    :goto_0
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/model/-$$Lambda$MimikkoLauncherModel$zQ5Dd5vISQuv-MQbjX1sltGV-TM;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/-$$Lambda$MimikkoLauncherModel$zQ5Dd5vISQuv-MQbjX1sltGV-TM;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;)V

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->h(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 133
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->c(Lcom/android/launcher3/util/u;)V

    return-void
.end method

.method public b(Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 3

    .line 63
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->alv()Ljava/util/List;

    move-result-object v0

    .line 64
    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/model/d;

    .line 67
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {v1, p1, p2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/d;-><init>(Ljava/lang/Runnable;Ljava/lang/Runnable;[Ljava/lang/String;)V

    .line 64
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->a(Lcom/android/launcher3/LauncherModel$d;)V

    return-void
.end method

.method public dS(Z)V
    .locals 0

    .line 96
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->cqU:Z

    return-void
.end method

.method public gM()V
    .locals 0

    .line 112
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->alz()V

    return-void
.end method

.method public gN()V
    .locals 0

    return-void
.end method
