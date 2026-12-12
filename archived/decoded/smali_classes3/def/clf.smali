.class public Ldef/clf;
.super Ljava/lang/Object;
.source "StaticMDCBinder.java"


# static fields
.field public static final egc:Ldef/clf;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    new-instance v0, Ldef/clf;

    invoke-direct {v0}, Ldef/clf;-><init>()V

    sput-object v0, Ldef/clf;->egc:Ldef/clf;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final baU()Ldef/clf;
    .locals 1

    .line 53
    sget-object v0, Ldef/clf;->egc:Ldef/clf;

    return-object v0
.end method


# virtual methods
.method public baV()Ldef/clj;
    .locals 1

    .line 61
    new-instance v0, Ldef/ckx;

    invoke-direct {v0}, Ldef/ckx;-><init>()V

    return-object v0
.end method

.method public baW()Ljava/lang/String;
    .locals 1

    .line 65
    const-class v0, Ldef/ckx;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
