.class Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;
.super Ljava/lang/Object;
.source "JungleMediaPlayer.java"

# interfaces
.implements Lcom/jungle/mediaplayer/base/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;


# direct methods
.method constructor <init>(Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;)V
    .locals 0

    .line 141
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public PG()V
    .locals 2

    .line 159
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->QI()V

    .line 160
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    iget-object v0, v0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brN:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    iget-object v1, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    iget-boolean v1, v1, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brQ:Z

    invoke-virtual {v0, v1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->cd(Z)V

    return-void
.end method

.method public PH()V
    .locals 0

    return-void
.end method

.method public PI()V
    .locals 0

    return-void
.end method

.method public PJ()V
    .locals 2

    .line 191
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bZ(Z)V

    return-void
.end method

.method public PK()V
    .locals 1

    .line 196
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    invoke-virtual {v0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->QI()V

    return-void
.end method

.method public a(IZLjava/lang/String;)V
    .locals 4

    .line 165
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    invoke-static {p1}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->c(Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;)Z

    move-result p1

    const/4 p3, 0x1

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 166
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    invoke-static {p1, p3}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->a(Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;Z)Z

    .line 167
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bZ(Z)V

    .line 169
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    iget-object p1, p1, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brN:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-virtual {p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->getPlayPosition()I

    move-result p1

    const-string v0, "JungleMediaPlayer"

    .line 170
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const-string v2, "Error! But Will Auto-Reload, playPosition = %d!!!"

    new-array p3, p3, [Ljava/lang/Object;

    .line 171
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, p3, p2

    .line 170
    invoke-static {v1, v2, p3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    iget-object p2, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    invoke-static {p2}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->a(Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;)Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$a;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$a;->hv(I)V

    .line 174
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    iget-object p2, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    invoke-static {p2}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->d(Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;)Ljava/lang/Runnable;

    move-result-object p2

    const-wide/16 v0, 0x4e20

    invoke-virtual {p1, p2, v0, v1}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_0
    const-string p1, "JungleMediaPlayer"

    const-string p2, "Error! But Not Auto-Reload, Will Show Error!"

    .line 176
    invoke-static {p1, p2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    invoke-virtual {p1, p3}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bY(Z)V

    :goto_0
    return-void
.end method

.method public onLoading()V
    .locals 2

    .line 144
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->b(Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 145
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bZ(Z)V

    .line 146
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    invoke-static {v0, v1}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->a(Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;Z)Z

    goto :goto_0

    .line 148
    :cond_0
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bZ(Z)V

    :goto_0
    return-void
.end method

.method public onPaused()V
    .locals 0

    return-void
.end method

.method public onResumed()V
    .locals 0

    return-void
.end method

.method public onStopped()V
    .locals 0

    return-void
.end method

.method public xw()V
    .locals 2

    .line 154
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$3;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bY(Z)V

    return-void
.end method
