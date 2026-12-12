.class Ldef/alv$6;
.super Ljava/lang/Object;
.source "SystemImplMediaPlayer.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnBufferingUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/alv;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic brl:Ldef/alv;


# direct methods
.method constructor <init>(Ldef/alv;)V
    .locals 0

    .line 321
    iput-object p1, p0, Ldef/alv$6;->brl:Ldef/alv;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBufferingUpdate(Landroid/media/MediaPlayer;I)V
    .locals 0

    .line 323
    iget-object p1, p0, Ldef/alv$6;->brl:Ldef/alv;

    iput p2, p1, Ldef/alv;->bqT:I

    return-void
.end method
