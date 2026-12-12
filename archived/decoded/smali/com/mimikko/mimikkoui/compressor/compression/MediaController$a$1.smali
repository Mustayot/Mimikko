.class final Lcom/mimikko/mimikkoui/compressor/compression/MediaController$a$1;
.super Ljava/lang/Object;
.source "MediaController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/compressor/compression/MediaController$a;->h(Ljava/lang/String;Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic bSJ:Ljava/lang/String;

.field final synthetic bSK:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/mimikko/mimikkoui/compressor/compression/MediaController$a$1;->bSJ:Ljava/lang/String;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/compressor/compression/MediaController$a$1;->bSK:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 107
    :try_start_0
    new-instance v0, Lcom/mimikko/mimikkoui/compressor/compression/MediaController$a;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/compressor/compression/MediaController$a$1;->bSJ:Ljava/lang/String;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/compressor/compression/MediaController$a$1;->bSK:Ljava/io/File;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/mimikko/mimikkoui/compressor/compression/MediaController$a;-><init>(Ljava/lang/String;Ljava/io/File;Lcom/mimikko/mimikkoui/compressor/compression/MediaController$1;)V

    .line 108
    new-instance v1, Ljava/lang/Thread;

    const-string v2, "VideoConvertRunnable"

    invoke-direct {v1, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 109
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 110
    invoke-virtual {v1}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "MediaController"

    .line 112
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
