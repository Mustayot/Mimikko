.class public abstract Lcom/android/launcher3/compat/s;
.super Ljava/lang/Object;
.source "UserManagerCompat.java"


# static fields
.field private static SR:Lcom/android/launcher3/compat/s;

.field private static final Ss:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/launcher3/compat/s;->Ss:Ljava/lang/Object;

    return-void
.end method

.method protected constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;
    .locals 2

    .line 34
    sget-object v0, Lcom/android/launcher3/compat/s;->Ss:Ljava/lang/Object;

    monitor-enter v0

    .line 35
    :try_start_0
    sget-object v1, Lcom/android/launcher3/compat/s;->SR:Lcom/android/launcher3/compat/s;

    if-nez v1, :cond_4

    .line 36
    sget-boolean v1, Lcom/android/launcher3/bf;->Jr:Z

    if-eqz v1, :cond_0

    .line 37
    new-instance v1, Lcom/android/launcher3/compat/x;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/android/launcher3/compat/x;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/launcher3/compat/s;->SR:Lcom/android/launcher3/compat/s;

    goto :goto_0

    .line 38
    :cond_0
    sget-boolean v1, Lcom/android/launcher3/bf;->Js:Z

    if-eqz v1, :cond_1

    .line 39
    new-instance v1, Lcom/android/launcher3/compat/w;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/android/launcher3/compat/w;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/launcher3/compat/s;->SR:Lcom/android/launcher3/compat/s;

    goto :goto_0

    .line 40
    :cond_1
    sget-boolean v1, Lcom/android/launcher3/bf;->Jt:Z

    if-eqz v1, :cond_2

    .line 41
    new-instance v1, Lcom/android/launcher3/compat/v;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/android/launcher3/compat/v;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/launcher3/compat/s;->SR:Lcom/android/launcher3/compat/s;

    goto :goto_0

    .line 42
    :cond_2
    sget-boolean v1, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v1, :cond_3

    .line 43
    new-instance v1, Lcom/android/launcher3/compat/u;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/android/launcher3/compat/u;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/launcher3/compat/s;->SR:Lcom/android/launcher3/compat/s;

    goto :goto_0

    .line 45
    :cond_3
    new-instance v1, Lcom/android/launcher3/compat/t;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/android/launcher3/compat/t;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/launcher3/compat/s;->SR:Lcom/android/launcher3/compat/s;

    .line 48
    :cond_4
    :goto_0
    sget-object p0, Lcom/android/launcher3/compat/s;->SR:Lcom/android/launcher3/compat/s;

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    .line 49
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method


# virtual methods
.method public abstract a(Ljava/lang/CharSequence;Landroid/os/UserHandle;)Ljava/lang/CharSequence;
.end method

.method public abstract getSerialNumberForUser(Landroid/os/UserHandle;)J
.end method

.method public abstract getUserCreationTime(Landroid/os/UserHandle;)J
.end method

.method public abstract getUserForSerialNumber(J)Landroid/os/UserHandle;
.end method

.method public abstract getUserProfiles()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/os/UserHandle;",
            ">;"
        }
    .end annotation
.end method

.method public abstract isDemoUser()Z
.end method

.method public abstract isQuietModeEnabled(Landroid/os/UserHandle;)Z
.end method

.method public abstract isUserUnlocked(Landroid/os/UserHandle;)Z
.end method

.method public abstract oZ()V
.end method
