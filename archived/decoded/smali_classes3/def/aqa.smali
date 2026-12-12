.class public final Ldef/aqa;
.super Ljava/lang/Thread;
.source "DexDownLoad.java"

# interfaces
.implements Ldef/aqs$a;


# instance fields
.field private bCD:Ldef/aqb;

.field private bCE:Ldef/aqs;

.field private bCF:Ldef/ast;

.field private bCG:Ljava/io/RandomAccessFile;

.field private d:Ljava/lang/String;

.field private f:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ldef/aqb;Ldef/ast;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Ldef/aqa;->f:Landroid/content/Context;

    iput-object p3, p0, Ldef/aqa;->bCF:Ldef/ast;

    if-nez p2, :cond_0

    return-void

    :cond_0
    iput-object p2, p0, Ldef/aqa;->bCD:Ldef/aqb;

    new-instance p2, Ldef/aqs;

    new-instance p3, Ldef/aqf;

    iget-object v0, p0, Ldef/aqa;->bCD:Ldef/aqb;

    invoke-direct {p3, v0}, Ldef/aqf;-><init>(Ldef/aqb;)V

    invoke-direct {p2, p3}, Ldef/aqs;-><init>(Ldef/aqv;)V

    iput-object p2, p0, Ldef/aqa;->bCE:Ldef/aqs;

    iget-object p2, p0, Ldef/aqa;->bCD:Ldef/aqb;

    iget-object p2, p2, Ldef/aqb;->a:Ljava/lang/String;

    invoke-static {p1, p2}, Ldef/aqb;->b(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldef/aqa;->d:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "dDownLoad"

    const-string p3, "DexDownLoad()"

    invoke-static {p1, p2, p3}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string p1, "dDownLoad"

    const-string v0, "clearMarker()"

    invoke-static {p0, p1, v0}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Ldef/apn;)Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Ldef/aqa;->bCD:Ldef/aqb;

    iget-object v1, v1, Ldef/aqb;->b:Ljava/lang/String;

    const-string v2, "used"

    invoke-static {p1, v1, v2}, Ldef/aqh;->a(Ldef/apn;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/aql;

    invoke-virtual {p1}, Ldef/aql;->e()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Ldef/aqa;->bCD:Ldef/aqb;

    iget-object v1, v1, Ldef/aqb;->d:Ljava/lang/String;

    invoke-static {p1, v1}, Ldef/aqb;->a(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    if-lez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    const-string v1, "dDownLoad"

    const-string v2, "isUsed()"

    invoke-static {p1, v1, v2}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return v0
.end method

.method private a(Ldef/apn;Ldef/aql;Ldef/aqb;)Z
    .locals 4

    iget-object v0, p3, Ldef/aqb;->b:Ljava/lang/String;

    iget-object v1, p3, Ldef/aqb;->c:Ljava/lang/String;

    iget-object p3, p3, Ldef/aqb;->d:Ljava/lang/String;

    const-string v2, "errorstatus"

    invoke-virtual {p2}, Ldef/aql;->f()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v2, 0x1

    if-eqz p2, :cond_1

    new-instance p2, Ljava/io/File;

    iget-object p3, p0, Ldef/aqa;->f:Landroid/content/Context;

    iget-object v0, p0, Ldef/aqa;->bCF:Ldef/ast;

    invoke-virtual {v0}, Ldef/ast;->a()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ldef/aqa;->bCF:Ldef/ast;

    invoke-virtual {v1}, Ldef/ast;->b()Ljava/lang/String;

    move-result-object v1

    invoke-static {p3, v0, v1}, Ldef/aqb;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p2

    if-nez p2, :cond_0

    iget-object p2, p0, Ldef/aqa;->f:Landroid/content/Context;

    iget-object p3, p0, Ldef/aqa;->bCF:Ldef/ast;

    invoke-static {p2, p1, p3}, Ldef/aqb;->a(Landroid/content/Context;Ldef/apn;Ldef/ast;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    :try_start_0
    iget-object p1, p0, Ldef/aqa;->f:Landroid/content/Context;

    iget-object p2, p0, Ldef/aqa;->bCF:Ldef/ast;

    invoke-static {p1, p2}, Ldef/aqb;->d(Landroid/content/Context;Ldef/ast;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return v2

    :cond_1
    new-instance p2, Ljava/io/File;

    iget-object v3, p0, Ldef/aqa;->d:Ljava/lang/String;

    invoke-direct {p2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p2

    if-nez p2, :cond_2

    const/4 p1, 0x0

    return p1

    :cond_2
    iget-object p2, p0, Ldef/aqa;->f:Landroid/content/Context;

    invoke-static {p2, v0, v1}, Ldef/aqb;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v0, v1, p3}, Ldef/aql;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-class v1, Ldef/aql;

    invoke-virtual {p1, p2, v1}, Ldef/apn;->g(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_3

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_3

    return v2

    :cond_3
    :try_start_1
    iget-object p2, p0, Ldef/aqa;->f:Landroid/content/Context;

    iget-object v1, p0, Ldef/aqa;->bCF:Ldef/ast;

    invoke-virtual {v1}, Ldef/ast;->b()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v0, v1}, Ldef/aqb;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    iget-object p2, p0, Ldef/aqa;->f:Landroid/content/Context;

    iget-object v0, p0, Ldef/aqa;->bCF:Ldef/ast;

    iget-object v1, p0, Ldef/aqa;->d:Ljava/lang/String;

    invoke-static {p2, p1, v0, v1, p3}, Ldef/aqb;->a(Landroid/content/Context;Ldef/apn;Ldef/ast;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Ldef/aqa;->f:Landroid/content/Context;

    iget-object p2, p0, Ldef/aqa;->bCF:Ldef/ast;

    invoke-static {p1, p2}, Ldef/aqb;->d(Landroid/content/Context;Ldef/ast;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    const-string p2, "dDownLoad"

    const-string p3, "processDownloadedFile()"

    invoke-static {p1, p2, p3}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return v2
.end method

.method private d()Z
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Ldef/aqa;->bCF:Ldef/ast;

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    iget-object v1, p0, Ldef/aqa;->bCF:Ldef/ast;

    invoke-virtual {v1}, Ldef/ast;->a()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Ldef/aqa;->bCD:Ldef/aqb;

    iget-object v3, v3, Ldef/aqb;->b:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Ldef/aqa;->bCF:Ldef/ast;

    invoke-virtual {v1}, Ldef/ast;->b()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Ldef/aqa;->bCD:Ldef/aqb;

    iget-object v3, v3, Ldef/aqb;->c:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_5

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    iget-object v3, p0, Ldef/aqa;->bCD:Ldef/aqb;

    iget v3, v3, Ldef/aqb;->f:I

    if-lt v1, v3, :cond_1

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    iget-object v3, p0, Ldef/aqa;->bCD:Ldef/aqb;

    iget v3, v3, Ldef/aqb;->e:I

    if-gt v1, v3, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    if-eqz v1, :cond_5

    iget-object v1, p0, Ldef/aqa;->f:Landroid/content/Context;

    invoke-static {v1}, Ldef/asv;->cd(Landroid/content/Context;)I

    move-result v1

    if-ne v1, v2, :cond_2

    const/4 v1, 0x1

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    if-eqz v1, :cond_5

    new-instance v1, Ldef/apn;

    iget-object v3, p0, Ldef/aqa;->f:Landroid/content/Context;

    invoke-static {}, Ldef/aqk;->VN()Ldef/aqk;

    move-result-object v4

    invoke-direct {v1, v3, v4}, Ldef/apn;-><init>(Landroid/content/Context;Ldef/apm;)V

    invoke-direct {p0, v1}, Ldef/aqa;->a(Ldef/apn;)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v1, 0x1

    goto :goto_3

    :cond_3
    iget-object v3, p0, Ldef/aqa;->bCD:Ldef/aqb;

    iget-object v3, v3, Ldef/aqb;->a:Ljava/lang/String;

    invoke-static {v1, v3}, Ldef/aqh;->a(Ldef/apn;Ljava/lang/String;)Ldef/aql;

    move-result-object v3

    if-eqz v3, :cond_4

    iget-object v4, p0, Ldef/aqa;->bCD:Ldef/aqb;

    invoke-direct {p0, v1, v3, v4}, Ldef/aqa;->a(Ldef/apn;Ldef/aql;Ldef/aqb;)Z

    move-result v1

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    :goto_3
    if-nez v1, :cond_5

    iget-object v1, p0, Ldef/aqa;->f:Landroid/content/Context;

    iget-object v3, p0, Ldef/aqa;->bCF:Ldef/ast;

    invoke-virtual {v3}, Ldef/ast;->a()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ldef/aqb;->c(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    :cond_5
    return v0

    :catch_0
    move-exception v1

    const-string v2, "dDownLoad"

    const-string v3, "isNeedDownload()"

    invoke-static {v1, v2, v3}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method


# virtual methods
.method public final a()V
    .locals 3

    :try_start_0
    invoke-virtual {p0}, Ldef/aqa;->start()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "dDownLoad"

    const-string v2, "startDownload()"

    invoke-static {v0, v1, v2}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final b()V
    .locals 9

    :try_start_0
    iget-object v0, p0, Ldef/aqa;->bCG:Ljava/io/RandomAccessFile;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Ldef/aqa;->bCG:Ljava/io/RandomAccessFile;

    invoke-static {v0}, Ldef/aqb;->a(Ljava/io/Closeable;)V

    iget-object v0, p0, Ldef/aqa;->bCD:Ldef/aqb;

    invoke-virtual {v0}, Ldef/aqb;->b()Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Ldef/aqa;->d:Ljava/lang/String;

    invoke-static {v0, v3}, Ldef/aqb;->b(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/aqa;->bCD:Ldef/aqb;

    iget-object v0, v0, Ldef/aqb;->c:Ljava/lang/String;

    new-instance v7, Ldef/apn;

    iget-object v1, p0, Ldef/aqa;->f:Landroid/content/Context;

    invoke-static {}, Ldef/aqk;->VN()Ldef/aqk;

    move-result-object v2

    invoke-direct {v7, v1, v2}, Ldef/apn;-><init>(Landroid/content/Context;Ldef/apm;)V

    new-instance v8, Ldef/aql$a;

    iget-object v1, p0, Ldef/aqa;->bCD:Ldef/aqb;

    iget-object v2, v1, Ldef/aqb;->a:Ljava/lang/String;

    iget-object v1, p0, Ldef/aqa;->bCD:Ldef/aqb;

    iget-object v4, v1, Ldef/aqb;->b:Ljava/lang/String;

    iget-object v1, p0, Ldef/aqa;->bCD:Ldef/aqb;

    iget-object v6, v1, Ldef/aqb;->d:Ljava/lang/String;

    move-object v1, v8

    move-object v5, v0

    invoke-direct/range {v1 .. v6}, Ldef/aql$a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "copy"

    invoke-virtual {v8, v1}, Ldef/aql$a;->ee(Ljava/lang/String;)Ldef/aql$a;

    move-result-object v1

    invoke-virtual {v1}, Ldef/aql$a;->VO()Ldef/aql;

    move-result-object v1

    iget-object v2, p0, Ldef/aqa;->bCD:Ldef/aqb;

    iget-object v2, v2, Ldef/aqb;->a:Ljava/lang/String;

    iget-object v3, p0, Ldef/aqa;->bCD:Ldef/aqb;

    iget-object v3, v3, Ldef/aqb;->b:Ljava/lang/String;

    iget-object v4, p0, Ldef/aqa;->bCD:Ldef/aqb;

    iget-object v4, v4, Ldef/aqb;->d:Ljava/lang/String;

    invoke-static {v2, v3, v0, v4}, Ldef/aql;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v1, v0}, Ldef/apn;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Ldef/aqa;->f:Landroid/content/Context;

    iget-object v1, p0, Ldef/aqa;->bCD:Ldef/aqb;

    iget-object v1, v1, Ldef/aqb;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Ldef/aqa;->a(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_2

    :try_start_1
    iget-object v0, p0, Ldef/aqa;->f:Landroid/content/Context;

    iget-object v1, p0, Ldef/aqa;->bCF:Ldef/ast;

    iget-object v2, p0, Ldef/aqa;->d:Ljava/lang/String;

    iget-object v3, p0, Ldef/aqa;->bCD:Ldef/aqb;

    iget-object v3, v3, Ldef/aqb;->d:Ljava/lang/String;

    invoke-static {v0, v7, v1, v2, v3}, Ldef/aqb;->a(Landroid/content/Context;Ldef/apn;Ldef/ast;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Ldef/aqa;->f:Landroid/content/Context;

    iget-object v1, p0, Ldef/aqa;->bCF:Ldef/ast;

    invoke-static {v0, v1}, Ldef/aqb;->d(Landroid/content/Context;Ldef/ast;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_2
    const-string v1, "dDownLoad"

    const-string v2, "onFinish1"

    invoke-static {v0, v1, v2}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    new-instance v0, Ldef/aqz;

    iget-object v1, p0, Ldef/aqa;->f:Landroid/content/Context;

    iget-object v2, p0, Ldef/aqa;->bCF:Ldef/ast;

    invoke-virtual {v2}, Ldef/ast;->a()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Ldef/aqa;->bCF:Ldef/ast;

    invoke-virtual {v3}, Ldef/ast;->b()Ljava/lang/String;

    move-result-object v3

    const-string v4, "O008"

    invoke-direct {v0, v1, v2, v3, v4}, Ldef/aqz;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "{\"param_int_first\":1}"

    invoke-virtual {v0, v1}, Ldef/aqz;->a(Ljava/lang/String;)V

    iget-object v1, p0, Ldef/aqa;->f:Landroid/content/Context;

    invoke-static {v0, v1}, Ldef/ara;->a(Ldef/aqz;Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :cond_1
    :try_start_3
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Ldef/aqa;->d:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    :try_start_4
    const-string v1, "dDownLoad"

    const-string v2, "onFinish"

    invoke-static {v0, v1, v2}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_2

    return-void

    :catch_2
    move-exception v0

    const-string v1, "dDownLoad"

    const-string v2, "onFinish()"

    invoke-static {v0, v1, v2}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public final c()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Ldef/aqa;->bCG:Ljava/io/RandomAccessFile;

    invoke-static {v0}, Ldef/aqb;->a(Ljava/io/Closeable;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final d([BJ)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Ldef/aqa;->bCG:Ljava/io/RandomAccessFile;

    if-nez v0, :cond_1

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Ldef/aqa;->d:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    :cond_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "rw"

    invoke-direct {v1, v0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v1, p0, Ldef/aqa;->bCG:Ljava/io/RandomAccessFile;

    :cond_1
    iget-object v0, p0, Ldef/aqa;->bCG:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p2, p3}, Ljava/io/RandomAccessFile;->seek(J)V

    iget-object p2, p0, Ldef/aqa;->bCG:Ljava/io/RandomAccessFile;

    invoke-virtual {p2, p1}, Ljava/io/RandomAccessFile;->write([B)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "dDownLoad"

    const-string p3, "onDownload()"

    invoke-static {p1, p2, p3}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final run()V
    .locals 5

    :try_start_0
    invoke-direct {p0}, Ldef/aqa;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ldef/aqz;

    iget-object v1, p0, Ldef/aqa;->f:Landroid/content/Context;

    iget-object v2, p0, Ldef/aqa;->bCF:Ldef/ast;

    invoke-virtual {v2}, Ldef/ast;->a()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Ldef/aqa;->bCF:Ldef/ast;

    invoke-virtual {v3}, Ldef/ast;->b()Ljava/lang/String;

    move-result-object v3

    const-string v4, "O008"

    invoke-direct {v0, v1, v2, v3, v4}, Ldef/aqz;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "{\"param_int_first\":0}"

    invoke-virtual {v0, v1}, Ldef/aqz;->a(Ljava/lang/String;)V

    iget-object v1, p0, Ldef/aqa;->f:Landroid/content/Context;

    invoke-static {v0, v1}, Ldef/ara;->a(Ldef/aqz;Landroid/content/Context;)V

    iget-object v0, p0, Ldef/aqa;->bCE:Ldef/aqs;

    invoke-virtual {v0, p0}, Ldef/aqs;->a(Ldef/aqs$a;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    const-string v1, "dDownLoad"

    const-string v2, "run()"

    invoke-static {v0, v1, v2}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
