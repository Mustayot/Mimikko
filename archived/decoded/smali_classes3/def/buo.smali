.class public Ldef/buo;
.super Ldef/buq;


# static fields
.field static b:Ljava/util/HashMap;

.field static dMB:Ldef/buo;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldef/buo;->b:Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ldef/buq;-><init>()V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ldef/buq;-><init>()V

    iput-object p1, p0, Ldef/buo;->c:Ljava/lang/String;

    return-void
.end method

.method static a()V
    .locals 1

    sget-object v0, Ldef/buo;->b:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    const/4 v0, 0x0

    sput-object v0, Ldef/buo;->dMB:Ldef/buo;

    return-void
.end method

.method public static aLC()Ldef/buo;
    .locals 1

    sget-object v0, Ldef/buo;->dMB:Ldef/buo;

    if-nez v0, :cond_0

    const-string v0, "DST_BASE"

    invoke-static {v0}, Ldef/buo;->mM(Ljava/lang/String;)Ldef/buo;

    move-result-object v0

    sput-object v0, Ldef/buo;->dMB:Ldef/buo;

    :cond_0
    sget-object v0, Ldef/buo;->dMB:Ldef/buo;

    return-object v0
.end method

.method public static mM(Ljava/lang/String;)Ldef/buo;
    .locals 2

    sget-object v0, Ldef/buo;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/buo;

    if-nez v0, :cond_0

    new-instance v0, Ldef/buo;

    invoke-direct {v0, p0}, Ldef/buo;-><init>(Ljava/lang/String;)V

    sget-object v1, Ldef/buo;->b:Ljava/util/HashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method


# virtual methods
.method public aLD()Ldef/buo;
    .locals 1

    new-instance v0, Ldef/buo;

    invoke-direct {v0}, Ldef/buo;-><init>()V

    return-object v0
.end method
