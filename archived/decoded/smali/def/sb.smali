.class public final Ldef/sb;
.super Ljava/lang/Object;
.source "FactoryPools.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/sb$b;,
        Ldef/sb$c;,
        Ldef/sb$d;,
        Ldef/sb$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FactoryPools"

.field private static final aJV:I = 0x14

.field private static final aJW:Ldef/sb$d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/sb$d<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    new-instance v0, Ldef/sb$1;

    invoke-direct {v0}, Ldef/sb$1;-><init>()V

    sput-object v0, Ldef/sb;->aJW:Ldef/sb$d;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static BJ()Landroid/support/v4/util/Pools$Pool;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Landroid/support/v4/util/Pools$Pool<",
            "Ljava/util/List<",
            "TT;>;>;"
        }
    .end annotation

    const/16 v0, 0x14

    .line 69
    invoke-static {v0}, Ldef/sb;->de(I)Landroid/support/v4/util/Pools$Pool;

    move-result-object v0

    return-object v0
.end method

.method private static BK()Ldef/sb$d;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()",
            "Ldef/sb$d<",
            "TT;>;"
        }
    .end annotation

    .line 114
    sget-object v0, Ldef/sb;->aJW:Ldef/sb$d;

    return-object v0
.end method

.method public static a(ILdef/sb$a;)Landroid/support/v4/util/Pools$Pool;
    .locals 1
    .param p1    # Ldef/sb$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ldef/sb$c;",
            ">(I",
            "Ldef/sb$a<",
            "TT;>;)",
            "Landroid/support/v4/util/Pools$Pool<",
            "TT;>;"
        }
    .end annotation

    .line 40
    new-instance v0, Landroid/support/v4/util/Pools$SimplePool;

    invoke-direct {v0, p0}, Landroid/support/v4/util/Pools$SimplePool;-><init>(I)V

    invoke-static {v0, p1}, Ldef/sb;->a(Landroid/support/v4/util/Pools$Pool;Ldef/sb$a;)Landroid/support/v4/util/Pools$Pool;

    move-result-object p0

    return-object p0
.end method

.method private static a(Landroid/support/v4/util/Pools$Pool;Ldef/sb$a;)Landroid/support/v4/util/Pools$Pool;
    .locals 1
    .param p0    # Landroid/support/v4/util/Pools$Pool;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ldef/sb$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ldef/sb$c;",
            ">(",
            "Landroid/support/v4/util/Pools$Pool<",
            "TT;>;",
            "Ldef/sb$a<",
            "TT;>;)",
            "Landroid/support/v4/util/Pools$Pool<",
            "TT;>;"
        }
    .end annotation

    .line 102
    invoke-static {}, Ldef/sb;->BK()Ldef/sb$d;

    move-result-object v0

    invoke-static {p0, p1, v0}, Ldef/sb;->a(Landroid/support/v4/util/Pools$Pool;Ldef/sb$a;Ldef/sb$d;)Landroid/support/v4/util/Pools$Pool;

    move-result-object p0

    return-object p0
.end method

.method private static a(Landroid/support/v4/util/Pools$Pool;Ldef/sb$a;Ldef/sb$d;)Landroid/support/v4/util/Pools$Pool;
    .locals 1
    .param p0    # Landroid/support/v4/util/Pools$Pool;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ldef/sb$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/sb$d;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/support/v4/util/Pools$Pool<",
            "TT;>;",
            "Ldef/sb$a<",
            "TT;>;",
            "Ldef/sb$d<",
            "TT;>;)",
            "Landroid/support/v4/util/Pools$Pool<",
            "TT;>;"
        }
    .end annotation

    .line 108
    new-instance v0, Ldef/sb$b;

    invoke-direct {v0, p0, p1, p2}, Ldef/sb$b;-><init>(Landroid/support/v4/util/Pools$Pool;Ldef/sb$a;Ldef/sb$d;)V

    return-object v0
.end method

.method public static b(ILdef/sb$a;)Landroid/support/v4/util/Pools$Pool;
    .locals 1
    .param p1    # Ldef/sb$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ldef/sb$c;",
            ">(I",
            "Ldef/sb$a<",
            "TT;>;)",
            "Landroid/support/v4/util/Pools$Pool<",
            "TT;>;"
        }
    .end annotation

    .line 55
    new-instance v0, Landroid/support/v4/util/Pools$SynchronizedPool;

    invoke-direct {v0, p0}, Landroid/support/v4/util/Pools$SynchronizedPool;-><init>(I)V

    invoke-static {v0, p1}, Ldef/sb;->a(Landroid/support/v4/util/Pools$Pool;Ldef/sb$a;)Landroid/support/v4/util/Pools$Pool;

    move-result-object p0

    return-object p0
.end method

.method public static de(I)Landroid/support/v4/util/Pools$Pool;
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I)",
            "Landroid/support/v4/util/Pools$Pool<",
            "Ljava/util/List<",
            "TT;>;>;"
        }
    .end annotation

    .line 85
    new-instance v0, Landroid/support/v4/util/Pools$SynchronizedPool;

    invoke-direct {v0, p0}, Landroid/support/v4/util/Pools$SynchronizedPool;-><init>(I)V

    new-instance p0, Ldef/sb$2;

    invoke-direct {p0}, Ldef/sb$2;-><init>()V

    new-instance v1, Ldef/sb$3;

    invoke-direct {v1}, Ldef/sb$3;-><init>()V

    invoke-static {v0, p0, v1}, Ldef/sb;->a(Landroid/support/v4/util/Pools$Pool;Ldef/sb$a;Ldef/sb$d;)Landroid/support/v4/util/Pools$Pool;

    move-result-object p0

    return-object p0
.end method
