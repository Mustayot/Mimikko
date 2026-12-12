.class public abstract Lcom/android/launcher3/compat/m;
.super Ljava/lang/Object;
.source "PackageInstallerCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/compat/m$a;
    }
.end annotation


# static fields
.field public static final SA:I = 0x0

.field public static final SB:I = 0x1

.field private static SC:Lcom/android/launcher3/compat/m; = null

.field public static final STATUS_FAILED:I = 0x2

.field private static final Ss:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 35
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/launcher3/compat/m;->Ss:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ao(Landroid/content/Context;)Lcom/android/launcher3/compat/m;
    .locals 2

    .line 39
    sget-object v0, Lcom/android/launcher3/compat/m;->Ss:Ljava/lang/Object;

    monitor-enter v0

    .line 40
    :try_start_0
    sget-object v1, Lcom/android/launcher3/compat/m;->SC:Lcom/android/launcher3/compat/m;

    if-nez v1, :cond_1

    .line 42
    sget-boolean v1, Lcom/android/launcher3/bf;->Jv:Z

    if-eqz v1, :cond_0

    .line 43
    new-instance v1, Lcom/android/launcher3/compat/o;

    invoke-direct {v1, p0}, Lcom/android/launcher3/compat/o;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/launcher3/compat/m;->SC:Lcom/android/launcher3/compat/m;

    goto :goto_0

    .line 45
    :cond_0
    new-instance v1, Lcom/android/launcher3/compat/n;

    invoke-direct {v1, p0}, Lcom/android/launcher3/compat/n;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/launcher3/compat/m;->SC:Lcom/android/launcher3/compat/m;

    .line 50
    :cond_1
    :goto_0
    sget-object p0, Lcom/android/launcher3/compat/m;->SC:Lcom/android/launcher3/compat/m;

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    .line 51
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method


# virtual methods
.method public abstract oP()Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end method

.method public abstract oQ()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/PackageInstaller$SessionInfo;",
            ">;"
        }
    .end annotation
.end method

.method public abstract onStop()V
.end method
