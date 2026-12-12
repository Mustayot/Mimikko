.class public Lcom/mimikko/common/App;
.super Lcom/mimikko/mimikkoui/toolkit/applife/AppLifeApplication;
.source "App.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "App"

.field private static bHt:Lcom/mimikko/common/App;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLifeApplication;-><init>()V

    return-void
.end method

.method public static WY()Lcom/mimikko/common/App;
    .locals 1

    .line 20
    sget-object v0, Lcom/mimikko/common/App;->bHt:Lcom/mimikko/common/App;

    return-object v0
.end method


# virtual methods
.method public onCreate()V
    .locals 1

    const-string v0, "App#onCreate"

    .line 25
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 26
    sput-object p0, Lcom/mimikko/common/App;->bHt:Lcom/mimikko/common/App;

    .line 27
    invoke-super {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLifeApplication;->onCreate()V

    .line 28
    invoke-static {}, Ldef/bjl;->avl()Ldef/bjl;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/common/App;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 29
    invoke-static {}, Ldef/bjl;->avl()Ldef/bjl;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/common/network/ErrorCode;->a(Lcom/mimikko/common/network/ErrorCode$a;)V

    const-string v0, "App#onCreate"

    .line 30
    invoke-static {v0}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-void
.end method

.method public onTerminate()V
    .locals 1

    .line 35
    invoke-static {}, Ldef/bjl;->avl()Ldef/bjl;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bjl;->avm()V

    .line 36
    invoke-static {}, Lcom/mimikko/common/network/ErrorCode;->XJ()V

    .line 37
    invoke-static {}, Ldef/bjl;->avl()Ldef/bjl;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mimikko/common/App;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 38
    invoke-super {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLifeApplication;->onTerminate()V

    return-void
.end method
