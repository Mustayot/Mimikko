.class public Lcom/android/launcher3/compat/t;
.super Lcom/android/launcher3/compat/s;
.source "UserManagerCompatV17.java"


# static fields
.field private static final SS:Ljava/lang/String; = "user_creation_time_"


# instance fields
.field protected ST:Lcom/android/launcher3/util/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/launcher3/util/n<",
            "Landroid/os/UserHandle;",
            ">;"
        }
    .end annotation
.end field

.field protected SU:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/os/UserHandle;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field protected Sm:Landroid/os/UserManager;

.field private final mContext:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 30
    invoke-direct {p0}, Lcom/android/launcher3/compat/s;-><init>()V

    const-string v0, "user"

    .line 31
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    iput-object v0, p0, Lcom/android/launcher3/compat/t;->Sm:Landroid/os/UserManager;

    .line 32
    iput-object p1, p0, Lcom/android/launcher3/compat/t;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/compat/r;)J
    .locals 2

    .line 36
    monitor-enter p0

    .line 37
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/compat/t;->SU:Ljava/util/HashMap;

    if-eqz v0, :cond_1

    .line 38
    iget-object v0, p0, Lcom/android/launcher3/compat/t;->SU:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    if-nez p1, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    .line 39
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    :goto_0
    monitor-exit p0

    return-wide v0

    .line 41
    :cond_1
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 42
    iget-object v0, p0, Lcom/android/launcher3/compat/t;->Sm:Landroid/os/UserManager;

    invoke-virtual {p1}, Lcom/android/launcher3/compat/r;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/os/UserManager;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v0

    return-wide v0

    :catchall_0
    move-exception p1

    .line 41
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public a(Ljava/lang/CharSequence;Landroid/os/UserHandle;)Ljava/lang/CharSequence;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getSerialNumberForUser(Landroid/os/UserHandle;)J
    .locals 2

    .line 96
    monitor-enter p0

    .line 97
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/compat/t;->SU:Ljava/util/HashMap;

    if-eqz v0, :cond_1

    .line 98
    iget-object v0, p0, Lcom/android/launcher3/compat/t;->SU:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    if-nez p1, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    .line 99
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    :goto_0
    monitor-exit p0

    return-wide v0

    .line 101
    :cond_1
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 102
    iget-object v0, p0, Lcom/android/launcher3/compat/t;->Sm:Landroid/os/UserManager;

    invoke-virtual {v0, p1}, Landroid/os/UserManager;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v0

    return-wide v0

    :catchall_0
    move-exception p1

    .line 101
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public getUserCreationTime(Landroid/os/UserHandle;)J
    .locals 4

    .line 62
    iget-object v0, p0, Lcom/android/launcher3/compat/t;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/launcher3/util/q;->aR(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 63
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "user_creation_time_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/compat/t;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 64
    invoke-interface {v0, p1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 65
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {v1, p1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    const-wide/16 v1, 0x0

    .line 67
    invoke-interface {v0, p1, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getUserForSerialNumber(J)Landroid/os/UserHandle;
    .locals 1

    .line 47
    monitor-enter p0

    .line 48
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/compat/t;->ST:Lcom/android/launcher3/util/n;

    if-eqz v0, :cond_0

    .line 49
    iget-object v0, p0, Lcom/android/launcher3/compat/t;->ST:Lcom/android/launcher3/util/n;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/util/n;->get(J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/UserHandle;

    monitor-exit p0

    return-object p1

    .line 51
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    iget-object v0, p0, Lcom/android/launcher3/compat/t;->Sm:Landroid/os/UserManager;

    invoke-virtual {v0, p1, p2}, Landroid/os/UserManager;->getUserForSerialNumber(J)Landroid/os/UserHandle;

    move-result-object p1

    return-object p1

    :catchall_0
    move-exception p1

    .line 51
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public getUserProfiles()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/os/UserHandle;",
            ">;"
        }
    .end annotation

    .line 89
    new-instance v0, Lcom/android/launcher3/compat/t$1;

    invoke-direct {v0, p0}, Lcom/android/launcher3/compat/t$1;-><init>(Lcom/android/launcher3/compat/t;)V

    return-object v0
.end method

.method public isDemoUser()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isQuietModeEnabled(Landroid/os/UserHandle;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public isUserUnlocked(Landroid/os/UserHandle;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public oZ()V
    .locals 5

    .line 107
    monitor-enter p0

    .line 108
    :try_start_0
    new-instance v0, Lcom/android/launcher3/util/n;

    invoke-direct {v0}, Lcom/android/launcher3/util/n;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/compat/t;->ST:Lcom/android/launcher3/util/n;

    .line 109
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lcom/android/launcher3/compat/t;->SU:Ljava/util/HashMap;

    .line 110
    invoke-static {}, Lcom/android/launcher3/compat/r;->oX()Lcom/android/launcher3/compat/r;

    move-result-object v0

    .line 111
    iget-object v1, p0, Lcom/android/launcher3/compat/t;->Sm:Landroid/os/UserManager;

    invoke-virtual {v0}, Lcom/android/launcher3/compat/r;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/UserManager;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v1

    .line 112
    iget-object v3, p0, Lcom/android/launcher3/compat/t;->ST:Lcom/android/launcher3/util/n;

    invoke-virtual {v0}, Lcom/android/launcher3/compat/r;->getUser()Landroid/os/UserHandle;

    move-result-object v4

    invoke-virtual {v3, v1, v2, v4}, Lcom/android/launcher3/util/n;->put(JLjava/lang/Object;)V

    .line 113
    iget-object v3, p0, Lcom/android/launcher3/compat/t;->SU:Ljava/util/HashMap;

    invoke-virtual {v0}, Lcom/android/launcher3/compat/r;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
