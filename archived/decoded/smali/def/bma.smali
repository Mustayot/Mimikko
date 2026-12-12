.class public Ldef/bma;
.super Ljava/lang/Object;
.source "UserUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "UserUtils"

.field private static final dvI:Ljava/lang/String; = "mimikko_user.db"

.field private static final dvJ:I = 0x5

.field private static volatile dvK:Ldef/bma;


# instance fields
.field private diP:Ldef/bra;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;"
        }
    .end annotation
.end field

.field private dsY:Lcom/mimikko/user/beans/models/UserEntity;

.field private mContext:Landroid/content/Context;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 50
    iput-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    return-void
.end method

.method private static synthetic a(Lcom/mimikko/user/beans/UserVipInfo;Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string p1, "UserUtils"

    .line 301
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateUserVipInfo error"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static aCU()Ldef/bma;
    .locals 3

    .line 57
    sget-object v0, Ldef/bma;->dvK:Ldef/bma;

    if-nez v0, :cond_1

    .line 58
    const-class v0, Ldef/bma;

    monitor-enter v0

    .line 59
    :try_start_0
    sget-object v1, Ldef/bma;->dvK:Ldef/bma;

    if-nez v1, :cond_0

    .line 60
    new-instance v1, Ldef/bma;

    invoke-direct {v1}, Ldef/bma;-><init>()V

    sput-object v1, Ldef/bma;->dvK:Ldef/bma;

    .line 61
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v1

    sget-object v2, Ldef/bma;->dvK:Ldef/bma;

    invoke-virtual {v1, v2}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    .line 63
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 65
    :cond_1
    :goto_0
    sget-object v0, Ldef/bma;->dvK:Ldef/bma;

    return-object v0
.end method

.method private aCV()V
    .locals 4

    .line 87
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    if-nez v0, :cond_1

    .line 88
    monitor-enter p0

    .line 89
    :try_start_0
    iget-object v0, p0, Ldef/bma;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bjv;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "key_user_id"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 90
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 91
    invoke-virtual {p0}, Ldef/bma;->axp()Ldef/bra;

    move-result-object v1

    const-class v2, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v1, v2, v0}, Ldef/bra;->j(Ljava/lang/Class;Ljava/lang/Object;)Lio/reactivex/Maybe;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/Maybe;->blockingGet()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/beans/models/UserEntity;

    iput-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    .line 93
    :cond_0
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_1
    :goto_0
    # PATCH v5: 服务器已死从未登录成功时，创建纯内存兜底用户实体（不写数据库，零崩溃风险）
    # 头像/ID 用 SharedPreferences 持久化（key_local_avatar / key_local_id）
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    if-nez v0, :cond_patch_end

    new-instance v0, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-direct {v0}, Lcom/mimikko/user/beans/models/UserEntity;-><init>()V

    iget-object v1, p0, Ldef/bma;->mContext:Landroid/content/Context;

    invoke-static {v1}, Ldef/bjv;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "key_local_id"

    const-string v3, "local_unlock_user"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/mimikko/user/beans/models/UserEntity;->setId(Ljava/lang/String;)V

    const-string v2, "key_local_avatar"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/mimikko/user/beans/models/UserEntity;->setAvatar(Ljava/lang/String;)V

    iput-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    :cond_patch_end
    return-void
.end method

.method private g(Lcom/mimikko/user/beans/UserInformation;)V
    .locals 1

    .line 422
    invoke-static {}, Ldef/blz;->aCQ()Ldef/blz;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/blz;->e(Lcom/mimikko/user/beans/UserInformation;)V

    return-void
.end method

.method private ho(Landroid/content/Context;)Lcom/mimikko/user/beans/UserInformation;
    .locals 1

    .line 418
    invoke-static {}, Ldef/blz;->aCQ()Ldef/blz;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/blz;->hm(Landroid/content/Context;)Lcom/mimikko/user/beans/UserInformation;

    move-result-object p1

    return-object p1
.end method

