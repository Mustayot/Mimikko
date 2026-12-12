.class public Lcom/jungle/mediaplayer/base/a;
.super Ljava/lang/Object;
.source "AudioFocusPlayerListener.java"

# interfaces
.implements Lcom/jungle/mediaplayer/base/c;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jungle/mediaplayer/base/a$a;
    }
.end annotation


# instance fields
.field protected bqA:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/jungle/mediaplayer/base/c;",
            ">;"
        }
    .end annotation
.end field

.field private bqB:Landroid/media/AudioManager$OnAudioFocusChangeListener;

.field protected bqz:Lcom/jungle/mediaplayer/base/a$a;

.field protected mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/jungle/mediaplayer/base/a$a;)V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jungle/mediaplayer/base/a;->bqA:Ljava/util/List;

    .line 70
    new-instance v0, Lcom/jungle/mediaplayer/base/a$1;

    invoke-direct {v0, p0}, Lcom/jungle/mediaplayer/base/a$1;-><init>(Lcom/jungle/mediaplayer/base/a;)V

    iput-object v0, p0, Lcom/jungle/mediaplayer/base/a;->bqB:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    .line 41
    iput-object p1, p0, Lcom/jungle/mediaplayer/base/a;->mContext:Landroid/content/Context;

    .line 42
    iput-object p2, p0, Lcom/jungle/mediaplayer/base/a;->bqz:Lcom/jungle/mediaplayer/base/a$a;

    return-void
.end method

.method private PE()V
    .locals 4

    .line 56
    iget-object v0, p0, Lcom/jungle/mediaplayer/base/a;->mContext:Landroid/content/Context;

    const-string v1, "audio"

    .line 57
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 58
    iget-object v1, p0, Lcom/jungle/mediaplayer/base/a;->bqB:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    const/4 v2, 0x3

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    return-void
.end method

.method private PF()V
    .locals 2

    .line 65
    iget-object v0, p0, Lcom/jungle/mediaplayer/base/a;->mContext:Landroid/content/Context;

    const-string v1, "audio"

    .line 66
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 67
    iget-object v1, p0, Lcom/jungle/mediaplayer/base/a;->bqB:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    return-void
.end method

.method static synthetic a(Lcom/jungle/mediaplayer/base/a;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/jungle/mediaplayer/base/a;->PF()V

    return-void
.end method


# virtual methods
.method public PG()V
    .locals 2

    .line 104
    iget-object v0, p0, Lcom/jungle/mediaplayer/base/a;->bqA:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jungle/mediaplayer/base/c;

    .line 105
    invoke-interface {v1}, Lcom/jungle/mediaplayer/base/c;->PG()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public PH()V
    .locals 2

    .line 120
    iget-object v0, p0, Lcom/jungle/mediaplayer/base/a;->bqA:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jungle/mediaplayer/base/c;

    .line 121
    invoke-interface {v1}, Lcom/jungle/mediaplayer/base/c;->PH()V

    goto :goto_0

    .line 124
    :cond_0
    invoke-direct {p0}, Lcom/jungle/mediaplayer/base/a;->PE()V

    return-void
.end method

.method public PI()V
    .locals 2

    .line 129
    iget-object v0, p0, Lcom/jungle/mediaplayer/base/a;->bqA:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jungle/mediaplayer/base/c;

    .line 130
    invoke-interface {v1}, Lcom/jungle/mediaplayer/base/c;->PI()V

    goto :goto_0

    .line 133
    :cond_0
    invoke-direct {p0}, Lcom/jungle/mediaplayer/base/a;->PF()V

    return-void
.end method

.method public PJ()V
    .locals 2

    .line 138
    iget-object v0, p0, Lcom/jungle/mediaplayer/base/a;->bqA:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jungle/mediaplayer/base/c;

    .line 139
    invoke-interface {v1}, Lcom/jungle/mediaplayer/base/c;->PJ()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public PK()V
    .locals 2

    .line 145
    iget-object v0, p0, Lcom/jungle/mediaplayer/base/a;->bqA:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jungle/mediaplayer/base/c;

    .line 146
    invoke-interface {v1}, Lcom/jungle/mediaplayer/base/c;->PK()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public a(IZLjava/lang/String;)V
    .locals 2

    .line 111
    iget-object v0, p0, Lcom/jungle/mediaplayer/base/a;->bqA:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jungle/mediaplayer/base/c;

    .line 112
    invoke-interface {v1, p1, p2, p3}, Lcom/jungle/mediaplayer/base/c;->a(IZLjava/lang/String;)V

    goto :goto_0

    .line 115
    :cond_0
    invoke-direct {p0}, Lcom/jungle/mediaplayer/base/a;->PF()V

    return-void
.end method

.method public a(Lcom/jungle/mediaplayer/base/c;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 47
    iget-object v0, p0, Lcom/jungle/mediaplayer/base/a;->bqA:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public destroy()V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/jungle/mediaplayer/base/a;->PF()V

    return-void
.end method

.method public onLoading()V
    .locals 2

    .line 88
    iget-object v0, p0, Lcom/jungle/mediaplayer/base/a;->bqA:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jungle/mediaplayer/base/c;

    .line 89
    invoke-interface {v1}, Lcom/jungle/mediaplayer/base/c;->onLoading()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onPaused()V
    .locals 2

    .line 161
    iget-object v0, p0, Lcom/jungle/mediaplayer/base/a;->bqA:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jungle/mediaplayer/base/c;

    .line 162
    invoke-interface {v1}, Lcom/jungle/mediaplayer/base/c;->onPaused()V

    goto :goto_0

    .line 165
    :cond_0
    invoke-direct {p0}, Lcom/jungle/mediaplayer/base/a;->PF()V

    return-void
.end method

.method public onResumed()V
    .locals 2

    .line 152
    iget-object v0, p0, Lcom/jungle/mediaplayer/base/a;->bqA:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jungle/mediaplayer/base/c;

    .line 153
    invoke-interface {v1}, Lcom/jungle/mediaplayer/base/c;->onResumed()V

    goto :goto_0

    .line 156
    :cond_0
    invoke-direct {p0}, Lcom/jungle/mediaplayer/base/a;->PE()V

    return-void
.end method

.method public onStopped()V
    .locals 2

    .line 170
    iget-object v0, p0, Lcom/jungle/mediaplayer/base/a;->bqA:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jungle/mediaplayer/base/c;

    .line 171
    invoke-interface {v1}, Lcom/jungle/mediaplayer/base/c;->onStopped()V

    goto :goto_0

    .line 174
    :cond_0
    invoke-direct {p0}, Lcom/jungle/mediaplayer/base/a;->PF()V

    return-void
.end method

.method public xw()V
    .locals 2

    .line 95
    iget-object v0, p0, Lcom/jungle/mediaplayer/base/a;->bqA:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jungle/mediaplayer/base/c;

    .line 96
    invoke-interface {v1}, Lcom/jungle/mediaplayer/base/c;->xw()V

    goto :goto_0

    .line 99
    :cond_0
    invoke-direct {p0}, Lcom/jungle/mediaplayer/base/a;->PF()V

    return-void
.end method
