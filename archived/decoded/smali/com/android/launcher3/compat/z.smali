.class public abstract Lcom/android/launcher3/compat/z;
.super Ljava/lang/Object;
.source "WallpaperManagerCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/compat/z$a;
    }
.end annotation


# static fields
.field private static final Ss:Ljava/lang/Object;

.field private static Tc:Lcom/android/launcher3/compat/z;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/launcher3/compat/z;->Ss:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static aq(Landroid/content/Context;)Lcom/android/launcher3/compat/z;
    .locals 2

    .line 30
    sget-object v0, Lcom/android/launcher3/compat/z;->Ss:Ljava/lang/Object;

    monitor-enter v0

    .line 31
    :try_start_0
    sget-object v1, Lcom/android/launcher3/compat/z;->Tc:Lcom/android/launcher3/compat/z;

    if-nez v1, :cond_1

    .line 32
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 34
    sget-boolean v1, Lcom/android/launcher3/bf;->Jp:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 36
    :try_start_1
    new-instance v1, Lcom/android/launcher3/compat/aa;

    invoke-direct {v1, p0}, Lcom/android/launcher3/compat/aa;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/launcher3/compat/z;->Tc:Lcom/android/launcher3/compat/z;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 41
    :catch_0
    :cond_0
    :try_start_2
    sget-object v1, Lcom/android/launcher3/compat/z;->Tc:Lcom/android/launcher3/compat/z;

    if-nez v1, :cond_1

    .line 42
    new-instance v1, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;

    invoke-direct {v1, p0}, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/launcher3/compat/z;->Tc:Lcom/android/launcher3/compat/z;

    .line 45
    :cond_1
    sget-object p0, Lcom/android/launcher3/compat/z;->Tc:Lcom/android/launcher3/compat/z;

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    .line 46
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method


# virtual methods
.method public abstract a(Lcom/android/launcher3/compat/z$a;)V
.end method

.method public abstract aX(I)Lcom/android/launcher3/compat/y;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end method
