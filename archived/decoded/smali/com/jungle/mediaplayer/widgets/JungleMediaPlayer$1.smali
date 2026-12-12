.class Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$1;
.super Ljava/lang/Object;
.source "JungleMediaPlayer.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->Qz()V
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

    .line 103
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$1;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 106
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$1;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    iget-object p1, p1, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->brN:Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;

    invoke-virtual {p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerBottomControl;->getPlayPosition()I

    move-result p1

    const-string v0, "JungleMediaPlayer"

    .line 107
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const-string v2, "Will Replay Media From Position: %d."

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    iget-object v0, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$1;->brF:Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;

    invoke-static {v0}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;->a(Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;)Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$a;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$a;->hr(I)V

    return-void
.end method
