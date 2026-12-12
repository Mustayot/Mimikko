.class Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$b;
.super Ljava/lang/Object;
.source "JungleMediaPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# instance fields
.field public bqM:Lcom/jungle/mediaplayer/base/VideoInfo;

.field public brG:I


# direct methods
.method public constructor <init>(Lcom/jungle/mediaplayer/base/VideoInfo;I)V
    .locals 0

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$b;->bqM:Lcom/jungle/mediaplayer/base/VideoInfo;

    .line 62
    iput p2, p0, Lcom/jungle/mediaplayer/widgets/JungleMediaPlayer$b;->brG:I

    return-void
.end method
