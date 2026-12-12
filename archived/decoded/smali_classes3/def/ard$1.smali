.class final Ldef/ard$1;
.super Ljava/lang/Object;
.source "ConnectionServiceManager.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ard;->a(Ldef/ard$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private synthetic bEx:Ldef/ard$a;

.field private synthetic bEy:Ldef/ard;


# direct methods
.method constructor <init>(Ldef/ard;Ldef/ard$a;)V
    .locals 0

    iput-object p1, p0, Ldef/ard$1;->bEy:Ldef/ard;

    iput-object p2, p0, Ldef/ard$1;->bEx:Ldef/ard$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    iget-object p1, p0, Ldef/ard$1;->bEy:Ldef/ard;

    invoke-static {p2}, Ldef/asp$a;->e(Landroid/os/IBinder;)Ldef/asp;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/ard;->a(Ldef/ard;Ldef/asp;)Ldef/asp;

    iget-object p1, p0, Ldef/ard$1;->bEx:Ldef/ard$a;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ldef/ard$a;->a(I)V

    return-void
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    iget-object p1, p0, Ldef/ard$1;->bEy:Ldef/ard;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ldef/ard;->a(Ldef/ard;Ldef/asp;)Ldef/asp;

    return-void
.end method
