.class public final Ldef/aqm$a;
.super Ljava/lang/Object;
.source "DiskLruCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/aqm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/aqm$a$a;
    }
.end annotation


# instance fields
.field private final bCZ:Ldef/aqm$c;

.field private final bDa:[Z

.field private synthetic bDb:Ldef/aqm;

.field private c:Z


# direct methods
.method private constructor <init>(Ldef/aqm;Ldef/aqm$c;)V
    .locals 0

    iput-object p1, p0, Ldef/aqm$a;->bDb:Ldef/aqm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Ldef/aqm$a;->bCZ:Ldef/aqm$c;

    invoke-static {p2}, Ldef/aqm$c;->d(Ldef/aqm$c;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Ldef/aqm;->e(Ldef/aqm;)I

    move-result p1

    new-array p1, p1, [Z

    :goto_0
    iput-object p1, p0, Ldef/aqm$a;->bDa:[Z

    return-void
.end method

.method synthetic constructor <init>(Ldef/aqm;Ldef/aqm$c;B)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ldef/aqm$a;-><init>(Ldef/aqm;Ldef/aqm$c;)V

    return-void
.end method

.method static synthetic a(Ldef/aqm$a;)Ldef/aqm$c;
    .locals 0

    iget-object p0, p0, Ldef/aqm$a;->bCZ:Ldef/aqm$c;

    return-object p0
.end method

.method static synthetic b(Ldef/aqm$a;Z)Z
    .locals 0

    const/4 p1, 0x1

    iput-boolean p1, p0, Ldef/aqm$a;->c:Z

    return p1
.end method

.method static synthetic b(Ldef/aqm$a;)[Z
    .locals 0

    iget-object p0, p0, Ldef/aqm$a;->bDa:[Z

    return-object p0
.end method


# virtual methods
.method public final a()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Ldef/aqm$a;->c:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/aqm$a;->bDb:Ldef/aqm;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Ldef/aqm;->a(Ldef/aqm;Ldef/aqm$a;Z)V

    iget-object v0, p0, Ldef/aqm$a;->bDb:Ldef/aqm;

    iget-object v1, p0, Ldef/aqm$a;->bCZ:Ldef/aqm$c;

    invoke-static {v1}, Ldef/aqm$c;->c(Ldef/aqm$c;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/aqm;->c(Ljava/lang/String;)Z

    return-void

    :cond_0
    iget-object v0, p0, Ldef/aqm$a;->bDb:Ldef/aqm;

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Ldef/aqm;->a(Ldef/aqm;Ldef/aqm$a;Z)V

    return-void
.end method

.method public final b()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Ldef/aqm$a;->bDb:Ldef/aqm;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Ldef/aqm;->a(Ldef/aqm;Ldef/aqm$a;Z)V

    return-void
.end method

.method public final iW(I)Ljava/io/OutputStream;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p1, p0, Ldef/aqm$a;->bDb:Ldef/aqm;

    invoke-static {p1}, Ldef/aqm;->e(Ldef/aqm;)I

    move-result p1

    const/4 v0, 0x0

    if-lez p1, :cond_2

    iget-object p1, p0, Ldef/aqm$a;->bDb:Ldef/aqm;

    monitor-enter p1

    :try_start_0
    iget-object v1, p0, Ldef/aqm$a;->bCZ:Ldef/aqm$c;

    invoke-static {v1}, Ldef/aqm$c;->a(Ldef/aqm$c;)Ldef/aqm$a;

    move-result-object v1

    if-ne v1, p0, :cond_1

    iget-object v1, p0, Ldef/aqm$a;->bCZ:Ldef/aqm$c;

    invoke-static {v1}, Ldef/aqm$c;->d(Ldef/aqm$c;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Ldef/aqm$a;->bDa:[Z

    const/4 v2, 0x1

    aput-boolean v2, v1, v0

    :cond_0
    iget-object v1, p0, Ldef/aqm$a;->bCZ:Ldef/aqm$c;

    invoke-virtual {v1, v0}, Ldef/aqm$c;->iZ(I)Ljava/io/File;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    :try_start_2
    iget-object v2, p0, Ldef/aqm$a;->bDb:Ldef/aqm;

    invoke-static {v2}, Ldef/aqm;->f(Ldef/aqm;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_0
    :try_start_4
    new-instance v1, Ldef/aqm$a$a;

    invoke-direct {v1, p0, v2, v0}, Ldef/aqm$a$a;-><init>(Ldef/aqm$a;Ljava/io/OutputStream;B)V

    monitor-exit p1

    return-object v1

    :catch_1
    invoke-static {}, Ldef/aqm;->VP()Ljava/io/OutputStream;

    move-result-object v0

    monitor-exit p1

    return-object v0

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    move-exception v0

    monitor-exit p1

    throw v0

    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected index "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " to be greater than 0 and less than the maximum value count "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "of "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ldef/aqm$a;->bDb:Ldef/aqm;

    invoke-static {v0}, Ldef/aqm;->e(Ldef/aqm;)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
