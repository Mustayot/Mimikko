.class public Ldef/aue;
.super Ljava/lang/Object;
.source "PlatformManager.java"

# interfaces
.implements Lcom/mimikko/live2d/framework/b;


# static fields
.field public static final TAG:Ljava/lang/String; = "Live2D App"


# instance fields
.field private bPu:Ljavax/microedition/khronos/opengles/GL10;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljp/live2d/ALive2DModel;ILjava/lang/String;)V
    .locals 2

    .line 59
    :try_start_0
    invoke-static {p3}, Ldef/auh;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p3

    const/4 v0, 0x1

    .line 64
    iget-object v1, p0, Ldef/aue;->bPu:Ljavax/microedition/khronos/opengles/GL10;

    invoke-static {v1, p3, v0}, Ldef/aui;->a(Ljavax/microedition/khronos/opengles/GL10;Ljava/io/InputStream;Z)I

    move-result v0

    .line 65
    check-cast p1, Ldef/btw;

    invoke-virtual {p1, p2, v0}, Ldef/btw;->co(II)V

    .line 67
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 69
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public d(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 0

    .line 78
    iput-object p1, p0, Ldef/aue;->bPu:Ljavax/microedition/khronos/opengles/GL10;

    return-void
.end method

.method public eJ(Ljava/lang/String;)[B
    .locals 3

    const/4 v0, 0x0

    .line 32
    :try_start_0
    invoke-static {}, Ldef/auc;->Yt()Ldef/auc;

    move-result-object v1

    invoke-static {p1}, Ldef/auh;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    invoke-virtual {v1, p1}, Ldef/auc;->D(Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 33
    :try_start_1
    invoke-static {p1}, Ldef/aum;->w(Ljava/io/InputStream;)[B

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 37
    invoke-static {p1}, Ldef/aum;->b(Ljava/io/Closeable;)V

    move-object v0, v1

    goto :goto_1

    :catch_0
    move-exception v1

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception v1

    move-object p1, v0

    .line 35
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 37
    invoke-static {p1}, Ldef/aum;->b(Ljava/io/Closeable;)V

    :goto_1
    return-object v0

    :catchall_1
    move-exception v0

    move-object v2, v0

    move-object v0, p1

    move-object p1, v2

    :goto_2
    invoke-static {v0}, Ldef/aum;->b(Ljava/io/Closeable;)V

    .line 38
    throw p1
.end method

.method public eK(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 46
    :try_start_0
    invoke-static {p1}, Ldef/auh;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 47
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 51
    invoke-static {p1}, Ldef/aum;->b(Ljava/io/Closeable;)V

    move-object v0, v1

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_0
    move-exception v1

    goto :goto_0

    :catchall_1
    move-exception p1

    move-object v2, v0

    move-object v0, p1

    move-object p1, v2

    goto :goto_2

    :catch_1
    move-exception v1

    move-object p1, v0

    .line 49
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 51
    invoke-static {p1}, Ldef/aum;->b(Ljava/io/Closeable;)V

    :goto_1
    return-object v0

    :goto_2
    invoke-static {p1}, Ldef/aum;->b(Ljava/io/Closeable;)V

    .line 52
    throw v0
.end method

.method public eL(Ljava/lang/String;)Ljp/live2d/ALive2DModel;
    .locals 0

    .line 82
    invoke-virtual {p0, p1}, Ldef/aue;->eJ(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p1}, Ldef/btw;->ag([B)Ldef/btw;

    move-result-object p1

    return-object p1
.end method

.method public log(Ljava/lang/String;)V
    .locals 1

    const-string v0, "Live2D App"

    .line 74
    invoke-static {v0, p1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