.method private synthetic i(Lcom/mimikko/user/beans/models/UserEntity;)Lcom/mimikko/user/beans/models/UserEntity;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 340
    iget-object v0, p0, Ldef/bma;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bjv;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "key_user_id"

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/UserEntity;->getUserid()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-object p1
.end method

.method private static synthetic j(Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string p0, "UserUtils"

    const-string v0, "updateUserVipInfo: success"

    .line 303
    invoke-static {p0, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic k(Lcom/mimikko/user/beans/models/UserEntity;)Lcom/mimikko/user/beans/models/UserEntity;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 162
    iget-object v0, p0, Ldef/bma;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bjv;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "key_user_id"

    .line 163
    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/UserEntity;->getUserid()Ljava/lang/String;

    move-result-object v2

    .line 162
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 163
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-object p1
.end method

.method public static synthetic lambda$As5yo2RhEm80rtrjszSA_mVEP7w(Lcom/mimikko/user/beans/UserVipInfo;Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0, p1}, Ldef/bma;->a(Lcom/mimikko/user/beans/UserVipInfo;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$B-uKvAiNRQLohxChy_VfltgZPnM(Ldef/bma;Lcom/mimikko/user/beans/models/UserEntity;)Lcom/mimikko/user/beans/models/UserEntity;
    .locals 0

    invoke-direct {p0, p1}, Ldef/bma;->k(Lcom/mimikko/user/beans/models/UserEntity;)Lcom/mimikko/user/beans/models/UserEntity;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$i67A9tlBxuJTWa_6xjhXz8F_kgg(Lcom/mimikko/user/beans/models/UserEntity;)V
    .locals 0

    invoke-static {p0}, Ldef/bma;->j(Lcom/mimikko/user/beans/models/UserEntity;)V

    return-void
.end method

.method public static synthetic lambda$kUaZNB4yCU-gVyy3jwUj8HasM9A(Ldef/bma;Lcom/mimikko/user/beans/models/UserEntity;)Lcom/mimikko/user/beans/models/UserEntity;
    .locals 0

    invoke-direct {p0, p1}, Ldef/bma;->i(Lcom/mimikko/user/beans/models/UserEntity;)Lcom/mimikko/user/beans/models/UserEntity;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public declared-synchronized Xq()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public a(Lcom/mimikko/user/beans/UserVipInfo;)Z
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 294
    invoke-direct {p0}, Ldef/bma;->aCV()V

    .line 295
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    if-eqz v0, :cond_0

    const-string v0, "UserUtils"

    .line 296
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateUserVipInfo: userVipInfo="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/beans/models/UserEntity;->setVipInfo(Lcom/mimikko/user/beans/UserVipInfo;)V

    .line 298
    invoke-virtual {p0}, Ldef/bma;->axp()Ldef/bra;

    move-result-object v0

    iget-object v1, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0, v1}, Ldef/bra;->cs(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object v0

    .line 299
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Single;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Single;

    move-result-object v0

    .line 300
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Single;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Single;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$bma$As5yo2RhEm80rtrjszSA_mVEP7w;

    invoke-direct {v1, p1}, Ldef/-$$Lambda$bma$As5yo2RhEm80rtrjszSA_mVEP7w;-><init>(Lcom/mimikko/user/beans/UserVipInfo;)V

    .line 301
    invoke-virtual {v0, v1}, Lio/reactivex/Single;->doOnError(Lio/reactivex/functions/Consumer;)Lio/reactivex/Single;

    move-result-object p1

    sget-object v0, Ldef/-$$Lambda$bma$i67A9tlBxuJTWa_6xjhXz8F_kgg;->INSTANCE:Ldef/-$$Lambda$bma$i67A9tlBxuJTWa_6xjhXz8F_kgg;

    .line 302
    invoke-virtual {p1, v0}, Lio/reactivex/Single;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public declared-synchronized a(Lcom/mimikko/user/beans/models/User;)Z
    .locals 4

    monitor-enter p0

    .line 145
    :try_start_0
    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->getQqOpenid()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->getQqOpenid()Ljava/lang/String;

    move-result-object v0

    const-string v3, ""

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 146
    :goto_1
    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->getWxOpenid()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->getWxOpenid()Ljava/lang/String;

    move-result-object p1

    const-string v3, ""

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    const/4 p1, 0x0

    goto :goto_3

    :cond_3
    :goto_2
    const/4 p1, 0x1

    :goto_3
    and-int/2addr p1, v0

    if-nez p1, :cond_4

    const/4 v1, 0x1

    .line 147
    :cond_4
    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    .line 144
    monitor-exit p0

    throw p1
.end method

.method public a(Lcom/mimikko/user/theme/ThemeInfo;)Z
    .locals 1
    .param p1    # Lcom/mimikko/user/theme/ThemeInfo;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 328
    iget-object v0, p0, Ldef/bma;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/mimikko/common/utils/g;->W(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/mimikko/user/theme/a;->ap(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public aCW()Lcom/mimikko/user/beans/models/UserEntity;
    .locals 1

    .line 99
    invoke-direct {p0}, Ldef/bma;->aCV()V

    .line 100
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    return-object v0
.end method

.method public aCX()Lcom/mimikko/user/beans/UserInformation;
    .locals 1

    .line 272
    invoke-direct {p0}, Ldef/bma;->aCV()V

    .line 273
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/models/UserEntity;->getExtraInfo()Lcom/mimikko/user/beans/UserInformation;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public aCY()Lcom/mimikko/user/beans/models/ThemeInfoEntity;
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 312
    invoke-virtual {p0}, Ldef/bma;->axp()Ldef/bra;

    move-result-object v0

    .line 313
    const-class v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;

    const/4 v2, 0x0

    new-array v2, v2, [Lio/requery/meta/n;

    invoke-virtual {v0, v1, v2}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v0

    .line 314
    invoke-interface {v0}, Lio/requery/query/aq;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/brc;

    .line 315
    invoke-virtual {v0}, Ldef/brc;->aHI()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;

    return-object v0
.end method

.method public aCZ()Lcom/mimikko/user/theme/ThemeInfo;
    .locals 2

    .line 319
    iget-object v0, p0, Ldef/bma;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/user/theme/a;->hj(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 320
    const-class v1, Lcom/mimikko/user/theme/ThemeInfo;

    invoke-static {v0, v1}, Lcom/mimikko/common/utils/g;->e(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/theme/ThemeInfo;

    if-nez v0, :cond_0

    .line 322
    iget-object v0, p0, Ldef/bma;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mimikko/user/theme/a;->hl(Landroid/content/Context;)Lcom/mimikko/user/theme/ThemeInfo;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public aDa()V
    .locals 3

    .line 389
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const v2, 0x30001

    invoke-virtual {v0, v2, v1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    return-void
.end method

.method public avA()Ljava/lang/String;
    .locals 1

    .line 182
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/models/UserEntity;->getAvatar()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public axp()Ldef/bra;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bra<",
            "Lio/requery/v;",
            ">;"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Ldef/bma;->diP:Ldef/bra;

    if-nez v0, :cond_0

    .line 75
    iget-object v0, p0, Ldef/bma;->mContext:Landroid/content/Context;

    .line 76
    new-instance v1, Ldef/blx;

    sget-object v2, Lcom/mimikko/user/beans/models/Models;->DEFAULT:Lio/requery/meta/f;

    const-string v3, "mimikko_user.db"

    const/4 v4, 0x5

    invoke-direct {v1, v0, v2, v3, v4}, Ldef/blx;-><init>(Landroid/content/Context;Lio/requery/meta/f;Ljava/lang/String;I)V

    .line 80
    invoke-virtual {v1}, Ldef/blx;->getConfiguration()Lio/requery/sql/m;

    move-result-object v0

    .line 81
    new-instance v1, Lio/requery/sql/t;

    invoke-direct {v1, v0}, Lio/requery/sql/t;-><init>(Lio/requery/sql/m;)V

    invoke-static {v1}, Ldef/bre;->a(Lio/requery/a;)Ldef/bra;

    move-result-object v0

    iput-object v0, p0, Ldef/bma;->diP:Ldef/bra;

    .line 83
    :cond_0
    iget-object v0, p0, Ldef/bma;->diP:Ldef/bra;

    return-object v0
.end method

.method public b(Lcom/mimikko/user/beans/models/User;)V
    .locals 2

    .line 367
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    if-nez v0, :cond_0

    .line 368
    new-instance v0, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-direct {v0}, Lcom/mimikko/user/beans/models/UserEntity;-><init>()V

    iput-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    .line 370
    :cond_0
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->getUserid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/beans/models/UserEntity;->setUserid(Ljava/lang/String;)V

    .line 371
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/beans/models/UserEntity;->setId(Ljava/lang/String;)V

    .line 372
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->getEmail()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/beans/models/UserEntity;->setEmail(Ljava/lang/String;)V

    .line 373
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->getPhonenum()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/beans/models/UserEntity;->setPhonenum(Ljava/lang/String;)V

    .line 374
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->getToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/beans/models/UserEntity;->setToken(Ljava/lang/String;)V

    .line 375
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->getAvatar()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/beans/models/UserEntity;->setAvatar(Ljava/lang/String;)V

    .line 376
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->getSignintime()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/beans/models/UserEntity;->setSignintime(Ljava/util/Date;)V

    .line 377
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->isModifyUserName()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/beans/models/UserEntity;->setModifyUserName(Z)V

    .line 378
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->getQqOpenid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/beans/models/UserEntity;->setQqOpenid(Ljava/lang/String;)V

    .line 379
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->getWxOpenid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/beans/models/UserEntity;->setWxOpenid(Ljava/lang/String;)V

    .line 380
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->getWbOpenid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/beans/models/UserEntity;->setWbOpenid(Ljava/lang/String;)V

    .line 381
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->isEnable()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/beans/models/UserEntity;->setEnable(Z)V

    .line 382
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->isSigned()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/beans/models/UserEntity;->setSigned(Z)V

    .line 383
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->isVip()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/beans/models/UserEntity;->setVip(Z)V

    .line 384
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->getExtraInfo()Lcom/mimikko/user/beans/UserInformation;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/beans/models/UserEntity;->setExtraInfo(Lcom/mimikko/user/beans/UserInformation;)V

    .line 385
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1}, Lcom/mimikko/user/beans/models/User;->getVipInfo()Lcom/mimikko/user/beans/UserVipInfo;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mimikko/user/beans/models/UserEntity;->setVipInfo(Lcom/mimikko/user/beans/UserVipInfo;)V

    return-void
.end method

.method public declared-synchronized f(Lcom/mimikko/user/beans/UserInformation;)V
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    monitor-enter p0

    .line 278
    :try_start_0
    invoke-direct {p0}, Ldef/bma;->aCV()V

    .line 279
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    if-eqz v0, :cond_0

    const-string v0, "UserUtils"

    .line 280
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateUserExtraInfo: userInfo="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 281
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/beans/models/UserEntity;->setExtraInfo(Lcom/mimikko/user/beans/UserInformation;)V

    .line 282
    invoke-direct {p0, p1}, Ldef/bma;->g(Lcom/mimikko/user/beans/UserInformation;)V

    .line 283
    invoke-virtual {p0}, Ldef/bma;->axp()Ldef/bra;

    move-result-object p1

    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1, v0}, Ldef/bra;->cs(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 285
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 277
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized fC(Z)Z
    .locals 3

    monitor-enter p0

    .line 130
    :try_start_0
    invoke-direct {p0}, Ldef/bma;->aCV()V

    .line 131
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/models/UserEntity;->isVip()Z

    move-result v0

    if-eq v0, p1, :cond_0

    const-string v0, "UserUtils"

    .line 132
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateVipStatus: isVip="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/beans/models/UserEntity;->setVip(Z)V

    .line 134
    invoke-virtual {p0}, Ldef/bma;->axp()Ldef/bra;

    move-result-object p1

    .line 135
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1, v0}, Ldef/bra;->cs(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    .line 136
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    const v0, 0x30007

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 137
    monitor-exit p0

    return v1

    :cond_0
    const/4 p1, 0x0

    .line 139
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    .line 129
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized fD(Z)Z
    .locals 2

    monitor-enter p0

    .line 222
    :try_start_0
    invoke-direct {p0}, Ldef/bma;->aCV()V

    .line 223
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 224
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/beans/models/UserEntity;->setModifyUserName(Z)V

    .line 225
    invoke-virtual {p0}, Ldef/bma;->axp()Ldef/bra;

    move-result-object p1

    .line 226
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1, v0}, Ldef/bra;->cs(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    monitor-exit p0

    return v1

    .line 228
    :cond_1
    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    .line 221
    monitor-exit p0

    throw p1
.end method

.method public fE(Z)V
    .locals 0
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30002
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 362
    invoke-virtual {p0}, Ldef/bma;->logout()V

    .line 363
    invoke-static {}, Ldef/bjl;->avl()Ldef/bjl;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bjl;->avm()V

    return-void
.end method

.method public declared-synchronized g(Lcom/mimikko/user/beans/models/UserEntity;)Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            ")",
            "Lio/reactivex/Single<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 155
    :try_start_0
    invoke-direct {p0}, Ldef/bma;->aCV()V

    .line 156
    invoke-virtual {p0, p1}, Ldef/bma;->b(Lcom/mimikko/user/beans/models/User;)V

    .line 157
    invoke-virtual {p0}, Ldef/bma;->axp()Ldef/bra;

    move-result-object p1

    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1, v0}, Ldef/bra;->ct(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    .line 158
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Single;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Single;

    move-result-object p1

    .line 159
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Single;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Single;

    move-result-object p1

    sget-object v0, Ldef/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;->INSTANCE:Ldef/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;

    .line 160
    invoke-virtual {p1, v0}, Lio/reactivex/Single;->doOnError(Lio/reactivex/functions/Consumer;)Lio/reactivex/Single;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$bma$B-uKvAiNRQLohxChy_VfltgZPnM;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$bma$B-uKvAiNRQLohxChy_VfltgZPnM;-><init>(Ldef/bma;)V

    .line 161
    invoke-virtual {p1, v0}, Lio/reactivex/Single;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Single;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 157
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 154
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getToken()Ljava/lang/String;
    .locals 1

    monitor-enter p0

    .line 105
    :try_start_0
    invoke-direct {p0}, Ldef/bma;->aCV()V

    .line 106
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/models/UserEntity;->getToken()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 104
    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getUserId()Ljava/lang/String;
    .locals 1

    monitor-enter p0

    .line 169
    :try_start_0
    invoke-virtual {p0}, Ldef/bma;->aCW()Lcom/mimikko/user/beans/models/UserEntity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 171
    invoke-virtual {v0}, Lcom/mimikko/user/beans/models/UserEntity;->getUserid()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 173
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 168
    monitor-exit p0

    throw v0
.end method

.method public getUserName()Ljava/lang/String;
    .locals 1

    .line 207
    invoke-direct {p0}, Ldef/bma;->aCV()V

    .line 208
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/models/UserEntity;->getId()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getVipInfo()Lcom/mimikko/user/beans/UserVipInfo;
    .locals 1

    .line 288
    invoke-direct {p0}, Ldef/bma;->aCV()V

    .line 289
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0}, Lcom/mimikko/user/beans/models/UserEntity;->getVipInfo()Lcom/mimikko/user/beans/UserVipInfo;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public declared-synchronized h(Lcom/mimikko/user/beans/models/UserEntity;)Lio/reactivex/Single;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            ")",
            "Lio/reactivex/Single<",
            "Lcom/mimikko/user/beans/models/UserEntity;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 332
    :try_start_0
    invoke-direct {p0}, Ldef/bma;->aCV()V

    .line 333
    invoke-virtual {p0, p1}, Ldef/bma;->b(Lcom/mimikko/user/beans/models/User;)V

    const-string p1, "UserUtils"

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "saveLoginInfo: mUser="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 335
    invoke-virtual {p0}, Ldef/bma;->axp()Ldef/bra;

    move-result-object p1

    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1, v0}, Ldef/bra;->ct(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    .line 336
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Single;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Single;

    move-result-object p1

    .line 337
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Single;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Single;

    move-result-object p1

    sget-object v0, Ldef/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;->INSTANCE:Ldef/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;

    .line 338
    invoke-virtual {p1, v0}, Lio/reactivex/Single;->doOnError(Lio/reactivex/functions/Consumer;)Lio/reactivex/Single;

    move-result-object p1

    new-instance v0, Ldef/-$$Lambda$bma$kUaZNB4yCU-gVyy3jwUj8HasM9A;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$bma$kUaZNB4yCU-gVyy3jwUj8HasM9A;-><init>(Ldef/bma;)V

    .line 339
    invoke-virtual {p1, v0}, Lio/reactivex/Single;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Single;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 343
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 331
    monitor-exit p0

    throw p1
.end method

.method public hn(Landroid/content/Context;)Lcom/mimikko/user/beans/UserInformation;
    .locals 2

    .line 393
    invoke-static {}, Ldef/blz;->aCQ()Ldef/blz;

    move-result-object v0

    invoke-virtual {v0}, Ldef/blz;->aCR()Lcom/mimikko/user/beans/UserInformation;

    move-result-object v0

    .line 394
    invoke-virtual {p0}, Ldef/bma;->aCX()Lcom/mimikko/user/beans/UserInformation;

    move-result-object v1

    if-eqz v0, :cond_0

    .line 397
    invoke-static {}, Ldef/blz;->aCQ()Ldef/blz;

    move-result-object v1

    invoke-virtual {v1}, Ldef/blz;->aCS()V

    goto :goto_0

    :cond_0
    if-nez v1, :cond_1

    .line 399
    invoke-direct {p0, p1}, Ldef/bma;->ho(Landroid/content/Context;)Lcom/mimikko/user/beans/UserInformation;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v1

    .line 402
    :goto_0
    invoke-virtual {v0}, Lcom/mimikko/user/beans/UserInformation;->getBirthday()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 404
    invoke-direct {p0, p1}, Ldef/bma;->ho(Landroid/content/Context;)Lcom/mimikko/user/beans/UserInformation;

    move-result-object p1

    .line 405
    invoke-virtual {v0}, Lcom/mimikko/user/beans/UserInformation;->clone()Lcom/mimikko/user/beans/UserInformation;

    move-result-object v0

    .line 406
    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getUIName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/beans/UserInformation;->setUIName(Ljava/lang/String;)V

    .line 407
    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getIdentity()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/user/beans/UserInformation;->setIdentity(I)V

    .line 408
    invoke-virtual {p1}, Lcom/mimikko/user/beans/UserInformation;->getBirthday()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mimikko/user/beans/UserInformation;->setBirthday(Ljava/lang/String;)V

    .line 411
    :cond_2
    invoke-virtual {p0}, Ldef/bma;->aCX()Lcom/mimikko/user/beans/UserInformation;

    move-result-object p1

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 412
    invoke-virtual {p0, v0}, Ldef/bma;->f(Lcom/mimikko/user/beans/UserInformation;)V

    :cond_3
    return-object v0
.end method

.method public init(Landroid/content/Context;)V
    .locals 0

    .line 69
    iput-object p1, p0, Ldef/bma;->mContext:Landroid/content/Context;

    return-void
.end method

.method public declared-synchronized isVip()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public declared-synchronized lA(Ljava/lang/String;)Z
    .locals 2

    monitor-enter p0

    .line 110
    :try_start_0
    invoke-direct {p0}, Ldef/bma;->aCV()V

    .line 111
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 112
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/beans/models/UserEntity;->setToken(Ljava/lang/String;)V

    .line 113
    invoke-virtual {p0}, Ldef/bma;->axp()Ldef/bra;

    move-result-object p1

    .line 114
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1, v0}, Ldef/bra;->cs(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    monitor-exit p0

    return v1

    .line 116
    :cond_1
    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    .line 109
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized lB(Ljava/lang/String;)Z
    .locals 3

    monitor-enter p0

    .line 192
    :try_start_0
    invoke-direct {p0}, Ldef/bma;->aCV()V

    # PATCH v5: 头像持久化到 SharedPreferences，不再依赖数据库写库
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/beans/models/UserEntity;->setAvatar(Ljava/lang/String;)V

    iget-object v0, p0, Ldef/bma;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bjv;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "key_local_avatar"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v1, 0x1

    :cond_1
    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    .line 191
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized lC(Ljava/lang/String;)Z
    .locals 3

    monitor-enter p0

    .line 212
    :try_start_0
    invoke-direct {p0}, Ldef/bma;->aCV()V

    # PATCH v5: 改名持久化到 SharedPreferences，不再依赖数据库写库
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/beans/models/UserEntity;->setId(Ljava/lang/String;)V

    iget-object v0, p0, Ldef/bma;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bjv;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "key_local_id"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v1, 0x1

    :cond_1
    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    .line 211
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized lD(Ljava/lang/String;)Z
    .locals 2

    monitor-enter p0

    .line 232
    :try_start_0
    invoke-direct {p0}, Ldef/bma;->aCV()V

    .line 233
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 234
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/beans/models/UserEntity;->setWxOpenid(Ljava/lang/String;)V

    .line 235
    invoke-virtual {p0}, Ldef/bma;->axp()Ldef/bra;

    move-result-object p1

    .line 236
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1, v0}, Ldef/bra;->cs(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    monitor-exit p0

    return v1

    .line 238
    :cond_1
    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    .line 231
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized lE(Ljava/lang/String;)Z
    .locals 2

    monitor-enter p0

    .line 242
    :try_start_0
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 243
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/beans/models/UserEntity;->setQqOpenid(Ljava/lang/String;)V

    .line 244
    invoke-virtual {p0}, Ldef/bma;->axp()Ldef/bra;

    move-result-object p1

    .line 245
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1, v0}, Ldef/bra;->cs(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    monitor-exit p0

    return v1

    .line 247
    :cond_1
    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    .line 241
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized lF(Ljava/lang/String;)Z
    .locals 2

    monitor-enter p0

    .line 251
    :try_start_0
    invoke-direct {p0}, Ldef/bma;->aCV()V

    .line 252
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 253
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/beans/models/UserEntity;->setEmail(Ljava/lang/String;)V

    .line 254
    invoke-virtual {p0}, Ldef/bma;->axp()Ldef/bra;

    move-result-object p1

    .line 255
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1, v0}, Ldef/bra;->cs(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    monitor-exit p0

    return v1

    .line 257
    :cond_1
    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    .line 250
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized lG(Ljava/lang/String;)Z
    .locals 2

    monitor-enter p0

    .line 261
    :try_start_0
    invoke-direct {p0}, Ldef/bma;->aCV()V

    .line 262
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 263
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {v0, p1}, Lcom/mimikko/user/beans/models/UserEntity;->setPhonenum(Ljava/lang/String;)V

    .line 264
    invoke-virtual {p0}, Ldef/bma;->axp()Ldef/bra;

    move-result-object p1

    .line 265
    iget-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    invoke-virtual {p1, v0}, Ldef/bra;->cs(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    monitor-exit p0

    return v1

    .line 267
    :cond_1
    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    .line 260
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized logout()V
    .locals 4

    monitor-enter p0

    :try_start_0
    const-string v0, "UserUtils"

    const-string v1, "logout"

    .line 348
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 349
    iget-object v0, p0, Ldef/bma;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bjv;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 350
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "key_user_id"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "user_key_request_vip_last_date"

    .line 351
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 352
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v0, 0x0

    .line 353
    iput-object v0, p0, Ldef/bma;->dsY:Lcom/mimikko/user/beans/models/UserEntity;

    .line 354
    invoke-virtual {p0}, Ldef/bma;->aDa()V

    .line 355
    invoke-static {}, Ldef/blz;->aCQ()Ldef/blz;

    move-result-object v0

    invoke-virtual {v0}, Ldef/blz;->aCS()V

    .line 356
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    const v1, 0x30004

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    .line 357
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    const v1, 0x30007

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 358
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 347
    monitor-exit p0

    throw v0
.end method
