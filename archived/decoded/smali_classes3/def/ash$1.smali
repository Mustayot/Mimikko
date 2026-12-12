.class final Ldef/ash$1;
.super Ljava/lang/Object;
.source "AMapLocationManager.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ash;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private synthetic bFY:Ldef/ash;


# direct methods
.method constructor <init>(Ldef/ash;)V
    .locals 0

    iput-object p1, p0, Ldef/ash$1;->bFY:Ldef/ash;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    :try_start_0
    iget-object p1, p0, Ldef/ash$1;->bFY:Ldef/ash;

    new-instance v0, Landroid/os/Messenger;

    invoke-direct {v0, p2}, Landroid/os/Messenger;-><init>(Landroid/os/IBinder;)V

    iput-object v0, p1, Ldef/ash;->bFF:Landroid/os/Messenger;

    iget-object p1, p0, Ldef/ash$1;->bFY:Ldef/ash;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Ldef/ash;->a(Ldef/ash;Z)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "AMapLocationManager"

    const-string v0, "onServiceConnected"

    invoke-static {p1, p2, v0}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    iget-object p1, p0, Ldef/ash$1;->bFY:Ldef/ash;

    const/4 v0, 0x0

    iput-object v0, p1, Ldef/ash;->bFF:Landroid/os/Messenger;

    iget-object p1, p0, Ldef/ash$1;->bFY:Ldef/ash;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ldef/ash;->a(Ldef/ash;Z)Z

    return-void
.end method
