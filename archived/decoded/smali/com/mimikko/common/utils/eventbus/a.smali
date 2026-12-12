.class public Lcom/mimikko/common/utils/eventbus/a;
.super Ljava/lang/Object;
.source "RxBus.java"


# static fields
.field protected static volatile bMo:Lcom/mimikko/common/utils/eventbus/a; = null

.field public static final bMp:I = -0x3e8

.field public static final bMq:I = -0x3f2

.field public static final bMr:I = -0x3fc

.field public static final bMs:I = -0x406

.field public static final bMt:I = -0x442

.field protected static bMu:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected final bMv:Lio/reactivex/subjects/Subject;

.field protected bMw:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Lio/reactivex/disposables/CompositeDisposable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 54
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/mimikko/common/utils/eventbus/a;->bMu:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mimikko/common/utils/eventbus/a;->bMw:Ljava/util/Map;

    .line 66
    invoke-static {}, Lio/reactivex/subjects/PublishSubject;->create()Lio/reactivex/subjects/PublishSubject;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/subjects/PublishSubject;->toSerialized()Lio/reactivex/subjects/Subject;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/common/utils/eventbus/a;->bMv:Lio/reactivex/subjects/Subject;

    return-void
.end method

.method public static XT()Lcom/mimikko/common/utils/eventbus/a;
    .locals 2

    .line 37
    sget-object v0, Lcom/mimikko/common/utils/eventbus/a;->bMo:Lcom/mimikko/common/utils/eventbus/a;

    if-nez v0, :cond_1

    .line 38
    const-class v0, Lcom/mimikko/common/utils/eventbus/a;

    monitor-enter v0

    .line 39
    :try_start_0
    sget-object v1, Lcom/mimikko/common/utils/eventbus/a;->bMo:Lcom/mimikko/common/utils/eventbus/a;

    if-nez v1, :cond_0

    .line 40
    new-instance v1, Lcom/mimikko/common/utils/eventbus/a;

    invoke-direct {v1}, Lcom/mimikko/common/utils/eventbus/a;-><init>()V

    sput-object v1, Lcom/mimikko/common/utils/eventbus/a;->bMo:Lcom/mimikko/common/utils/eventbus/a;

    .line 42
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 44
    :cond_1
    :goto_0
    sget-object v0, Lcom/mimikko/common/utils/eventbus/a;->bMo:Lcom/mimikko/common/utils/eventbus/a;

    return-object v0
.end method


