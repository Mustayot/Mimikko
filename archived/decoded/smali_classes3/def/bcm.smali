.class public Ldef/bcm;
.super Ljava/lang/Object;
.source "PathConversion.java"


# instance fields
.field private cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/photo_process/album/e;Lcom/mimikko/mimikkoui/photo_process/album/e;Lcom/mimikko/mimikkoui/photo_process/album/e;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mimikko/mimikkoui/photo_process/album/e<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Ldef/bcm;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 40
    iput-object p2, p0, Ldef/bcm;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    .line 41
    iput-object p3, p0, Ldef/bcm;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    return-void
.end method


# virtual methods
.method public hx(Ljava/lang/String;)Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;
    .locals 9
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation build Landroid/support/annotation/WorkerThread;
    .end annotation

    .line 47
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 48
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    .line 50
    new-instance v2, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    invoke-direct {v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;-><init>()V

    .line 51
    invoke-virtual {v2, p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setPath(Ljava/lang/String;)V

    .line 52
    invoke-virtual {v2, v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setName(Ljava/lang/String;)V

    const-string v3, "."

    .line 54
    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    const-string v3, "\\."

    .line 55
    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v4

    .line 56
    :cond_0
    invoke-virtual {v2, v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setTitle(Ljava/lang/String;)V

    .line 58
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 59
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setBucketName(Ljava/lang/String;)V

    .line 61
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v1

    invoke-static {p1}, Landroid/webkit/MimeTypeMap;->getFileExtensionFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 62
    invoke-virtual {v2, v1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setMimeType(Ljava/lang/String;)V

    .line 63
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 64
    invoke-virtual {v2, v5, v6}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cq(J)V

    .line 65
    invoke-virtual {v2, v5, v6}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->cr(J)V

    .line 66
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-virtual {v2, v5, v6}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setSize(J)V

    .line 68
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v5, 0x2

    if-nez v3, :cond_2

    const-string v3, "video"

    .line 69
    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x2

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    const-string v6, "image"

    .line 71
    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_3

    const/4 v3, 0x1

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    .line 74
    :cond_3
    :goto_1
    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->mu(I)V

    .line 77
    iget-object v6, p0, Ldef/bcm;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    if-eqz v6, :cond_4

    iget-object v6, p0, Ldef/bcm;->cEj:Lcom/mimikko/mimikkoui/photo_process/album/e;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v6, v0}, Lcom/mimikko/mimikkoui/photo_process/album/e;->aN(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 78
    invoke-virtual {v2, v4}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setEnable(Z)V

    .line 80
    :cond_4
    iget-object v0, p0, Ldef/bcm;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    if-eqz v0, :cond_5

    iget-object v0, p0, Ldef/bcm;->cFf:Lcom/mimikko/mimikkoui/photo_process/album/e;

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/e;->aN(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 81
    invoke-virtual {v2, v4}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setEnable(Z)V

    :cond_5
    if-ne v3, v5, :cond_6

    .line 85
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 87
    :try_start_0
    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 88
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    .line 89
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result p1

    int-to-long v5, p1

    invoke-virtual {v2, v5, v6}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setDuration(J)V

    .line 90
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result p1

    invoke-virtual {v2, p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setWidth(I)V

    .line 91
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result p1

    invoke-virtual {v2, p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setHeight(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    .line 94
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    .line 95
    throw p1

    .line 94
    :catch_0
    :goto_2
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    .line 97
    iget-object p1, p0, Ldef/bcm;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    if-eqz p1, :cond_6

    iget-object p1, p0, Ldef/bcm;->cDY:Lcom/mimikko/mimikkoui/photo_process/album/e;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getDuration()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/e;->aN(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 98
    invoke-virtual {v2, v4}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->setEnable(Z)V

    :cond_6
    return-object v2
.end method
