.class public abstract Lcom/jungle/mediaplayer/recorder/a;
.super Ljava/lang/Object;
.source "BaseAudioRecorder.java"


# instance fields
.field protected brr:Ljava/lang/String;

.field protected brs:Lcom/jungle/mediaplayer/recorder/RecorderListener;

.field protected brt:Lcom/jungle/mediaplayer/recorder/b;


# direct methods
.method public constructor <init>(Lcom/jungle/mediaplayer/recorder/RecorderListener;Lcom/jungle/mediaplayer/recorder/b;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/jungle/mediaplayer/recorder/a;->brs:Lcom/jungle/mediaplayer/recorder/RecorderListener;

    .line 32
    iput-object p2, p0, Lcom/jungle/mediaplayer/recorder/a;->brt:Lcom/jungle/mediaplayer/recorder/b;

    return-void
.end method


# virtual methods
.method public Qq()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/jungle/mediaplayer/recorder/a;->brr:Ljava/lang/String;

    return-object v0
.end method

.method public abstract Qr()Z
.end method

.method public abstract Qs()Z
.end method

.method public a(Lcom/jungle/mediaplayer/recorder/RecorderListener;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/jungle/mediaplayer/recorder/a;->brs:Lcom/jungle/mediaplayer/recorder/RecorderListener;

    return-void
.end method

.method public abstract bv(Landroid/content/Context;)Z
.end method

.method public abstract destroy()V
.end method

.method public setOutputFile(Ljava/lang/String;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/jungle/mediaplayer/recorder/a;->brr:Ljava/lang/String;

    return-void
.end method
