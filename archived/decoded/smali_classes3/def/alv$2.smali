.class Ldef/alv$2;
.super Ljava/lang/Object;
.source "SystemImplMediaPlayer.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/alv;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic brl:Ldef/alv;


# direct methods
.method constructor <init>(Ldef/alv;)V
    .locals 0

    .line 251
    iput-object p1, p0, Ldef/alv$2;->brl:Ldef/alv;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 2

    const-string p1, "BaseMediaPlayer"

    const-string v0, "**SUCCESS** Video Prepared Complete!"

    .line 253
    invoke-static {p1, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    iget-object p1, p0, Ldef/alv$2;->brl:Ldef/alv;

    const/4 v0, 0x0

    iput-boolean v0, p1, Ldef/alv;->bqW:Z

    .line 256
    iget-object p1, p0, Ldef/alv$2;->brl:Ldef/alv;

    const/4 v1, 0x1

    iput-boolean v1, p1, Ldef/alv;->bqR:Z

    .line 257
    iget-object p1, p0, Ldef/alv$2;->brl:Ldef/alv;

    iput-boolean v0, p1, Ldef/alv;->bqP:Z

    .line 260
    iget-object p1, p0, Ldef/alv$2;->brl:Ldef/alv;

    iget-object p1, p1, Ldef/alv;->bqK:Ldef/alw;

    invoke-virtual {p1}, Ldef/alw;->Qm()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Ldef/alv$2;->brl:Ldef/alv;

    iget-object p1, p1, Ldef/alv;->bqK:Ldef/alw;

    invoke-virtual {p1}, Ldef/alw;->Qn()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 263
    :cond_0
    iget-object p1, p0, Ldef/alv$2;->brl:Ldef/alv;

    invoke-virtual {p1}, Ldef/alv;->PS()V

    goto :goto_1

    .line 261
    :cond_1
    :goto_0
    iget-object p1, p0, Ldef/alv$2;->brl:Ldef/alv;

    iput-boolean v1, p1, Ldef/alv;->bqW:Z

    .line 266
    :goto_1
    iget-object p1, p0, Ldef/alv$2;->brl:Ldef/alv;

    invoke-static {p1}, Ldef/alv;->a(Ldef/alv;)V

    .line 267
    iget-object p1, p0, Ldef/alv$2;->brl:Ldef/alv;

    invoke-virtual {p1}, Ldef/alv;->Qa()V

    return-void
.end method
