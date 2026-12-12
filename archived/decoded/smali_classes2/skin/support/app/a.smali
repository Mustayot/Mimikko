.class public Lskin/support/app/a;
.super Ljava/lang/Object;
.source "SkinActivityLifecycle.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lskin/support/app/a$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SkinActivityLifecycle"

.field private static volatile egu:Lskin/support/app/a;


# instance fields
.field private egv:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/content/Context;",
            "Lskin/support/app/c;",
            ">;"
        }
    .end annotation
.end field

.field private egw:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/content/Context;",
            "Lskin/support/app/a$a;",
            ">;"
        }
    .end annotation
.end field

.field private egx:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Landroid/app/Application;)V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    invoke-virtual {p1, p0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 51
    invoke-direct {p0, p1}, Lskin/support/app/a;->hO(Landroid/content/Context;)V

    .line 52
    invoke-static {}, Ldef/clo;->bbb()Ldef/clo;

    move-result-object v0

    invoke-direct {p0, p1}, Lskin/support/app/a;->hQ(Landroid/content/Context;)Lskin/support/app/a$a;

    move-result-object p1

    invoke-virtual {v0, p1}, Ldef/clo;->a(Ldef/cmk;)V

    return-void
.end method

.method static synthetic a(Lskin/support/app/a;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 28
    iget-object p0, p0, Lskin/support/app/a;->egx:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic a(Lskin/support/app/a;Landroid/app/Activity;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lskin/support/app/a;->ay(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic a(Lskin/support/app/a;Landroid/content/Context;)Z
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lskin/support/app/a;->hR(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method private ay(Landroid/app/Activity;)V
    .locals 3

    .line 147
    invoke-static {}, Ldef/clo;->bbb()Ldef/clo;

    move-result-object v0

    invoke-virtual {v0}, Ldef/clo;->bbi()Z

    move-result v0

    if-eqz v0, :cond_1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_1

    .line 149
    invoke-static {p1}, Ldef/clx;->hY(Landroid/content/Context;)I

    move-result v0

    .line 150
    invoke-static {p1}, Ldef/clx;->hV(Landroid/content/Context;)I

    move-result v1

    .line 151
    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v2

    if-eqz v2, :cond_0

    .line 152
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-static {p1, v0}, Ldef/clw;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/view/Window;->setStatusBarColor(I)V

    goto :goto_0

    .line 153
    :cond_0
    invoke-static {v1}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    if-eqz v0, :cond_1

    .line 154
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {p1, v1}, Ldef/clw;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/Window;->setStatusBarColor(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private az(Landroid/app/Activity;)V
    .locals 2

    .line 160
    invoke-static {}, Ldef/clo;->bbb()Ldef/clo;

    move-result-object v0

    invoke-virtual {v0}, Ldef/clo;->bbj()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 161
    invoke-static {p1}, Ldef/clx;->hZ(Landroid/content/Context;)I

    move-result v0

    .line 162
    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v1

    if-eqz v1, :cond_0

    .line 163
    invoke-static {p1, v0}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 165
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method static synthetic b(Lskin/support/app/a;Landroid/content/Context;)Lskin/support/app/c;
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lskin/support/app/a;->hP(Landroid/content/Context;)Lskin/support/app/c;

    move-result-object p0

    return-object p0
.end method

.method static synthetic b(Lskin/support/app/a;Landroid/app/Activity;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lskin/support/app/a;->az(Landroid/app/Activity;)V

    return-void
.end method

.method public static h(Landroid/app/Application;)Lskin/support/app/a;
    .locals 2

    .line 39
    sget-object v0, Lskin/support/app/a;->egu:Lskin/support/app/a;

    if-nez v0, :cond_1

    .line 40
    const-class v0, Lskin/support/app/a;

    monitor-enter v0

    .line 41
    :try_start_0
    sget-object v1, Lskin/support/app/a;->egu:Lskin/support/app/a;

    if-nez v1, :cond_0

    .line 42
    new-instance v1, Lskin/support/app/a;

    invoke-direct {v1, p0}, Lskin/support/app/a;-><init>(Landroid/app/Application;)V

    sput-object v1, Lskin/support/app/a;->egu:Lskin/support/app/a;

    .line 44
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 46
    :cond_1
    :goto_0
    sget-object p0, Lskin/support/app/a;->egu:Lskin/support/app/a;

    return-object p0
.end method

.method private hO(Landroid/content/Context;)V
    .locals 3

    .line 106
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 108
    :try_start_0
    const-class v1, Landroid/view/LayoutInflater;

    const-string v2, "mFactorySet"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    .line 109
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v2, 0x0

    .line 110
    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 112
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 115
    :goto_0
    :try_start_1
    invoke-direct {p0, p1}, Lskin/support/app/a;->hP(Landroid/content/Context;)Lskin/support/app/c;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/support/v4/view/LayoutInflaterCompat;->setFactory(Landroid/view/LayoutInflater;Landroid/support/v4/view/LayoutInflaterFactory;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 117
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method

.method private hP(Landroid/content/Context;)Lskin/support/app/c;
    .locals 2

    .line 122
    iget-object v0, p0, Lskin/support/app/a;->egv:Ljava/util/WeakHashMap;

    if-nez v0, :cond_0

    .line 123
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lskin/support/app/a;->egv:Ljava/util/WeakHashMap;

    .line 126
    :cond_0
    iget-object v0, p0, Lskin/support/app/a;->egv:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lskin/support/app/c;

    if-nez v0, :cond_1

    .line 128
    invoke-static {p1}, Lskin/support/app/c;->hS(Landroid/content/Context;)Lskin/support/app/c;

    move-result-object v0

    .line 129
    iget-object v1, p0, Lskin/support/app/a;->egv:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method private hQ(Landroid/content/Context;)Lskin/support/app/a$a;
    .locals 2

    .line 135
    iget-object v0, p0, Lskin/support/app/a;->egw:Ljava/util/WeakHashMap;

    if-nez v0, :cond_0

    .line 136
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lskin/support/app/a;->egw:Ljava/util/WeakHashMap;

    .line 138
    :cond_0
    iget-object v0, p0, Lskin/support/app/a;->egw:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lskin/support/app/a$a;

    if-nez v0, :cond_1

    .line 140
    new-instance v0, Lskin/support/app/a$a;

    invoke-direct {v0, p0, p1}, Lskin/support/app/a$a;-><init>(Lskin/support/app/a;Landroid/content/Context;)V

    .line 141
    iget-object v1, p0, Lskin/support/app/a;->egw:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method private hR(Landroid/content/Context;)Z
    .locals 2

    .line 172
    invoke-static {}, Ldef/clo;->bbb()Ldef/clo;

    move-result-object v0

    invoke-virtual {v0}, Ldef/clo;->bbh()Z

    move-result v0

    if-nez v0, :cond_1

    .line 173
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ldef/clp;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    if-nez v0, :cond_1

    instance-of p1, p1, Lskin/support/widget/g;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lskin/support/app/a;->hR(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 58
    invoke-direct {p0, p1}, Lskin/support/app/a;->hO(Landroid/content/Context;)V

    .line 59
    invoke-direct {p0, p1}, Lskin/support/app/a;->ay(Landroid/app/Activity;)V

    .line 60
    invoke-direct {p0, p1}, Lskin/support/app/a;->az(Landroid/app/Activity;)V

    .line 61
    instance-of p2, p1, Lskin/support/widget/g;

    if-eqz p2, :cond_0

    .line 62
    check-cast p1, Lskin/support/widget/g;

    invoke-interface {p1}, Lskin/support/widget/g;->aeq()V

    :cond_0
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 2

    .line 98
    invoke-direct {p0, p1}, Lskin/support/app/a;->hR(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 99
    invoke-static {}, Ldef/clo;->bbb()Ldef/clo;

    move-result-object v0

    invoke-direct {p0, p1}, Lskin/support/app/a;->hQ(Landroid/content/Context;)Lskin/support/app/a$a;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/clo;->b(Ldef/cmk;)V

    .line 100
    iget-object v0, p0, Lskin/support/app/a;->egw:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    iget-object v0, p0, Lskin/support/app/a;->egv:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 1

    .line 74
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lskin/support/app/a;->egx:Ljava/lang/ref/WeakReference;

    .line 75
    invoke-direct {p0, p1}, Lskin/support/app/a;->hR(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 76
    invoke-direct {p0, p1}, Lskin/support/app/a;->hQ(Landroid/content/Context;)Lskin/support/app/a$a;

    move-result-object p1

    .line 77
    invoke-static {}, Ldef/clo;->bbb()Ldef/clo;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/clo;->a(Ldef/cmk;)V

    .line 78
    invoke-virtual {p1}, Lskin/support/app/a$a;->bbl()V

    :cond_0
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method
