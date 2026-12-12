.class Ldef/alv$4;
.super Ljava/lang/Object;
.source "SystemImplMediaPlayer.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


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

    .line 298
    iput-object p1, p0, Ldef/alv$4;->brl:Ldef/alv;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 2

    const-string v0, "BaseMediaPlayer"

    const-string v1, "Video Play Complete!"

    .line 300
    invoke-static {v0, v1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 302
    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 303
    iget-object p1, p0, Ldef/alv$4;->brl:Ldef/alv;

    invoke-virtual {p1}, Ldef/alv;->Qc()V

    return-void
.end method
