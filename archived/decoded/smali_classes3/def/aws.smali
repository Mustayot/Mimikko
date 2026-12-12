.class public Ldef/aws;
.super Ljava/lang/Object;
.source "LauncherInitMaster.java"


# static fields
.field private static volatile bZb:Ldef/aws;


# instance fields
.field private bZc:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private bZd:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Lcom/mimikko/common/config/enums/Career;",
            ">;"
        }
    .end annotation
.end field

.field private bZe:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private bZf:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private bZg:Ldef/yw;

.field private mContext:Landroid/content/Context;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Ldef/aws;->mContext:Landroid/content/Context;

    .line 46
    invoke-static {p1}, Ldef/bjo;->gH(Landroid/content/Context;)Ldef/yw;

    move-result-object p1

    iput-object p1, p0, Ldef/aws;->bZg:Ldef/yw;

    .line 47
    iget-object p1, p0, Ldef/aws;->bZg:Ldef/yw;

    invoke-direct {p0, p1}, Ldef/aws;->a(Ldef/yw;)V

    return-void
.end method

.method private a(Ldef/yw;)V
    .locals 4

    const-string v0, "key_launcher_name"

    .line 52
    iget-object v1, p0, Ldef/aws;->mContext:Landroid/content/Context;

    sget v2, Ldef/awf$m;->text_luancher_name:I

    .line 53
    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 52
    invoke-virtual {p1, v0, v1}, Ldef/yw;->B(Ljava/lang/String;Ljava/lang/String;)Ldef/yt;

    move-result-object v0

    iput-object v0, p0, Ldef/aws;->bZc:Ldef/yt;

    const-string v0, "key_career"

    .line 55
    sget-object v1, Lcom/mimikko/common/config/enums/Career;->STUDENT:Lcom/mimikko/common/config/enums/Career;

    const-class v2, Lcom/mimikko/common/config/enums/Career;

    invoke-virtual {p1, v0, v1, v2}, Ldef/yw;->a(Ljava/lang/String;Ljava/lang/Enum;Ljava/lang/Class;)Ldef/yt;

    move-result-object v0

    iput-object v0, p0, Ldef/aws;->bZd:Ldef/yt;

    const-string v0, "key_birthday"

    .line 57
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    iget-object v2, p0, Ldef/aws;->mContext:Landroid/content/Context;

    sget v3, Ldef/awf$m;->dateformat_date_with_year_zh:I

    .line 58
    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgs;->a(Ljava/util/Date;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 57
    invoke-virtual {p1, v0, v1}, Ldef/yw;->B(Ljava/lang/String;Ljava/lang/String;)Ldef/yt;

    move-result-object v0

    iput-object v0, p0, Ldef/aws;->bZe:Ldef/yt;

    const-string v0, "key_inited"

    const/4 v1, 0x0

    .line 60
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ldef/yw;->a(Ljava/lang/String;Ljava/lang/Boolean;)Ldef/yt;

    move-result-object p1

    iput-object p1, p0, Ldef/aws;->bZf:Ldef/yt;

    return-void
.end method

.method public static adz()Ldef/aws;
    .locals 3

    .line 34
    sget-object v0, Ldef/aws;->bZb:Ldef/aws;

    if-nez v0, :cond_1

    .line 35
    const-class v0, Ldef/aws;

    monitor-enter v0

    .line 36
    :try_start_0
    sget-object v1, Ldef/aws;->bZb:Ldef/aws;

    if-nez v1, :cond_0

    .line 37
    new-instance v1, Ldef/aws;

    invoke-static {}, Lcom/mimikko/common/App;->WY()Lcom/mimikko/common/App;

    move-result-object v2

    invoke-direct {v1, v2}, Ldef/aws;-><init>(Landroid/content/Context;)V

    sput-object v1, Ldef/aws;->bZb:Ldef/aws;

    .line 39
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 41
    :cond_1
    :goto_0
    sget-object v0, Ldef/aws;->bZb:Ldef/aws;

    return-object v0
.end method


# virtual methods
.method public adA()Ljava/lang/String;
    .locals 2

    .line 84
    iget-object v0, p0, Ldef/aws;->bZd:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/common/config/enums/Career;

    iget-object v1, p0, Ldef/aws;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/common/config/enums/Career;->getText(Landroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public adB()Ljava/lang/Boolean;
    .locals 1

    .line 96
    iget-object v0, p0, Ldef/aws;->bZf:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public adw()Ljava/lang/String;
    .locals 1

    .line 68
    iget-object v0, p0, Ldef/aws;->bZc:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public b(Lcom/mimikko/common/config/enums/Career;)V
    .locals 1

    .line 88
    iget-object v0, p0, Ldef/aws;->bZd:Ldef/yt;

    invoke-interface {v0, p1}, Ldef/yt;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public dc(Z)V
    .locals 1

    .line 100
    iget-object v0, p0, Ldef/aws;->bZf:Ldef/yt;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Ldef/yt;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public e(Ljava/util/Date;)V
    .locals 3

    .line 76
    iget-object v0, p0, Ldef/aws;->bZe:Ldef/yt;

    iget-object v1, p0, Ldef/aws;->mContext:Landroid/content/Context;

    sget v2, Ldef/awf$m;->dateformat_date_with_year_zh:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ldef/bgs;->a(Ljava/util/Date;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ldef/yt;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public fD(Ljava/lang/String;)V
    .locals 1

    .line 64
    iget-object v0, p0, Ldef/aws;->bZc:Ldef/yt;

    invoke-interface {v0, p1}, Ldef/yt;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public fE(Ljava/lang/String;)V
    .locals 1

    .line 92
    iget-object v0, p0, Ldef/aws;->bZd:Ldef/yt;

    invoke-static {p1}, Lcom/mimikko/common/config/enums/Career;->valueOf(Ljava/lang/String;)Lcom/mimikko/common/config/enums/Career;

    move-result-object p1

    invoke-interface {v0, p1}, Ldef/yt;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public getBirthday()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Ldef/aws;->bZe:Ldef/yt;

    invoke-interface {v0}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public setBirthday(Ljava/lang/String;)V
    .locals 1

    .line 80
    iget-object v0, p0, Ldef/aws;->bZe:Ldef/yt;

    invoke-interface {v0, p1}, Ldef/yt;->set(Ljava/lang/Object;)V

    return-void
.end method
