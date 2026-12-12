.class public final synthetic Ldef/-$$Lambda$awi$OlGNkwiH3b9Ydx10kZ5QNDmOoPo;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Ldef/-$$Lambda$awi$OlGNkwiH3b9Ydx10kZ5QNDmOoPo;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Ldef/-$$Lambda$awi$OlGNkwiH3b9Ydx10kZ5QNDmOoPo;

    invoke-direct {v0}, Ldef/-$$Lambda$awi$OlGNkwiH3b9Ydx10kZ5QNDmOoPo;-><init>()V

    sput-object v0, Ldef/-$$Lambda$awi$OlGNkwiH3b9Ydx10kZ5QNDmOoPo;->INSTANCE:Ldef/-$$Lambda$awi$OlGNkwiH3b9Ydx10kZ5QNDmOoPo;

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

    check-cast p1, Landroid/view/View;

    invoke-static {p1}, Ldef/awi;->lambda$OlGNkwiH3b9Ydx10kZ5QNDmOoPo(Landroid/view/View;)Lio/reactivex/ObservableSource;

    move-result-object p1

    return-object p1
.end method
