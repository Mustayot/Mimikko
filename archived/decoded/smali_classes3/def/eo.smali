.class public Ldef/eo;
.super Ljava/lang/Object;
.source "VivoCompatImpl.java"

# interfaces
.implements Ldef/ee$a;


# instance fields
.field private mj:Ldef/ee$a;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    .line 20
    new-instance v0, Ldef/eo$1;

    invoke-direct {v0, p0}, Ldef/eo$1;-><init>(Ldef/eo;)V

    iput-object v0, p0, Ldef/eo;->mj:Ldef/ee$a;

    goto :goto_0

    .line 32
    :cond_0
    new-instance v0, Ldef/eh;

    invoke-direct {v0}, Ldef/eh;-><init>()V

    iput-object v0, p0, Ldef/eo;->mj:Ldef/ee$a;

    :goto_0
    return-void
.end method


# virtual methods
.method public check(Landroid/content/Context;)Z
    .locals 1

    .line 38
    iget-object v0, p0, Ldef/eo;->mj:Ldef/ee$a;

    invoke-interface {v0, p1}, Ldef/ee$a;->check(Landroid/content/Context;)Z

    move-result p1

    return p1
.end method

.method public ez()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public v(Landroid/content/Context;)Z
    .locals 4

    .line 49
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0x17

    if-le v0, v2, :cond_0

    .line 50
    iget-object v0, p0, Ldef/eo;->mj:Ldef/ee$a;

    invoke-interface {v0, p1}, Ldef/ee$a;->v(Landroid/content/Context;)Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 54
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v2, "com.iqoo.secure"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "com.iqoo.secure"

    const-string v3, "com.iqoo.secure.MainActivity"

    .line 55
    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v2, 0x10000000

    .line 58
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 59
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    move v1, v0

    :catch_0
    :goto_1
    return v1
.end method