# virtual methods
.method public X(Ljava/lang/Class;)Lio/reactivex/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lio/reactivex/Observable<",
            "TT;>;"
        }
    .end annotation

    const/16 v0, -0x3e8

    .line 90
    invoke-virtual {p0, v0, p1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public XU()Lio/reactivex/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 85
    const-class v0, Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lcom/mimikko/common/utils/eventbus/a;->X(Ljava/lang/Class;)Lio/reactivex/Observable;

    move-result-object v0

    return-object v0
.end method

.method protected a(Ljava/lang/Object;Lio/reactivex/disposables/Disposable;)V
    .locals 1

    .line 237
    iget-object v0, p0, Lcom/mimikko/common/utils/eventbus/a;->bMw:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/reactivex/disposables/CompositeDisposable;

    if-nez v0, :cond_0

    .line 239
    new-instance v0, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    .line 241
    :cond_0
    invoke-virtual {v0, p2}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 242
    iget-object p2, p0, Lcom/mimikko/common/utils/eventbus/a;->bMw:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method protected a(Ljava/lang/reflect/Method;Ljava/lang/Object;)V
    .locals 4

    .line 197
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    .line 199
    const-class v1, Ljava/lang/Object;

    .line 200
    array-length v2, v0

    const/4 v3, 0x1

    if-le v2, v3, :cond_0

    const/4 v1, 0x0

    .line 201
    aget-object v1, v0, v1

    .line 204
    :cond_0
    const-class v0, Lcom/mimikko/common/utils/eventbus/b;

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/utils/eventbus/b;

    .line 208
    invoke-interface {v0}, Lcom/mimikko/common/utils/eventbus/b;->XV()I

    move-result v2

    .line 206
    invoke-virtual {p0, v2, v1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Class;)Lio/reactivex/Observable;

    move-result-object v1

    .line 210
    invoke-interface {v0}, Lcom/mimikko/common/utils/eventbus/b;->XW()Lcom/mimikko/common/utils/eventbus/EventThread;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/common/utils/eventbus/EventThread;->getScheduler(Lcom/mimikko/common/utils/eventbus/EventThread;)Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {v1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/common/utils/eventbus/a$4;

    invoke-direct {v1, p0, p1, p2}, Lcom/mimikko/common/utils/eventbus/a$4;-><init>(Lcom/mimikko/common/utils/eventbus/a;Ljava/lang/reflect/Method;Ljava/lang/Object;)V

    new-instance p1, Lcom/mimikko/common/utils/eventbus/a$5;

    invoke-direct {p1, p0}, Lcom/mimikko/common/utils/eventbus/a$5;-><init>(Lcom/mimikko/common/utils/eventbus/a;)V

    .line 211
    invoke-virtual {v0, v1, p1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    move-result-object p1

    .line 227
    invoke-virtual {p0, p2, p1}, Lcom/mimikko/common/utils/eventbus/a;->a(Ljava/lang/Object;Lio/reactivex/disposables/Disposable;)V

    return-void
.end method

.method public an(Ljava/lang/Object;)V
    .locals 1
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/16 v0, -0x3e8

    .line 70
    invoke-virtual {p0, v0, p1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    return-void
.end method

.method public ao(Ljava/lang/Object;)V
    .locals 2
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 120
    invoke-static {p1}, Lio/reactivex/Flowable;->just(Ljava/lang/Object;)Lio/reactivex/Flowable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/common/utils/eventbus/a$10;

    invoke-direct {v1, p0}, Lcom/mimikko/common/utils/eventbus/a$10;-><init>(Lcom/mimikko/common/utils/eventbus/a;)V

    .line 121
    invoke-virtual {v0, v1}, Lio/reactivex/Flowable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Flowable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/common/utils/eventbus/a$9;

    invoke-direct {v1, p0}, Lcom/mimikko/common/utils/eventbus/a$9;-><init>(Lcom/mimikko/common/utils/eventbus/a;)V

    .line 127
    invoke-virtual {v0, v1}, Lio/reactivex/Flowable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Flowable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/common/utils/eventbus/a$7;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/common/utils/eventbus/a$7;-><init>(Lcom/mimikko/common/utils/eventbus/a;Ljava/lang/Object;)V

    new-instance p1, Lcom/mimikko/common/utils/eventbus/a$8;

    invoke-direct {p1, p0}, Lcom/mimikko/common/utils/eventbus/a$8;-><init>(Lcom/mimikko/common/utils/eventbus/a;)V

    .line 133
    invoke-virtual {v0, v1, p1}, Lio/reactivex/Flowable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method public ap(Ljava/lang/Object;)V
    .locals 2
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 153
    invoke-static {p1}, Lio/reactivex/Flowable;->just(Ljava/lang/Object;)Lio/reactivex/Flowable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/common/utils/eventbus/a$3;

    invoke-direct {v1, p0}, Lcom/mimikko/common/utils/eventbus/a$3;-><init>(Lcom/mimikko/common/utils/eventbus/a;)V

    .line 154
    invoke-virtual {v0, v1}, Lio/reactivex/Flowable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Flowable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/common/utils/eventbus/a$2;

    invoke-direct {v1, p0}, Lcom/mimikko/common/utils/eventbus/a$2;-><init>(Lcom/mimikko/common/utils/eventbus/a;)V

    .line 160
    invoke-virtual {v0, v1}, Lio/reactivex/Flowable;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Flowable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/common/utils/eventbus/a$13;

    invoke-direct {v1, p0}, Lcom/mimikko/common/utils/eventbus/a$13;-><init>(Lcom/mimikko/common/utils/eventbus/a;)V

    .line 166
    invoke-virtual {v0, v1}, Lio/reactivex/Flowable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Flowable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/common/utils/eventbus/a$12;

    invoke-direct {v1, p0}, Lcom/mimikko/common/utils/eventbus/a$12;-><init>(Lcom/mimikko/common/utils/eventbus/a;)V

    .line 173
    invoke-virtual {v0, v1}, Lio/reactivex/Flowable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Flowable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/common/utils/eventbus/a$11;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/common/utils/eventbus/a$11;-><init>(Lcom/mimikko/common/utils/eventbus/a;Ljava/lang/Object;)V

    .line 179
    invoke-virtual {v0, v1}, Lio/reactivex/Flowable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method public aq(Ljava/lang/Object;)V
    .locals 3

    if-eqz p1, :cond_0

    .line 277
    iget-object v0, p0, Lcom/mimikko/common/utils/eventbus/a;->bMw:Ljava/util/Map;

    .line 278
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/reactivex/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    .line 279
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RxBus unRegister start subscriber "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", compose"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/common/utils/eventbus/a;->bMw:Ljava/util/Map;

    .line 280
    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 279
    invoke-static {v1}, Ldef/bjm;->d(Ljava/lang/String;)V

    .line 281
    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->dispose()V

    .line 282
    iget-object v0, p0, Lcom/mimikko/common/utils/eventbus/a;->bMw:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public h(ILjava/lang/Class;)Lio/reactivex/Observable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lio/reactivex/Observable;"
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lcom/mimikko/common/utils/eventbus/a;->bMv:Lio/reactivex/subjects/Subject;

    const-class v1, Ldef/ate;

    invoke-virtual {v0, v1}, Lio/reactivex/subjects/Subject;->ofType(Ljava/lang/Class;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/common/utils/eventbus/a$6;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/common/utils/eventbus/a$6;-><init>(Lcom/mimikko/common/utils/eventbus/a;I)V

    .line 101
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/common/utils/eventbus/a$1;

    invoke-direct {v0, p0}, Lcom/mimikko/common/utils/eventbus/a$1;-><init>(Lcom/mimikko/common/utils/eventbus/a;)V

    .line 107
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    .line 113
    invoke-virtual {p1, p2}, Lio/reactivex/Observable;->cast(Ljava/lang/Class;)Lio/reactivex/Observable;

    move-result-object p1

    return-object p1
.end method

.method public h(ILjava/lang/Object;)V
    .locals 2
    .param p1    # I
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 81
    iget-object v0, p0, Lcom/mimikko/common/utils/eventbus/a;->bMv:Lio/reactivex/subjects/Subject;

    new-instance v1, Ldef/ate;

    invoke-direct {v1, p1, p2}, Ldef/ate;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lio/reactivex/subjects/Subject;->onNext(Ljava/lang/Object;)V

    return-void
.end method
