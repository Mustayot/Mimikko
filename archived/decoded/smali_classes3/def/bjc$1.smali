.class Ldef/bjc$1;
.super Ljava/lang/Object;
.source "SkinSyncDataHelper.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bjc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cXP:Ldef/bjc;


# direct methods
.method constructor <init>(Ldef/bjc;)V
    .locals 0

    .line 65
    iput-object p1, p0, Ldef/bjc$1;->cXP:Ldef/bjc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    .line 68
    iget-object p1, p0, Ldef/bjc$1;->cXP:Ldef/bjc;

    invoke-static {p2}, Ldef/bib$a;->f(Landroid/os/IBinder;)Ldef/bib;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bjc;->a(Ldef/bjc;Ldef/bib;)Ldef/bib;

    .line 69
    iget-object p1, p0, Ldef/bjc$1;->cXP:Ldef/bjc;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Ldef/bjc;->a(Ldef/bjc;Z)Z

    .line 71
    :try_start_0
    iget-object p1, p0, Ldef/bjc$1;->cXP:Ldef/bjc;

    invoke-static {p1}, Ldef/bjc;->a(Ldef/bjc;)Ldef/bib;

    move-result-object p1

    invoke-interface {p1}, Ldef/bib;->aus()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 73
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    .line 79
    iget-object p1, p0, Ldef/bjc$1;->cXP:Ldef/bjc;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ldef/bjc;->a(Ldef/bjc;Z)Z

    .line 80
    iget-object p1, p0, Ldef/bjc$1;->cXP:Ldef/bjc;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ldef/bjc;->a(Ldef/bjc;Ldef/bib;)Ldef/bib;

    return-void
.end method
