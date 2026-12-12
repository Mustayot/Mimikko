.class Ldef/alv$5;
.super Ljava/lang/Object;
.source "SystemImplMediaPlayer.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnVideoSizeChangedListener;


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

    .line 308
    iput-object p1, p0, Ldef/alv$5;->brl:Ldef/alv;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onVideoSizeChanged(Landroid/media/MediaPlayer;II)V
    .locals 0

    .line 310
    iget-object p2, p0, Ldef/alv$5;->brl:Ldef/alv;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result p3

    iput p3, p2, Ldef/alv;->bqN:I

    .line 311
    iget-object p2, p0, Ldef/alv$5;->brl:Ldef/alv;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result p1

    iput p1, p2, Ldef/alv;->bqO:I

    .line 313
    iget-object p1, p0, Ldef/alv$5;->brl:Ldef/alv;

    invoke-virtual {p1}, Ldef/alv;->PY()V

    .line 315
    iget-object p1, p0, Ldef/alv$5;->brl:Ldef/alv;

    const/4 p2, 0x1

    iput-boolean p2, p1, Ldef/alv;->bqS:Z

    .line 316
    iget-object p1, p0, Ldef/alv$5;->brl:Ldef/alv;

    invoke-static {p1}, Ldef/alv;->c(Ldef/alv;)V

    return-void
.end method
