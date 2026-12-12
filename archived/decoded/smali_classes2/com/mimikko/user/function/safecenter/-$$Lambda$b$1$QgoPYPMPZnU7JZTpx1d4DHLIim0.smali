.class public final synthetic Lcom/mimikko/user/function/safecenter/-$$Lambda$b$1$QgoPYPMPZnU7JZTpx1d4DHLIim0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lcom/mimikko/user/function/safecenter/-$$Lambda$b$1$QgoPYPMPZnU7JZTpx1d4DHLIim0;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/mimikko/user/function/safecenter/-$$Lambda$b$1$QgoPYPMPZnU7JZTpx1d4DHLIim0;

    invoke-direct {v0}, Lcom/mimikko/user/function/safecenter/-$$Lambda$b$1$QgoPYPMPZnU7JZTpx1d4DHLIim0;-><init>()V

    sput-object v0, Lcom/mimikko/user/function/safecenter/-$$Lambda$b$1$QgoPYPMPZnU7JZTpx1d4DHLIim0;->INSTANCE:Lcom/mimikko/user/function/safecenter/-$$Lambda$b$1$QgoPYPMPZnU7JZTpx1d4DHLIim0;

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

    check-cast p1, Lcom/mimikko/user/beans/models/UserEntity;

    invoke-static {p1}, Lcom/mimikko/user/function/safecenter/b$1;->lambda$QgoPYPMPZnU7JZTpx1d4DHLIim0(Lcom/mimikko/user/beans/models/UserEntity;)Lio/reactivex/ObservableSource;

    move-result-object p1

    return-object p1
.end method
