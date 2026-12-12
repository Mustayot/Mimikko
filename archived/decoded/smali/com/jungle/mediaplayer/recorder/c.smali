.class public Lcom/jungle/mediaplayer/recorder/c;
.super Lcom/jungle/mediaplayer/recorder/a;
.source "SystemImplAudioRecorder.java"

# interfaces
.implements Lcom/jungle/mediaplayer/recorder/b$a;


# instance fields
.field protected brv:Landroid/media/MediaRecorder;

.field protected brw:Z


# direct methods
.method public constructor <init>(Lcom/jungle/mediaplayer/recorder/RecorderListener;)V
    .locals 1

    const/4 v0, 0x0

    .line 39
    invoke-direct {p0, p1, v0}, Lcom/jungle/mediaplayer/recorder/a;-><init>(Lcom/jungle/mediaplayer/recorder/RecorderListener;Lcom/jungle/mediaplayer/recorder/b;)V

    const/4 p1, 0x0

    .line 35
    iput-boolean p1, p0, Lcom/jungle/mediaplayer/recorder/c;->brw:Z

    return-void
.end method

.method public constructor <init>(Lcom/jungle/mediaplayer/recorder/RecorderListener;Lcom/jungle/mediaplayer/recorder/b;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2}, Lcom/jungle/mediaplayer/recorder/a;-><init>(Lcom/jungle/mediaplayer/recorder/RecorderListener;Lcom/jungle/mediaplayer/recorder/b;)V

    const/4 p1, 0x0

    .line 35
    iput-boolean p1, p0, Lcom/jungle/mediaplayer/recorder/c;->brw:Z

    return-void
.end method

.method private Qw()Z
    .locals 3

    .line 78
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brr:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 79
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brs:Lcom/jungle/mediaplayer/recorder/RecorderListener;

    sget-object v2, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;->NoAudioOutputFile:Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    invoke-interface {v0, v2}, Lcom/jungle/mediaplayer/recorder/RecorderListener;->a(Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;)V

    return v1

    .line 84
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/jungle/mediaplayer/recorder/c;->Qx()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 94
    iput-boolean v1, p0, Lcom/jungle/mediaplayer/recorder/c;->brw:Z

    .line 95
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brr:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/jungle/mediaplayer/recorder/c;->dk(Ljava/lang/String;)V

    .line 96
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brv:Landroid/media/MediaRecorder;

    iget-object v2, p0, Lcom/jungle/mediaplayer/recorder/c;->brr:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setOutputFile(Ljava/lang/String;)V

    .line 99
    :try_start_1
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brv:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->prepare()V

    .line 100
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brv:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->start()V

    const/4 v0, 0x1

    .line 101
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brw:Z

    .line 103
    iget-object v2, p0, Lcom/jungle/mediaplayer/recorder/c;->brs:Lcom/jungle/mediaplayer/recorder/RecorderListener;

    if-eqz v2, :cond_1

    .line 104
    iget-object v2, p0, Lcom/jungle/mediaplayer/recorder/c;->brs:Lcom/jungle/mediaplayer/recorder/RecorderListener;

    invoke-interface {v2}, Lcom/jungle/mediaplayer/recorder/RecorderListener;->Qu()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_1
    return v0

    :catch_0
    move-exception v0

    .line 109
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 111
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brs:Lcom/jungle/mediaplayer/recorder/RecorderListener;

    if-eqz v0, :cond_2

    .line 112
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brs:Lcom/jungle/mediaplayer/recorder/RecorderListener;

    sget-object v2, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;->StartFailed:Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    invoke-interface {v0, v2}, Lcom/jungle/mediaplayer/recorder/RecorderListener;->a(Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;)V

    :cond_2
    return v1

    :catch_1
    move-exception v0

    .line 86
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 87
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brs:Lcom/jungle/mediaplayer/recorder/RecorderListener;

    if-eqz v0, :cond_3

    .line 88
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brs:Lcom/jungle/mediaplayer/recorder/RecorderListener;

    sget-object v2, Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;->StartFailed:Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;

    invoke-interface {v0, v2}, Lcom/jungle/mediaplayer/recorder/RecorderListener;->a(Lcom/jungle/mediaplayer/recorder/RecorderListener$Error;)V

    :cond_3
    return v1
