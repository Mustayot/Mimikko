.class public Lcom/mimikko/user/UserAppLife;
.super Lcom/mimikko/common/AppBaseLife;
.source "UserAppLife.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/mimikko/common/AppBaseLife;-><init>()V

    return-void
.end method

.method private static synthetic dx(Landroid/content/Context;)V
    .locals 3

    .line 20
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/user/center"

    .line 21
    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "which_tab"

    const-string v2, "task"

    .line 22
    invoke-virtual {v0, v1, v2}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object v0

    .line 23
    invoke-virtual {v0, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic lambda$YonJ4O4-8GA-TMGH9rcLVwzaGh8(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/user/UserAppLife;->dx(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 2

    .line 17
    invoke-super {p0}, Lcom/mimikko/common/AppBaseLife;->onCreate()V

    .line 18
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/-$$Lambda$UserAppLife$YonJ4O4-8GA-TMGH9rcLVwzaGh8;->INSTANCE:Lcom/mimikko/user/-$$Lambda$UserAppLife$YonJ4O4-8GA-TMGH9rcLVwzaGh8;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/e;)V

    return-void
.end method
