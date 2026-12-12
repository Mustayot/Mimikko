.class final Ldef/aqc;
.super Ljava/lang/Object;
.source "InstanceFactory.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Landroid/content/Context;

.field private synthetic b:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Ldef/aqc;->a:Landroid/content/Context;

    iput-object p2, p0, Ldef/aqc;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    :try_start_0
    new-instance v0, Ldef/apn;

    iget-object v1, p0, Ldef/aqc;->a:Landroid/content/Context;

    invoke-static {}, Ldef/aqk;->VN()Ldef/aqk;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ldef/apn;-><init>(Landroid/content/Context;Ldef/apm;)V

    iget-object v1, p0, Ldef/aqc;->a:Landroid/content/Context;

    iget-object v2, p0, Ldef/aqc;->b:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Ldef/aqb;->a(Ldef/apn;Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "InstanceFactory"

    const-string v2, "rollBack"

    invoke-static {v0, v1, v2}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
