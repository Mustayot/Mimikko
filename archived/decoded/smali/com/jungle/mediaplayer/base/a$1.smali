.class Lcom/jungle/mediaplayer/base/a$1;
.super Ljava/lang/Object;
.source "AudioFocusPlayerListener.java"

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jungle/mediaplayer/base/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bqC:Lcom/jungle/mediaplayer/base/a;


# direct methods
.method constructor <init>(Lcom/jungle/mediaplayer/base/a;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/jungle/mediaplayer/base/a$1;->bqC:Lcom/jungle/mediaplayer/base/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioFocusChange(I)V
    .locals 1

    const/4 v0, -0x2

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    .line 77
    iget-object p1, p0, Lcom/jungle/mediaplayer/base/a$1;->bqC:Lcom/jungle/mediaplayer/base/a;

    iget-object p1, p1, Lcom/jungle/mediaplayer/base/a;->bqz:Lcom/jungle/mediaplayer/base/a$a;

    invoke-interface {p1}, Lcom/jungle/mediaplayer/base/a$a;->PL()V

    .line 78
    iget-object p1, p0, Lcom/jungle/mediaplayer/base/a$1;->bqC:Lcom/jungle/mediaplayer/base/a;

    invoke-static {p1}, Lcom/jungle/mediaplayer/base/a;->a(Lcom/jungle/mediaplayer/base/a;)V

    goto :goto_0

    :cond_1
    const/4 v0, -0x3

    :goto_0
    return-void
.end method
