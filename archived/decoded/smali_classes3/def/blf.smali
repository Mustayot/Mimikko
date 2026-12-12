.class public Ldef/blf;
.super Ljava/lang/Object;
.source "SoundPlayer.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# static fields
.field private static final TAG:Ljava/lang/String; = "SoundPlayer"

.field private static final djR:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;


# instance fields
.field private brd:Landroid/media/MediaPlayer;

.field private mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    sget-object v0, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    sput-object v0, Ldef/blf;->djR:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Ldef/blf;->mContext:Landroid/content/Context;

    .line 38
    new-instance p1, Landroid/media/MediaPlayer;

    invoke-direct {p1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object p1, p0, Ldef/blf;->brd:Landroid/media/MediaPlayer;

    .line 39
    iget-object p1, p0, Ldef/blf;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {p1, p0}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;ZLjava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    .line 67
    invoke-direct {p0, p3, p1, v0, p2}, Ldef/blf;->a(Ljava/lang/String;Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;ZZ)V

    return-void
.end method

.method private static synthetic a(Ljava/lang/String;Landroid/media/MediaPlayer;)V
    .locals 0

    .line 106
    invoke-static {p0}, Ldef/bgw;->deleteFile(Ljava/lang/String;)Z

    return-void
.end method

.method private a(Ljava/lang/String;Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;ZZ)V
    .locals 2

    .line 86
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    if-eqz p2, :cond_3

    iget-object v0, p0, Ldef/blf;->brd:Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    goto :goto_2

    .line 92
    :cond_0
    :try_start_0
    iget-object v0, p0, Ldef/blf;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 93
    iget-object v0, p0, Ldef/blf;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p4}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 94
    iget-object p4, p0, Ldef/blf;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getSystemStreamType()I

    move-result p2

    invoke-virtual {p4, p2}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 95
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    .line 96
    invoke-virtual {p2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p4

    if-eqz p4, :cond_1

    .line 97
    iget-object p2, p0, Ldef/blf;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {p2, p1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    goto :goto_0

    .line 99
    :cond_1
    iget-object p4, p0, Ldef/blf;->brd:Landroid/media/MediaPlayer;

    iget-object v0, p0, Ldef/blf;->mContext:Landroid/content/Context;

    invoke-virtual {p4, v0, p2}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 101
    :goto_0
    iget-object p2, p0, Ldef/blf;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {p2}, Landroid/media/MediaPlayer;->prepareAsync()V

    if-eqz p3, :cond_2

    .line 105
    iget-object p2, p0, Ldef/blf;->brd:Landroid/media/MediaPlayer;

    new-instance p4, Ldef/-$$Lambda$blf$A2dITYxilAeZqNc4vlUXPFhryMI;

    invoke-direct {p4, p1}, Ldef/-$$Lambda$blf$A2dITYxilAeZqNc4vlUXPFhryMI;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    const-string p4, "SoundPlayer"

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "playMedia filePath="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", isDelete="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p4, p1, p2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    return-void

    :cond_3
    :goto_2
    const-string p1, "SoundPlayer"

    const-string p2, "in playMedia filePath is empty or effectStreamType is null or mediaPlayer is null."

    .line 87
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private synthetic ae(Ljava/io/File;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 62
    iget-object v0, p0, Ldef/blf;->mContext:Landroid/content/Context;

    .line 63
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldef/bgw;->ik(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 62
    invoke-static {v0, p1, v1}, Lcom/mimikko/common/utils/a;->b(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic lambda$19w_yYB5gwYKtdKk9L-O7a62lEI(Ldef/blf;Ljava/io/File;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Ldef/blf;->ae(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$A2dITYxilAeZqNc4vlUXPFhryMI(Ljava/lang/String;Landroid/media/MediaPlayer;)V
    .locals 0

    invoke-static {p0, p1}, Ldef/blf;->a(Ljava/lang/String;Landroid/media/MediaPlayer;)V

    return-void
.end method

.method public static synthetic lambda$yZZSfeW6Y4QZklV2TAq4hUGzohM(Ldef/blf;Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Ldef/blf;->a(Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;ZLjava/lang/String;)V

    return-void
.end method

.method private oM(I)Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;
    .locals 5

    .line 115
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->values()[Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 116
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v4

    if-ne v4, p1, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public a(Ljava/lang/String;IZZ)V
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 48
    invoke-direct {p0, p2}, Ldef/blf;->oM(I)Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    move-result-object p2

    .line 50
    iget-object v0, p0, Ldef/blf;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "SoundPlayer"

    .line 51
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "in play mediaPlayer is playing, ignore. path"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const-string v0, "SoundPlayer"

    .line 54
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "in play path:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", streamType="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", decrypt="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", isLoop="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p2, :cond_1

    .line 56
    sget-object p2, Ldef/blf;->djR:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    :cond_1
    if-nez p4, :cond_2

    const/4 p4, 0x0

    .line 59
    invoke-direct {p0, p1, p2, p4, p3}, Ldef/blf;->a(Ljava/lang/String;Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;ZZ)V

    goto :goto_0

    .line 60
    :cond_2
    invoke-static {p1}, Ldef/bgw;->ih(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_3

    .line 61
    new-instance p4, Ljava/io/File;

    invoke-direct {p4, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p4}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p4, Ldef/-$$Lambda$blf$19w_yYB5gwYKtdKk9L-O7a62lEI;

    invoke-direct {p4, p0}, Ldef/-$$Lambda$blf$19w_yYB5gwYKtdKk9L-O7a62lEI;-><init>(Ldef/blf;)V

    .line 62
    invoke-virtual {p1, p4}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    .line 64
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object p4

    invoke-virtual {p1, p4}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 65
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object p4

    invoke-virtual {p1, p4}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance p4, Ldef/-$$Lambda$blf$yZZSfeW6Y4QZklV2TAq4hUGzohM;

    invoke-direct {p4, p0, p2, p3}, Ldef/-$$Lambda$blf$yZZSfeW6Y4QZklV2TAq4hUGzohM;-><init>(Ldef/blf;Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;Z)V

    sget-object p2, Ldef/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;->INSTANCE:Ldef/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;

    .line 66
    invoke-virtual {p1, p4, p2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    :cond_3
    :goto_0
    return-void
.end method

.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 0

    .line 125
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    return-void
.end method

.method public release()V
    .locals 1

    .line 43
    iget-object v0, p0, Ldef/blf;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    return-void
.end method

.method public stop()V
    .locals 1

    .line 73
    iget-object v0, p0, Ldef/blf;->brd:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 74
    iget-object v0, p0, Ldef/blf;->brd:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    :cond_0
    return-void
.end method
