.class public Ldef/bup;
.super Ldef/buq;


# static fields
.field static a:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ldef/bup;->a:Ljava/util/HashMap;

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

    iput-object p1, p0, Ldef/bup;->c:Ljava/lang/String;

    return-void
.end method

.method static a()V
    .locals 1

    sget-object v0, Ldef/bup;->a:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method public static mN(Ljava/lang/String;)Ldef/bup;
    .locals 2

    sget-object v0, Ldef/bup;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/bup;

    if-nez v0, :cond_0

    new-instance v0, Ldef/bup;

    invoke-direct {v0, p0}, Ldef/bup;-><init>(Ljava/lang/String;)V

    sget-object v1, Ldef/bup;->a:Ljava/util/HashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method


# virtual methods
.method public aLE()Ldef/bup;
    .locals 1

    new-instance v0, Ldef/bup;

    invoke-direct {v0}, Ldef/bup;-><init>()V

    return-object v0
.end method
