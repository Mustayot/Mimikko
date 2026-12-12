.class final Ldef/bns;
.super Ljava/lang/Object;
.source "Functions.java"


# static fields
.field static final dAe:Lio/reactivex/functions/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/functions/Function<",
            "Ljava/lang/Throwable;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field static final dAf:Lio/reactivex/functions/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/functions/Predicate<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field static final dAg:Lio/reactivex/functions/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/functions/Function<",
            "Ljava/lang/Object;",
            "Lio/reactivex/Completable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    new-instance v0, Ldef/bns$1;

    invoke-direct {v0}, Ldef/bns$1;-><init>()V

    sput-object v0, Ldef/bns;->dAe:Lio/reactivex/functions/Function;

    .line 38
    new-instance v0, Ldef/bns$2;

    invoke-direct {v0}, Ldef/bns$2;-><init>()V

    sput-object v0, Ldef/bns;->dAf:Lio/reactivex/functions/Predicate;

    .line 45
    new-instance v0, Ldef/bns$3;

    invoke-direct {v0}, Ldef/bns$3;-><init>()V

    sput-object v0, Ldef/bns;->dAg:Lio/reactivex/functions/Function;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "No instances!"

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method
