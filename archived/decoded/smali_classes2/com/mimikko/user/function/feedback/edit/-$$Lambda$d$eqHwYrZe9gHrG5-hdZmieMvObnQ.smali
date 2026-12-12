.class public final synthetic Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$eqHwYrZe9gHrG5-hdZmieMvObnQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$eqHwYrZe9gHrG5-hdZmieMvObnQ;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$eqHwYrZe9gHrG5-hdZmieMvObnQ;

    invoke-direct {v0}, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$eqHwYrZe9gHrG5-hdZmieMvObnQ;-><init>()V

    sput-object v0, Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$eqHwYrZe9gHrG5-hdZmieMvObnQ;->INSTANCE:Lcom/mimikko/user/function/feedback/edit/-$$Lambda$d$eqHwYrZe9gHrG5-hdZmieMvObnQ;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {p1}, Lcom/mimikko/user/function/feedback/edit/d;->lambda$eqHwYrZe9gHrG5-hdZmieMvObnQ(Ljava/util/concurrent/CopyOnWriteArrayList;)Ljava/lang/Iterable;

    move-result-object p1

    return-object p1
.end method
