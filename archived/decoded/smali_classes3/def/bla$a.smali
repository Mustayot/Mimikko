.class Ldef/bla$a;
.super Ljava/lang/Object;
.source "UnzipFileTask.java"

# interfaces
.implements Lio/reactivex/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bla;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/Observer<",
        "Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;",
        ">;"
    }
.end annotation


# instance fields
.field private disposables:Lio/reactivex/disposables/CompositeDisposable;

.field final synthetic djt:Ldef/bla;


# direct methods
.method private constructor <init>(Ldef/bla;)V
    .locals 0

    .line 114
    iput-object p1, p0, Ldef/bla$a;->djt:Ldef/bla;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    new-instance p1, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {p1}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    iput-object p1, p0, Ldef/bla$a;->disposables:Lio/reactivex/disposables/CompositeDisposable;

    return-void
.end method

.method synthetic constructor <init>(Ldef/bla;Ldef/bla$1;)V
    .locals 0

    .line 114
    invoke-direct {p0, p1}, Ldef/bla$a;-><init>(Ldef/bla;)V

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 1

    .line 195
    iget-object v0, p0, Ldef/bla$a;->disposables:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    return-void
.end method

.method public g(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 11

    :try_start_0
    const-string v0, "UnzipFileTask"

    .line 126
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " UnzipObserver onNext taskInfo "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v0, 0x0

    .line 130
    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getUrl()Ljava/lang/String;

    move-result-object v2

    const-string v3, "assets://"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 131
    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getUrl()Ljava/lang/String;

    move-result-object v2

    const-string v3, "assets://"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 132
    new-instance v3, Ljava/util/zip/ZipInputStream;

    iget-object v4, p0, Ldef/bla$a;->djt:Ldef/bla;

    invoke-static {v4}, Ldef/bla;->a(Ldef/bla;)Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 133
    iget-object v4, p0, Ldef/bla$a;->djt:Ldef/bla;

    invoke-virtual {v4, v3}, Ldef/bla;->a(Ljava/util/zip/ZipInputStream;)J

    move-result-wide v3

    .line 134
    new-instance v5, Ljava/util/zip/ZipInputStream;

    iget-object v6, p0, Ldef/bla$a;->djt:Ldef/bla;

    invoke-static {v6}, Ldef/bla;->b(Ldef/bla;)Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    invoke-virtual {v6, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v5, v2}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    goto :goto_0

    .line 136
    :cond_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 137
    new-instance v5, Ljava/util/zip/ZipInputStream;

    invoke-direct {v5, v2}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 138
    iget-object v2, p0, Ldef/bla$a;->djt:Ldef/bla;

    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ldef/bla;->jJ(Ljava/lang/String;)J

    move-result-wide v3

    .line 141
    :goto_0
    invoke-virtual {p1, v3, v4}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->cP(J)V

    .line 142
    iget-object v2, p0, Ldef/bla$a;->djt:Ldef/bla;

    invoke-virtual {v2}, Ldef/bla;->onPrepareComplete()V

    .line 146
    :goto_1
    invoke-virtual {v5}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 147
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v6

    .line 148
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v2

    const/4 v7, 0x0

    if-eqz v2, :cond_1

    .line 149
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v6, v7, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 150
    new-instance v6, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayB()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v8, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v6, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 151
    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    goto :goto_3

    .line 153
    :cond_1
    new-instance v2, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayB()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v9, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 154
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_2

    .line 155
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    .line 157
    :cond_2
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 158
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 160
    :cond_3
    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 161
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v2, 0x2000

    .line 163
    new-array v2, v2, [B

    .line 164
    :goto_2
    invoke-virtual {v5, v2}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v8

    const/4 v9, -0x1

    if-eq v8, v9, :cond_4

    int-to-long v9, v8

    add-long/2addr v0, v9

    .line 166
    invoke-virtual {v6, v2, v7, v8}, Ljava/io/FileOutputStream;->write([BII)V

    .line 167
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->flush()V

    .line 169
    iget-object v8, p0, Ldef/bla$a;->djt:Ldef/bla;

    invoke-virtual {v8, v0, v1, v3, v4}, Ldef/bla;->y(JJ)V

    goto :goto_2

    .line 171
    :cond_4
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    .line 174
    :cond_5
    :goto_3
    invoke-virtual {v5}, Ljava/util/zip/ZipInputStream;->closeEntry()V

    goto/16 :goto_1

    .line 176
    :cond_6
    invoke-virtual {v5}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception p1

    const-string v0, "UnzipFileTask"

    const-string v1, "unZipError"

    .line 178
    invoke-static {v0, v1, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 179
    iget-object v0, p0, Ldef/bla$a;->djt:Ldef/bla;

    invoke-virtual {v0, p1}, Ldef/bla;->onError(Ljava/lang/Throwable;)V

    :goto_4
    return-void
.end method

.method public onComplete()V
    .locals 1

    .line 191
    iget-object v0, p0, Ldef/bla$a;->djt:Ldef/bla;

    invoke-virtual {v0}, Ldef/bla;->onComplete()V

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 2

    const-string v0, "UnzipFileTask"

    const-string v1, "unZipError onError"

    .line 185
    invoke-static {v0, v1, p1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 186
    iget-object v0, p0, Ldef/bla$a;->djt:Ldef/bla;

    invoke-virtual {v0, p1}, Ldef/bla;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method public synthetic onNext(Ljava/lang/Object;)V
    .locals 0

    .line 114
    check-cast p1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;

    invoke-virtual {p0, p1}, Ldef/bla$a;->g(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V

    return-void
.end method

.method public onSubscribe(Lio/reactivex/disposables/Disposable;)V
    .locals 1

    .line 120
    iget-object v0, p0, Ldef/bla$a;->disposables:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method
