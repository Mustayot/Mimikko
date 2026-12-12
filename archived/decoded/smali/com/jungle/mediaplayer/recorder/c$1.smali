.class Lcom/jungle/mediaplayer/recorder/c$1;
.super Ljava/lang/Object;
.source "SystemImplAudioRecorder.java"

# interfaces
.implements Landroid/media/MediaRecorder$OnErrorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jungle/mediaplayer/recorder/c;->Qx()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic brx:Lcom/jungle/mediaplayer/recorder/c;


# direct methods
.method constructor <init>(Lcom/jungle/mediaplayer/recorder/c;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/jungle/mediaplayer/recorder/c$1;->brx:Lcom/jungle/mediaplayer/recorder/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaRecorder;II)V
    .locals 0

    .line 128
    iget-object p1, p0, Lcom/jungle/mediaplayer/recorder/c$1;->brx:Lcom/jungle/mediaplayer/recorder/c;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/jungle/mediaplayer/recorder/c;->brw:Z

    .line 130
    iget-object p1, p0, Lcom/jungle/mediaplayer/recorder/c$1;->brx:Lcom/jungle/mediaplayer/recorder/c;

    iget-object p1, p1, Lcom/jungle/mediaplayer/recorder/c;->brs:Lcom/jungle/mediaplayer/recorder/RecorderListener;

    if-eqz p1, :cond_0

    .line 131
    iget-object p1, p0, Lcom/jungle/mediaplayer/recorder/c$1;->brx:Lcom/jungle/mediaplayer/recorder/c;

    iget-object p1, p1, Lcom/jungle/mediaplayer/recorder/c;->brs:Lcom/jungle/mediaplayer/recorder/RecorderListener;

    sget-object p2, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;->RecordInternalFailed:Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    invoke-interface {p1, p2}, Lcom/jungle/mediaplayer/recorder/RecorderListener;->a(Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;)V

    :cond_0
    return-void
.end method
