.class Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$2;
.super Ljava/lang/Object;
.source "JungleMediaPlayer.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 133
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$2;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v0, "JungleMediaPlayer"

    const-string v1, "Auto-Reload Failed, Will Show Error!"

    .line 136
    invoke-static {v0, v1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$2;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->bY(Z)V

    return-void
.end method
