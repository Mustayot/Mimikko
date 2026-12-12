.class public final Ldef/api;
.super Ldef/apl;
.source "AnrLogProcessor.java"


# static fields
.field private static a:Z = true


# instance fields
.field private b:[Ljava/lang/String;

.field private c:I

.field private d:Z

.field private e:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method protected constructor <init>(I)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/apl;-><init>(I)V

    const/16 p1, 0xa

    new-array p1, p1, [Ljava/lang/String;

    iput-object p1, p0, Ldef/api;->b:[Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Ldef/api;->c:I

    iput-boolean p1, p0, Ldef/api;->d:Z

    iput p1, p0, Ldef/api;->e:I

    return-void
.end method

.method private d()Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :try_start_0
    iget v1, p0, Ldef/api;->c:I

    :goto_0
    const/16 v2, 0xa

    if-ge v1, v2, :cond_0

    const/16 v2, 0x9

    if-gt v1, v2, :cond_0

    iget-object v2, p0, Ldef/api;->b:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_1
    iget v2, p0, Ldef/api;->c:I

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Ldef/api;->b:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :catch_0
    move-exception v1

    const-string v2, "ANRWriter"

    const-string v3, "getLogInfo"

    invoke-static {v1, v2, v3}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method protected final a(Ljava/util/List;)Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/ast;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/anr/traces.txt"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    return-object v0

    :cond_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_15
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_e
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_b
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v2}, Ljava/io/InputStream;->available()I

    move-result v1

    const v3, 0xfa000

    if-le v1, v3, :cond_1

    sub-int/2addr v1, v3

    int-to-long v3, v1

    invoke-virtual {v2, v3, v4}, Ljava/io/InputStream;->skip(J)J

    :cond_1
    new-instance v1, Ldef/aqo;

    sget-object v3, Ldef/aqp;->bDj:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ldef/aqo;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_a
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_9
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_8
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :cond_2
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Ldef/aqo;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const-string v6, "pid"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_4

    :goto_1
    const-string v4, "\"main\""

    invoke-virtual {v5, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-virtual {v1}, Ldef/aqo;->a()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_3
    const/4 v4, 0x1

    :cond_4
    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_2
    .catch Ljava/io/EOFException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_16
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v6, :cond_5

    if-eqz v4, :cond_5

    goto :goto_3

    :cond_5
    if-eqz v4, :cond_2

    :try_start_3
    iget v6, p0, Ldef/api;->c:I

    const/16 v8, 0x9

    if-le v6, v8, :cond_6

    iput v3, p0, Ldef/api;->c:I

    :cond_6
    iget-object v6, p0, Ldef/api;->b:[Ljava/lang/String;

    iget v8, p0, Ldef/api;->c:I

    aput-object v5, v6, v8

    iget v6, p0, Ldef/api;->c:I

    add-int/2addr v6, v7

    iput v6, p0, Ldef/api;->c:I
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/io/EOFException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_16
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_2

    :catch_0
    move-exception v6

    :try_start_4
    const-string v8, "ANRWriter"

    const-string v9, "addData"

    invoke-static {v6, v8, v9}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    iget v6, p0, Ldef/api;->e:I

    const/4 v8, 0x5

    if-ne v6, v8, :cond_7

    goto :goto_3

    :cond_7
    iget-boolean v6, p0, Ldef/api;->d:Z

    if-nez v6, :cond_9

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldef/ast;

    invoke-virtual {v7}, Ldef/ast;->WL()[Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v5}, Ldef/api;->c([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    iput-boolean v8, p0, Ldef/api;->d:Z

    iget-boolean v8, p0, Ldef/api;->d:Z

    if-eqz v8, :cond_8

    invoke-virtual {p0, v7}, Ldef/api;->a(Ldef/ast;)V

    goto :goto_0

    :cond_9
    iget v5, p0, Ldef/api;->e:I

    add-int/2addr v5, v7

    iput v5, p0, Ldef/api;->e:I
    :try_end_4
    .catch Ljava/io/EOFException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/io/FileNotFoundException; {:try_start_4 .. :try_end_4} :catch_16
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_0

    :catch_1
    move-exception p1

    goto :goto_7

    :catch_2
    move-exception p1

    goto/16 :goto_a

    :catch_3
    :goto_3
    :try_start_5
    invoke-virtual {v1}, Ldef/aqo;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_5

    :catch_4
    move-exception p1

    const-string v1, "ANRWriter"

    const-string v3, "initLog2"

    goto :goto_4

    :catch_5
    move-exception p1

    const-string v1, "ANRWriter"

    const-string v3, "initLog1"

    :goto_4
    invoke-static {p1, v1, v3}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_5
    :try_start_6
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_7
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_6

    goto/16 :goto_15

    :catch_6
    move-exception p1

    const-string v1, "ANRWriter"

    const-string v2, "initLog4"

    goto :goto_6

    :catch_7
    move-exception p1

    const-string v1, "ANRWriter"

    const-string v2, "initLog3"

    :goto_6
    invoke-static {p1, v1, v2}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_15

    :catchall_0
    move-exception p1

    move-object v1, v0

    goto/16 :goto_d

    :catch_8
    move-exception p1

    move-object v1, v0

    goto :goto_7

    :catch_9
    move-exception p1

    move-object v1, v0

    goto :goto_a

    :catch_a
    move-object v1, v0

    goto/16 :goto_12

    :catchall_1
    move-exception p1

    move-object v1, v0

    move-object v2, v1

    goto :goto_d

    :catch_b
    move-exception p1

    move-object v1, v0

    move-object v2, v1

    :goto_7
    :try_start_7
    const-string v3, "ANRWriter"

    const-string v4, "initLog"

    invoke-static {p1, v3, v4}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    if-eqz v1, :cond_a

    :try_start_8
    invoke-virtual {v1}, Ldef/aqo;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_d
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_8} :catch_c

    goto :goto_9

    :catch_c
    move-exception p1

    const-string v1, "ANRWriter"

    const-string v3, "initLog2"

    goto :goto_8

    :catch_d
    move-exception p1

    const-string v1, "ANRWriter"

    const-string v3, "initLog1"

    :goto_8
    invoke-static {p1, v1, v3}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    :goto_9
    if-eqz v2, :cond_f

    :try_start_9
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_7
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_6

    goto/16 :goto_15

    :catch_e
    move-exception p1

    move-object v1, v0

    move-object v2, v1

    :goto_a
    :try_start_a
    const-string v3, "ANRWriter"

    const-string v4, "initLog"

    invoke-static {p1, v3, v4}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    if-eqz v1, :cond_b

    :try_start_b
    invoke-virtual {v1}, Ldef/aqo;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_10
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_b} :catch_f

    goto :goto_c

    :catch_f
    move-exception p1

    const-string v1, "ANRWriter"

    const-string v3, "initLog2"

    goto :goto_b

    :catch_10
    move-exception p1

    const-string v1, "ANRWriter"

    const-string v3, "initLog1"

    :goto_b
    invoke-static {p1, v1, v3}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    :goto_c
    if-eqz v2, :cond_f

    :try_start_c
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_7
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_c} :catch_6

    goto :goto_15

    :catchall_2
    move-exception p1

    :goto_d
    if-eqz v1, :cond_c

    :try_start_d
    invoke-virtual {v1}, Ldef/aqo;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_12
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_d} :catch_11

    goto :goto_f

    :catch_11
    move-exception v0

    const-string v1, "ANRWriter"

    const-string v3, "initLog2"

    goto :goto_e

    :catch_12
    move-exception v0

    const-string v1, "ANRWriter"

    const-string v3, "initLog1"

    :goto_e
    invoke-static {v0, v1, v3}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    :goto_f
    if-eqz v2, :cond_d

    :try_start_e
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_14
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_e} :catch_13

    goto :goto_11

    :catch_13
    move-exception v0

    const-string v1, "ANRWriter"

    const-string v2, "initLog4"

    goto :goto_10

    :catch_14
    move-exception v0

    const-string v1, "ANRWriter"

    const-string v2, "initLog3"

    :goto_10
    invoke-static {v0, v1, v2}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    :goto_11
    throw p1

    :catch_15
    move-object v1, v0

    move-object v2, v1

    :catch_16
    :goto_12
    if-eqz v1, :cond_e

    :try_start_f
    invoke-virtual {v1}, Ldef/aqo;->close()V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_18
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_f} :catch_17

    goto :goto_14

    :catch_17
    move-exception p1

    const-string v1, "ANRWriter"

    const-string v3, "initLog2"

    goto :goto_13

    :catch_18
    move-exception p1

    const-string v1, "ANRWriter"

    const-string v3, "initLog1"

    :goto_13
    invoke-static {p1, v1, v3}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    :goto_14
    if-eqz v2, :cond_f

    :try_start_10
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_7
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_10} :catch_6

    :cond_f
    :goto_15
    iget-boolean p1, p0, Ldef/api;->d:Z

    if-eqz p1, :cond_10

    invoke-direct {p0}, Ldef/api;->d()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_10
    return-object v0
.end method

.method protected final a(Landroid/content/Context;)Z
    .locals 5

    invoke-static {p1}, Ldef/asv;->cd(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    sget-boolean v0, Ldef/api;->a:Z

    if-eqz v0, :cond_2

    sput-boolean v2, Ldef/api;->a:Z

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    new-instance v3, Ldef/apy;

    invoke-direct {v3, p1}, Ldef/apy;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3}, Ldef/apy;->VK()Ldef/apz;

    move-result-object p1

    if-nez p1, :cond_0

    monitor-exit v0

    return v1

    :cond_0
    invoke-virtual {p1}, Ldef/apz;->c()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {p1, v2}, Ldef/apz;->c(Z)V

    invoke-virtual {v3, p1}, Ldef/apy;->a(Ldef/apz;)V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v1

    :cond_1
    monitor-exit v0

    return v2

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1

    :cond_2
    return v2
.end method
