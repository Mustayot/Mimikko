.class final Ldef/asi$b;
.super Landroid/os/HandlerThread;
.source "APSServiceCore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/asi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field private synthetic bGi:Ldef/asi;


# direct methods
.method public constructor <init>(Ldef/asi;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Ldef/asi$b;->bGi:Ldef/asi;

    invoke-direct {p0, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected final onLooperPrepared()V
    .locals 3

    :try_start_0
    invoke-super {p0}, Landroid/os/HandlerThread;->onLooperPrepared()V

    iget-object v0, p0, Ldef/asi$b;->bGi:Ldef/asi;

    invoke-static {v0}, Ldef/asi;->a(Ldef/asi;)Ldef/arh;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Ldef/asi$b;->bGi:Ldef/asi;

    new-instance v1, Ldef/arh;

    iget-object v2, p0, Ldef/asi$b;->bGi:Ldef/asi;

    iget-object v2, v2, Ldef/asi;->a:Landroid/content/Context;

    invoke-direct {v1, v2}, Ldef/arh;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v1}, Ldef/asi;->a(Ldef/asi;Ldef/arh;)Ldef/arh;

    :cond_0
    iget-object v0, p0, Ldef/asi$b;->bGi:Ldef/asi;

    new-instance v1, Ldef/arc;

    invoke-direct {v1}, Ldef/arc;-><init>()V

    iput-object v1, v0, Ldef/asi;->bEp:Ldef/arc;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "actionHandler"

    const-string v2, "onLooperPrepared"

    invoke-static {v0, v1, v2}, Ldef/asj;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
