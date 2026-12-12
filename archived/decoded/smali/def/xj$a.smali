.class public final Ldef/xj$a;
.super Ljava/lang/Object;
.source "HttpProxyCacheServer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/xj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field private static final aQl:J = 0x20000000L


# instance fields
.field private aPO:Ljava/io/File;

.field private aPP:Ldef/xz;

.field private aPQ:Ldef/xx;

.field private aPR:Ldef/yk;

.field private aPS:Ldef/yh;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 357
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 358
    invoke-static {p1}, Ldef/yl;->bp(Landroid/content/Context;)Ldef/yk;

    move-result-object v0

    iput-object v0, p0, Ldef/xj$a;->aPR:Ldef/yk;

    .line 359
    invoke-static {p1}, Ldef/xw;->bn(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Ldef/xj$a;->aPO:Ljava/io/File;

    .line 360
    new-instance p1, Ldef/ye;

    const-wide/32 v0, 0x20000000

    invoke-direct {p1, v0, v1}, Ldef/ye;-><init>(J)V

    iput-object p1, p0, Ldef/xj$a;->aPQ:Ldef/xx;

    .line 361
    new-instance p1, Ldef/yc;

    invoke-direct {p1}, Ldef/yc;-><init>()V

    iput-object p1, p0, Ldef/xj$a;->aPP:Ldef/xz;

    .line 362
    new-instance p1, Ldef/yg;

    invoke-direct {p1}, Ldef/yg;-><init>()V

    iput-object p1, p0, Ldef/xj$a;->aPS:Ldef/yh;

    return-void
.end method

.method private Gl()Ldef/xg;
    .locals 7

    .line 455
    new-instance v6, Ldef/xg;

    iget-object v1, p0, Ldef/xj$a;->aPO:Ljava/io/File;

    iget-object v2, p0, Ldef/xj$a;->aPP:Ldef/xz;

    iget-object v3, p0, Ldef/xj$a;->aPQ:Ldef/xx;

    iget-object v4, p0, Ldef/xj$a;->aPR:Ldef/yk;

    iget-object v5, p0, Ldef/xj$a;->aPS:Ldef/yh;

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Ldef/xg;-><init>(Ljava/io/File;Ldef/xz;Ldef/xx;Ldef/yk;Ldef/yh;)V

    return-object v6
.end method

.method static synthetic a(Ldef/xj$a;)Ldef/xg;
    .locals 0

    .line 347
    invoke-direct {p0}, Ldef/xj$a;->Gl()Ldef/xg;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public Gk()Ldef/xj;
    .locals 3

    .line 450
    invoke-direct {p0}, Ldef/xj$a;->Gl()Ldef/xg;

    move-result-object v0

    .line 451
    new-instance v1, Ldef/xj;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Ldef/xj;-><init>(Ldef/xg;Ldef/xj$1;)V

    return-object v1
.end method

.method public a(Ldef/xx;)Ldef/xj$a;
    .locals 0

    .line 429
    invoke-static {p1}, Ldef/xp;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/xx;

    iput-object p1, p0, Ldef/xj$a;->aPQ:Ldef/xx;

    return-object p0
.end method

.method public a(Ldef/xz;)Ldef/xj$a;
    .locals 0

    .line 389
    invoke-static {p1}, Ldef/xp;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/xz;

    iput-object p1, p0, Ldef/xj$a;->aPP:Ldef/xz;

    return-object p0
.end method

.method public a(Ldef/yh;)Ldef/xj$a;
    .locals 0

    .line 440
    invoke-static {p1}, Ldef/xp;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/yh;

    iput-object p1, p0, Ldef/xj$a;->aPS:Ldef/yh;

    return-object p0
.end method

.method public aQ(J)Ldef/xj$a;
    .locals 1

    .line 405
    new-instance v0, Ldef/ye;

    invoke-direct {v0, p1, p2}, Ldef/ye;-><init>(J)V

    iput-object v0, p0, Ldef/xj$a;->aPQ:Ldef/xx;

    return-object p0
.end method

.method public ez(I)Ldef/xj$a;
    .locals 1

    .line 418
    new-instance v0, Ldef/yd;

    invoke-direct {v0, p1}, Ldef/yd;-><init>(I)V

    iput-object v0, p0, Ldef/xj$a;->aPQ:Ldef/xx;

    return-object p0
.end method

.method public t(Ljava/io/File;)Ldef/xj$a;
    .locals 0

    .line 378
    invoke-static {p1}, Ldef/xp;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    iput-object p1, p0, Ldef/xj$a;->aPO:Ljava/io/File;

    return-object p0
.end method
