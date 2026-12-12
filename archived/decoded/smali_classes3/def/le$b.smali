.class public final Ldef/le$b;
.super Ljava/lang/Object;
.source "DiskLruCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/le;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field final synthetic avT:Ldef/le;

.field private final avU:Ldef/le$c;

.field private avV:Z

.field private final written:[Z


# direct methods
.method private constructor <init>(Ldef/le;Ldef/le$c;)V
    .locals 0

    .line 712
    iput-object p1, p0, Ldef/le$b;->avT:Ldef/le;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 713
    iput-object p2, p0, Ldef/le$b;->avU:Ldef/le$c;

    .line 714
    invoke-static {p2}, Ldef/le$c;->d(Ldef/le$c;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Ldef/le;->e(Ldef/le;)I

    move-result p1

    new-array p1, p1, [Z

    :goto_0
    iput-object p1, p0, Ldef/le$b;->written:[Z

    return-void
.end method

.method synthetic constructor <init>(Ldef/le;Ldef/le$c;Ldef/le$1;)V
    .locals 0

    .line 707
    invoke-direct {p0, p1, p2}, Ldef/le$b;-><init>(Ldef/le;Ldef/le$c;)V

    return-void
.end method

.method static synthetic a(Ldef/le$b;)Ldef/le$c;
    .locals 0

    .line 707
    iget-object p0, p0, Ldef/le$b;->avU:Ldef/le$c;

    return-object p0
.end method

.method static synthetic b(Ldef/le$b;)[Z
    .locals 0

    .line 707
    iget-object p0, p0, Ldef/le$b;->written:[Z

    return-object p0
.end method

.method private ck(I)Ljava/io/InputStream;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 722
    iget-object v0, p0, Ldef/le$b;->avT:Ldef/le;

    monitor-enter v0

    .line 723
    :try_start_0
    iget-object v1, p0, Ldef/le$b;->avU:Ldef/le$c;

    invoke-static {v1}, Ldef/le$c;->a(Ldef/le$c;)Ldef/le$b;

    move-result-object v1

    if-ne v1, p0, :cond_1

    .line 726
    iget-object v1, p0, Ldef/le$b;->avU:Ldef/le$c;

    invoke-static {v1}, Ldef/le$c;->d(Ldef/le$c;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 727
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    .line 730
    :cond_0
    :try_start_1
    new-instance v1, Ljava/io/FileInputStream;

    iget-object v3, p0, Ldef/le$b;->avU:Ldef/le$c;

    invoke-virtual {v3, p1}, Ldef/le$c;->cm(I)Ljava/io/File;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v0

    return-object v1

    .line 732
    :catch_0
    monitor-exit v0

    return-object v2

    .line 724
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :catchall_0
    move-exception p1

    .line 734
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method


# virtual methods
.method public abort()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 792
    iget-object v0, p0, Ldef/le$b;->avT:Ldef/le;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Ldef/le;->a(Ldef/le;Ldef/le$b;Z)V

    return-void
.end method

.method public abortUnlessCommitted()V
    .locals 1

    .line 796
    iget-boolean v0, p0, Ldef/le$b;->avV:Z

    if-nez v0, :cond_0

    .line 798
    :try_start_0
    invoke-virtual {p0}, Ldef/le$b;->abort()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public cl(I)Ljava/io/File;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 747
    iget-object v0, p0, Ldef/le$b;->avT:Ldef/le;

    monitor-enter v0

    .line 748
    :try_start_0
    iget-object v1, p0, Ldef/le$b;->avU:Ldef/le$c;

    invoke-static {v1}, Ldef/le$c;->a(Ldef/le$c;)Ldef/le$b;

    move-result-object v1

    if-ne v1, p0, :cond_2

    .line 751
    iget-object v1, p0, Ldef/le$b;->avU:Ldef/le$c;

    invoke-static {v1}, Ldef/le$c;->d(Ldef/le$c;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 752
    iget-object v1, p0, Ldef/le$b;->written:[Z

    const/4 v2, 0x1

    aput-boolean v2, v1, p1

    .line 754
    :cond_0
    iget-object v1, p0, Ldef/le$b;->avU:Ldef/le$c;

    invoke-virtual {v1, p1}, Ldef/le$c;->cn(I)Ljava/io/File;

    move-result-object p1

    .line 755
    iget-object v1, p0, Ldef/le$b;->avT:Ldef/le;

    invoke-static {v1}, Ldef/le;->f(Ldef/le;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    .line 756
    iget-object v1, p0, Ldef/le$b;->avT:Ldef/le;

    invoke-static {v1}, Ldef/le;->f(Ldef/le;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 758
    :cond_1
    monitor-exit v0

    return-object p1

    .line 749
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :catchall_0
    move-exception p1

    .line 759
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public commit()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 783
    iget-object v0, p0, Ldef/le$b;->avT:Ldef/le;

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Ldef/le;->a(Ldef/le;Ldef/le$b;Z)V

    .line 784
    iput-boolean v1, p0, Ldef/le$b;->avV:Z

    return-void
.end method

.method public e(ILjava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 766
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-virtual {p0, p1}, Ldef/le$b;->cl(I)Ljava/io/File;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 767
    new-instance p1, Ljava/io/OutputStreamWriter;

    sget-object v2, Ldef/lg;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, v1, v2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 768
    :try_start_1
    invoke-virtual {p1, p2}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 770
    invoke-static {p1}, Ldef/lg;->closeQuietly(Ljava/io/Closeable;)V

    return-void

    :catchall_0
    move-exception p2

    move-object v0, p1

    goto :goto_0

    :catchall_1
    move-exception p2

    :goto_0
    invoke-static {v0}, Ldef/lg;->closeQuietly(Ljava/io/Closeable;)V

    throw p2
.end method

.method public getString(I)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 742
    invoke-direct {p0, p1}, Ldef/le$b;->ck(I)Ljava/io/InputStream;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 743
    invoke-static {p1}, Ldef/le;->g(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method