.end method

.method private Qx()V
    .locals 2

    .line 120
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brv:Landroid/media/MediaRecorder;

    if-eqz v0, :cond_0

    .line 121
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brv:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->release()V

    .line 124
    :cond_0
    new-instance v0, Landroid/media/MediaRecorder;

    invoke-direct {v0}, Landroid/media/MediaRecorder;-><init>()V

    iput-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brv:Landroid/media/MediaRecorder;

    .line 125
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brv:Landroid/media/MediaRecorder;

    new-instance v1, Lcom/jungle/mediaplayer/recorder/c$1;

    invoke-direct {v1, p0}, Lcom/jungle/mediaplayer/recorder/c$1;-><init>(Lcom/jungle/mediaplayer/recorder/c;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setOnErrorListener(Landroid/media/MediaRecorder$OnErrorListener;)V

    .line 136
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/recorder/c;->Qy()V

    return-void
.end method

.method private dk(Ljava/lang/String;)V
    .locals 1

    .line 71
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 73
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method public Qr()Z
    .locals 1

    .line 170
    iget-boolean v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brw:Z

    return v0
.end method

.method public Qs()Z
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brv:Landroid/media/MediaRecorder;

    if-eqz v0, :cond_0

    .line 152
    :try_start_0
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brv:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 154
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    .line 157
    iput-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brv:Landroid/media/MediaRecorder;

    :cond_0
    const/4 v0, 0x0

    .line 160
    iput-boolean v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brw:Z

    .line 161
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brs:Lcom/jungle/mediaplayer/recorder/RecorderListener;

    if-eqz v0, :cond_1

    .line 162
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brs:Lcom/jungle/mediaplayer/recorder/RecorderListener;

    invoke-interface {v0}, Lcom/jungle/mediaplayer/recorder/RecorderListener;->Qv()V

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public Qt()V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/jungle/mediaplayer/recorder/c;->Qw()Z

    return-void
.end method

.method protected Qy()V
    .locals 3

    .line 140
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brv:Landroid/media/MediaRecorder;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioSource(I)V

    .line 141
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brv:Landroid/media/MediaRecorder;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    .line 142
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brv:Landroid/media/MediaRecorder;

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V

    .line 143
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brv:Landroid/media/MediaRecorder;

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioChannels(I)V

    .line 144
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brv:Landroid/media/MediaRecorder;

    const/16 v1, 0x3e80

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioSamplingRate(I)V

    .line 145
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brv:Landroid/media/MediaRecorder;

    const v1, 0xac44

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioEncodingBitRate(I)V

    return-void
.end method

.method public bv(Landroid/content/Context;)Z
    .locals 1

    .line 48
    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 49
    check-cast p1, Landroid/app/Activity;

    const-string v0, "android.permission.RECORD_AUDIO"

    .line 51
    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_0

    .line 54
    iget-object p1, p0, Lcom/jungle/mediaplayer/recorder/c;->brt:Lcom/jungle/mediaplayer/recorder/b;

    if-eqz p1, :cond_0

    .line 55
    iget-object p1, p0, Lcom/jungle/mediaplayer/recorder/c;->brt:Lcom/jungle/mediaplayer/recorder/b;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, p0}, Lcom/jungle/mediaplayer/recorder/b;->a([Ljava/lang/String;Lcom/jungle/mediaplayer/recorder/b$a;)V

    const/4 p1, 0x1

    return p1

    .line 61
    :cond_0
    invoke-direct {p0}, Lcom/jungle/mediaplayer/recorder/c;->Qw()Z

    move-result p1

    return p1
.end method

.method public destroy()V
    .locals 1

    .line 175
    iget-boolean v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brw:Z

    if-eqz v0, :cond_0

    .line 176
    invoke-virtual {p0}, Lcom/jungle/mediaplayer/recorder/c;->Qs()Z

    .line 179
    :cond_0
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brv:Landroid/media/MediaRecorder;

    if-eqz v0, :cond_1

    .line 181
    :try_start_0
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brv:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->stop()V

    .line 182
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brv:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->reset()V

    .line 183
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/c;->brv:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 185
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method
