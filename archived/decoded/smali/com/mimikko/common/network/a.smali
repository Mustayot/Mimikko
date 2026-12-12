.class public Lcom/mimikko/common/network/a;
.super Ljava/lang/Object;
.source "ApiTool.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/common/network/a$d;,
        Lcom/mimikko/common/network/a$e;,
        Lcom/mimikko/common/network/a$c;,
        Lcom/mimikko/common/network/a$a;,
        Lcom/mimikko/common/network/a$b;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "ApiTool"

.field public static final bJN:I = 0x1

.field public static final bJO:I = 0xbb8

.field private static bJP:Lretrofit2/Retrofit;

.field private static bJQ:Lretrofit2/Retrofit;

.field static bJR:Lcom/mimikko/common/network/b;

.field private static retrofit:Lretrofit2/Retrofit;

.field static sContext:Landroid/content/Context;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "StaticFieldLeak"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static N(Ljava/io/File;)Lokhttp3/y$b;
    .locals 2

    const-string v0, "multipart/form-data"

    .line 129
    invoke-static {v0}, Lokhttp3/x;->oN(Ljava/lang/String;)Lokhttp3/x;

    move-result-object v0

    invoke-static {v0, p0}, Lokhttp3/ac;->create(Lokhttp3/x;Ljava/io/File;)Lokhttp3/ac;

    move-result-object v0

    const-string v1, ""

    .line 130
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, v0}, Lokhttp3/y$b;->b(Ljava/lang/String;Ljava/lang/String;Lokhttp3/ac;)Lokhttp3/y$b;

    move-result-object p0

    return-object p0
.end method

.method public static XG()V
    .locals 1

    const/4 v0, 0x0

    .line 79
    sput-object v0, Lcom/mimikko/common/network/a;->retrofit:Lretrofit2/Retrofit;

    .line 80
    sput-object v0, Lcom/mimikko/common/network/a;->bJP:Lretrofit2/Retrofit;

    .line 81
    sput-object v0, Lcom/mimikko/common/network/a;->bJQ:Lretrofit2/Retrofit;

    return-void
.end method

.method public static a(Lcom/mimikko/common/network/d;)Lcom/mimikko/common/network/a$b;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/mimikko/common/network/d;",
            ">(TT;)",
            "Lcom/mimikko/common/network/a$b<",
            "TT;>;"
        }
    .end annotation

    .line 120
    new-instance v0, Lcom/mimikko/common/network/a$b;

    invoke-direct {v0, p0}, Lcom/mimikko/common/network/a$b;-><init>(Lcom/mimikko/common/network/d;)V

    return-object v0
.end method

.method private static synthetic a(Lio/reactivex/Observable;)Lio/reactivex/ObservableSource;
    .locals 4

    .line 242
    new-instance v0, Lcom/mimikko/common/network/e;

    sget-object v1, Lcom/mimikko/common/network/a;->sContext:Landroid/content/Context;

    const/4 v2, 0x1

    const/16 v3, 0xbb8

    invoke-direct {v0, v1, v2, v3}, Lcom/mimikko/common/network/e;-><init>(Landroid/content/Context;II)V

    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->retryWhen(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static a(Lcom/mimikko/common/network/b;)V
    .locals 0

    .line 63
    sput-object p0, Lcom/mimikko/common/network/a;->bJR:Lcom/mimikko/common/network/b;

    return-void
.end method

.method public static a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/reactivex/Observable<",
            "Lcom/mimikko/common/bean/d<",
            "TT;>;>;",
            "Lio/reactivex/Observer<",
            "Lcom/mimikko/common/bean/d<",
            "TT;>;>;)V"
        }
    .end annotation

    .line 230
    sget-object v0, Lcom/mimikko/common/network/-$$Lambda$a$fTGIokgIshdkJg9luKssZ63CmW8;->INSTANCE:Lcom/mimikko/common/network/-$$Lambda$a$fTGIokgIshdkJg9luKssZ63CmW8;

    .line 231
    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->compose(Lio/reactivex/ObservableTransformer;)Lio/reactivex/Observable;

    move-result-object p0

    .line 232
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p0

    .line 233
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->unsubscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p0

    .line 234
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p0

    .line 235
    invoke-virtual {p0, p1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/Observer;)V

    return-void
.end method

