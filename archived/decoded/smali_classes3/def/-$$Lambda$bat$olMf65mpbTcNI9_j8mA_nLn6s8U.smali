.class public final synthetic Ldef/-$$Lambda$bat$olMf65mpbTcNI9_j8mA_nLn6s8U;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Ldef/bat;

.field private final synthetic f$1:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Ldef/bat;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bat$olMf65mpbTcNI9_j8mA_nLn6s8U;->f$0:Ldef/bat;

    iput-object p2, p0, Ldef/-$$Lambda$bat$olMf65mpbTcNI9_j8mA_nLn6s8U;->f$1:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Ldef/-$$Lambda$bat$olMf65mpbTcNI9_j8mA_nLn6s8U;->f$0:Ldef/bat;

    iget-object v1, p0, Ldef/-$$Lambda$bat$olMf65mpbTcNI9_j8mA_nLn6s8U;->f$1:Landroid/content/Context;

    check-cast p1, Ljava/lang/Integer;

    invoke-static {v0, v1, p1}, Ldef/bat;->lambda$olMf65mpbTcNI9_j8mA_nLn6s8U(Ldef/bat;Landroid/content/Context;Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
