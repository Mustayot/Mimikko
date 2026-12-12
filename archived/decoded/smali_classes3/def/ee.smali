.class public Ldef/ee;
.super Ljava/lang/Object;
.source "FloatingPermissionCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/ee$a;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "FloatPermissionCompat"

.field private static mf:Ldef/ee;


# instance fields
.field private mg:Ldef/ee$a;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_6

    .line 38
    invoke-static {}, Ldef/eg;->eD()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 39
    new-instance v0, Ldef/el;

    invoke-direct {v0}, Ldef/el;-><init>()V

    iput-object v0, p0, Ldef/ee;->mg:Ldef/ee$a;

    goto/16 :goto_0

    .line 40
    :cond_0
    invoke-static {}, Ldef/eg;->eE()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 41
    new-instance v0, Ldef/ek;

    invoke-direct {v0}, Ldef/ek;-><init>()V

    iput-object v0, p0, Ldef/ee;->mg:Ldef/ee$a;

    goto :goto_0

    .line 42
    :cond_1
    invoke-static {}, Ldef/eg;->eC()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 43
    new-instance v0, Ldef/ej;

    invoke-direct {v0}, Ldef/ej;-><init>()V

    iput-object v0, p0, Ldef/ee;->mg:Ldef/ee$a;

    goto :goto_0

    .line 44
    :cond_2
    invoke-static {}, Ldef/eg;->eF()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 45
    new-instance v0, Ldef/en;

    invoke-direct {v0}, Ldef/en;-><init>()V

    iput-object v0, p0, Ldef/ee;->mg:Ldef/ee$a;

    goto :goto_0

    .line 46
    :cond_3
    invoke-static {}, Ldef/eg;->eG()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 47
    new-instance v0, Ldef/em;

    invoke-direct {v0}, Ldef/em;-><init>()V

    iput-object v0, p0, Ldef/ee;->mg:Ldef/ee$a;

    goto :goto_0

    .line 48
    :cond_4
    invoke-static {}, Ldef/eg;->eH()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 49
    new-instance v0, Ldef/eo;

    invoke-direct {v0}, Ldef/eo;-><init>()V

    iput-object v0, p0, Ldef/ee;->mg:Ldef/ee$a;

    goto :goto_0

    .line 52
    :cond_5
    new-instance v0, Ldef/ee$1;

    invoke-direct {v0, p0}, Ldef/ee$1;-><init>(Ldef/ee;)V

    iput-object v0, p0, Ldef/ee;->mg:Ldef/ee$a;

    goto :goto_0

    .line 66
    :cond_6
    invoke-static {}, Ldef/eg;->eE()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 67
    new-instance v0, Ldef/ek;

    invoke-direct {v0}, Ldef/ek;-><init>()V

    iput-object v0, p0, Ldef/ee;->mg:Ldef/ee$a;

    goto :goto_0

    .line 68
    :cond_7
    invoke-static {}, Ldef/eg;->eH()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 69
    new-instance v0, Ldef/eo;

    invoke-direct {v0}, Ldef/eo;-><init>()V

    iput-object v0, p0, Ldef/ee;->mg:Ldef/ee$a;

    goto :goto_0

    .line 72
    :cond_8
    new-instance v0, Ldef/eh;

    invoke-direct {v0}, Ldef/eh;-><init>()V

    iput-object v0, p0, Ldef/ee;->mg:Ldef/ee$a;

    :goto_0
    return-void
.end method

.method public static d(Landroid/content/Context;I)Z
    .locals 9
    .annotation build Landroid/annotation/TargetApi;
        value = 0x13
    .end annotation

    .line 128
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0x13

    if-lt v0, v2, :cond_1

    const-string v0, "appops"

    .line 130
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    .line 132
    :try_start_0
    const-class v2, Landroid/app/AppOpsManager;

    const-string v3, "checkOp"

    const/4 v4, 0x3

    .line 133
    new-array v5, v4, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v1

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x1

    aput-object v6, v5, v7

    const-class v6, Ljava/lang/String;

    const/4 v8, 0x2

    aput-object v6, v5, v8

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 134
    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, v1

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, v7

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v3, v8

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    :catch_0
    move-exception p0

    const-string p1, "FloatPermissionCompat"

    .line 136
    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    const-string p0, "FloatPermissionCompat"

    const-string p1, "Below API 19 cannot invoke!"

    .line 139
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return v1
.end method

.method public static ey()Ldef/ee;
    .locals 1

    .line 83
    sget-object v0, Ldef/ee;->mf:Ldef/ee;

    if-nez v0, :cond_0

    .line 84
    new-instance v0, Ldef/ee;

    invoke-direct {v0}, Ldef/ee;-><init>()V

    sput-object v0, Ldef/ee;->mf:Ldef/ee;

    .line 86
    :cond_0
    sget-object v0, Ldef/ee;->mf:Ldef/ee;

    return-object v0
.end method


# virtual methods
.method public check(Landroid/content/Context;)Z
    .locals 1

    .line 95
    iget-object v0, p0, Ldef/ee;->mg:Ldef/ee$a;

    invoke-interface {v0, p1}, Ldef/ee$a;->check(Landroid/content/Context;)Z

    move-result p1

    return p1
.end method

.method public ez()Z
    .locals 1

    .line 104
    iget-object v0, p0, Ldef/ee;->mg:Ldef/ee$a;

    invoke-interface {v0}, Ldef/ee$a;->ez()Z

    move-result v0

    return v0
.end method

.method public v(Landroid/content/Context;)Z
    .locals 1

    .line 113
    invoke-virtual {p0}, Ldef/ee;->ez()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 116
    :cond_0
    iget-object v0, p0, Ldef/ee;->mg:Ldef/ee$a;

    invoke-interface {v0, p1}, Ldef/ee$a;->v(Landroid/content/Context;)Z

    move-result p1

    return p1
.end method
