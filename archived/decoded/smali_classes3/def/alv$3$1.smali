.class Ldef/alv$3$1;
.super Ljava/lang/Object;
.source "SystemImplMediaPlayer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/alv$3;->onSeekComplete(Landroid/media/MediaPlayer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic brm:Ldef/alv$3;


# direct methods
.method constructor <init>(Ldef/alv$3;)V
    .locals 0

    .line 286
    iput-object p1, p0, Ldef/alv$3$1;->brm:Ldef/alv$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 289
    iget-object v0, p0, Ldef/alv$3$1;->brm:Ldef/alv$3;

    iget-object v0, v0, Ldef/alv$3;->brl:Ldef/alv;

    iget-object v0, v0, Ldef/alv;->aK:Landroid/os/Handler;

    iget-object v1, p0, Ldef/alv$3$1;->brm:Ldef/alv$3;

    iget-object v1, v1, Ldef/alv$3;->brl:Ldef/alv;

    invoke-static {v1}, Ldef/alv;->b(Ldef/alv;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 290
    iget-object v0, p0, Ldef/alv$3$1;->brm:Ldef/alv$3;

    iget-object v0, v0, Ldef/alv$3;->brl:Ldef/alv;

    const/4 v1, 0x0

    iput-boolean v1, v0, Ldef/alv;->bqP:Z

    .line 291
    iget-object v0, p0, Ldef/alv$3$1;->brm:Ldef/alv$3;

    iget-object v0, v0, Ldef/alv$3;->brl:Ldef/alv;

    invoke-virtual {v0}, Ldef/alv;->Qe()V

    return-void
.end method