.method public static a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/reactivex/Observable<",
            "Lcom/mimikko/common/bean/d<",
            "TT;>;>;",
            "Lio/reactivex/Observer<",
            "Lcom/mimikko/common/bean/d<",
            "TT;>;>;",
            "Ldef/bnu<",
            "Lcom/mimikko/common/bean/d<",
            "TT;>;>;)V"
        }
    .end annotation

    .line 241
    sget-object v0, Lcom/mimikko/common/network/-$$Lambda$a$2mx1v2H0ZjVbXsTa9yRnqVuagN8;->INSTANCE:Lcom/mimikko/common/network/-$$Lambda$a$2mx1v2H0ZjVbXsTa9yRnqVuagN8;

    .line 242
    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->compose(Lio/reactivex/ObservableTransformer;)Lio/reactivex/Observable;

    move-result-object p0

    .line 243
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p0

    .line 244
    invoke-virtual {p0, p2}, Lio/reactivex/Observable;->compose(Lio/reactivex/ObservableTransformer;)Lio/reactivex/Observable;

    move-result-object p0

    .line 245
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object p2

    invoke-virtual {p0, p2}, Lio/reactivex/Observable;->unsubscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p0

    .line 246
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object p2

    invoke-virtual {p0, p2}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p0

    .line 247
    invoke-virtual {p0, p1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/Observer;)V

    return-void
.end method

