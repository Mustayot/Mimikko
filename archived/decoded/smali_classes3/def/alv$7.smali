.class Ldef/alv$7;
.super Ljava/lang/Object;
.source "SystemImplMediaPlayer.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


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

    .line 327
    iput-object p1, p0, Ldef/alv$7;->brl:Ldef/alv;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 7

    const/4 p1, 0x1

    if-eq p2, p1, :cond_1

    const/16 v0, 0x64

    if-eq p2, v0, :cond_0

    const-string v0, "!"

    goto :goto_0

    :cond_0
    const-string v0, "MEDIA_ERROR_SERVER_DIED"

    goto :goto_0

    :cond_1
    const-string v0, "MEDIA_ERROR_UNKNOWN"

    :goto_0
    const/16 v1, -0x3f2

    if-eq p3, v1, :cond_5

    const/16 v1, -0x3ef

    if-eq p3, v1, :cond_4

    const/16 v1, -0x3ec

    if-eq p3, v1, :cond_3

    const/16 v1, -0x6e

    if-eq p3, v1, :cond_2

    const-string v1, "!"

    goto :goto_1

    :cond_2
    const-string v1, "MEDIA_ERROR_TIMED_OUT"

    goto :goto_1

    :cond_3
    const-string v1, "MEDIA_ERROR_IO"

    goto :goto_1

    :cond_4
    const-string v1, "MEDIA_ERROR_MALFORMED"

    goto :goto_1

    :cond_5
    const-string v1, "MEDIA_ERROR_UNSUPPORTED"

    .line 359
    :goto_1
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    const-string v3, "what = %d (%s), extra = %d (%s)"

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    .line 360
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    aput-object v0, v4, p1

    const/4 v0, 0x2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, v4, v0

    const/4 p3, 0x3

    aput-object v1, v4, p3

    .line 359
    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    const-string v0, "BaseMediaPlayer"

    .line 362
    invoke-static {v0, p3}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 363
    iget-object v0, p0, Ldef/alv$7;->brl:Ldef/alv;

    invoke-virtual {v0, p2, p3}, Ldef/alv;->m(ILjava/lang/String;)V

    return p1
.end method