.method private static synthetic b(Lio/reactivex/Observable;)Lio/reactivex/ObservableSource;
    .locals 4

    .line 231
    new-instance v0, Lcom/mimikko/common/network/e;

    sget-object v1, Lcom/mimikko/common/network/a;->sContext:Landroid/content/Context;

    const/4 v2, 0x1

    const/16 v3, 0xbb8

    invoke-direct {v0, v1, v2, v3}, Lcom/mimikko/common/network/e;-><init>(Landroid/content/Context;II)V

    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->retryWhen(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static ck(Landroid/content/Context;)V
    .locals 0
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 59
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/mimikko/common/network/a;->sContext:Landroid/content/Context;

    return-void
.end method

.method public static declared-synchronized cl(Landroid/content/Context;)Lretrofit2/Retrofit;
    .locals 3

    const-class v0, Lcom/mimikko/common/network/a;

    monitor-enter v0

    .line 67
    :try_start_0
    sget-object v1, Lcom/mimikko/common/network/a;->retrofit:Lretrofit2/Retrofit;

    if-nez v1, :cond_1

    .line 68
    new-instance v1, Lretrofit2/Retrofit$Builder;

    invoke-direct {v1}, Lretrofit2/Retrofit$Builder;-><init>()V

    sget-boolean v2, Ldef/ath;->bIT:Z

    if-eqz v2, :cond_0

    const-string v2, "http://test.api1.mimikko.cn/"

    goto :goto_0

    :cond_0
    const-string v2, "https://api1.mimikko.cn/"

    .line 69
    :goto_0
    invoke-virtual {v1, v2}, Lretrofit2/Retrofit$Builder;->baseUrl(Ljava/lang/String;)Lretrofit2/Retrofit$Builder;

    move-result-object v1

    .line 70
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/mimikko/common/network/a;->cm(Landroid/content/Context;)Lokhttp3/z;

    move-result-object p0

    invoke-virtual {v1, p0}, Lretrofit2/Retrofit$Builder;->client(Lokhttp3/z;)Lretrofit2/Retrofit$Builder;

    move-result-object p0

    .line 71
    invoke-static {}, Lretrofit2/converter/gson/GsonConverterFactory;->create()Lretrofit2/converter/gson/GsonConverterFactory;

    move-result-object v1

    invoke-virtual {p0, v1}, Lretrofit2/Retrofit$Builder;->addConverterFactory(Lretrofit2/Converter$Factory;)Lretrofit2/Retrofit$Builder;

    move-result-object p0

    .line 72
    invoke-static {}, Lretrofit2/adapter/rxjava2/RxJava2CallAdapterFactory;->create()Lretrofit2/adapter/rxjava2/RxJava2CallAdapterFactory;

    move-result-object v1

    invoke-virtual {p0, v1}, Lretrofit2/Retrofit$Builder;->addCallAdapterFactory(Lretrofit2/CallAdapter$Factory;)Lretrofit2/Retrofit$Builder;

    move-result-object p0

    .line 73
    invoke-virtual {p0}, Lretrofit2/Retrofit$Builder;->build()Lretrofit2/Retrofit;

    move-result-object p0

    sput-object p0, Lcom/mimikko/common/network/a;->retrofit:Lretrofit2/Retrofit;

    .line 75
    :cond_1
    sget-object p0, Lcom/mimikko/common/network/a;->retrofit:Lretrofit2/Retrofit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    .line 66
    monitor-exit v0

    throw p0
.end method

.method private static cm(Landroid/content/Context;)Lokhttp3/z;
    .locals 6

    .line 85
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/mimikko/common/network/a;->sContext:Landroid/content/Context;

    .line 86
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "http"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 88
    new-instance v1, Lokhttp3/c;

    const-wide/32 v2, 0x6400000

    invoke-direct {v1, v0, v2, v3}, Lokhttp3/c;-><init>(Ljava/io/File;J)V

    .line 89
    new-instance v0, Lokhttp3/z$a;

    invoke-direct {v0}, Lokhttp3/z$a;-><init>()V

    .line 90
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0xf

    invoke-virtual {v0, v3, v4, v2}, Lokhttp3/z$a;->a(JLjava/util/concurrent/TimeUnit;)Lokhttp3/z$a;

    move-result-object v2

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 91
    invoke-virtual {v2, v3, v4, v5}, Lokhttp3/z$a;->b(JLjava/util/concurrent/TimeUnit;)Lokhttp3/z$a;

    move-result-object v2

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 92
    invoke-virtual {v2, v3, v4, v5}, Lokhttp3/z$a;->c(JLjava/util/concurrent/TimeUnit;)Lokhttp3/z$a;

    move-result-object v2

    const/4 v3, 0x1

    .line 93
    invoke-virtual {v2, v3}, Lokhttp3/z$a;->gI(Z)Lokhttp3/z$a;

    move-result-object v2

    .line 94
    invoke-virtual {v2, v1}, Lokhttp3/z$a;->a(Lokhttp3/c;)Lokhttp3/z$a;

    .line 95
    new-instance v1, Lcom/mimikko/common/network/a$a;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/mimikko/common/network/a$a;-><init>(Lcom/mimikko/common/network/a$1;)V

    invoke-virtual {v0, v1}, Lokhttp3/z$a;->a(Lokhttp3/w;)Lokhttp3/z$a;

    .line 96
    sget-boolean v1, Ldef/bgp;->cSU:Z

    if-eqz v1, :cond_0

    .line 97
    new-instance v1, Lcom/mimikko/common/network/a$d;

    invoke-direct {v1, v2}, Lcom/mimikko/common/network/a$d;-><init>(Lcom/mimikko/common/network/a$1;)V

    invoke-virtual {v0, v1}, Lokhttp3/z$a;->a(Lokhttp3/w;)Lokhttp3/z$a;

    .line 98
    new-instance v1, Lcom/mimikko/common/network/a$e;

    invoke-direct {v1, v2}, Lcom/mimikko/common/network/a$e;-><init>(Lcom/mimikko/common/network/a$1;)V

    invoke-virtual {v0, v1}, Lokhttp3/z$a;->b(Lokhttp3/w;)Lokhttp3/z$a;

    .line 100
    :cond_0
    new-instance v1, Lcom/mimikko/common/network/a$c;

    invoke-direct {v1, p0}, Lcom/mimikko/common/network/a$c;-><init>(Landroid/content/Context;)V

    .line 102
    invoke-virtual {v0, v1}, Lokhttp3/z$a;->b(Lokhttp3/w;)Lokhttp3/z$a;

    .line 103
    invoke-virtual {v0}, Lokhttp3/z$a;->aTx()Lokhttp3/z;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$2mx1v2H0ZjVbXsTa9yRnqVuagN8(Lio/reactivex/Observable;)Lio/reactivex/ObservableSource;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;)Lio/reactivex/ObservableSource;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$fTGIokgIshdkJg9luKssZ63CmW8(Lio/reactivex/Observable;)Lio/reactivex/ObservableSource;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/common/network/a;->b(Lio/reactivex/Observable;)Lio/reactivex/ObservableSource;

    move-result-object p0

    return-object p0
.end method
