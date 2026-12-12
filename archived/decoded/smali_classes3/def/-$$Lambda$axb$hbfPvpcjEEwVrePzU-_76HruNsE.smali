.class public final synthetic Ldef/-$$Lambda$axb$hbfPvpcjEEwVrePzU-_76HruNsE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/jr;


# static fields
.field public static final synthetic INSTANCE:Ldef/-$$Lambda$axb$hbfPvpcjEEwVrePzU-_76HruNsE;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Ldef/-$$Lambda$axb$hbfPvpcjEEwVrePzU-_76HruNsE;

    invoke-direct {v0}, Ldef/-$$Lambda$axb$hbfPvpcjEEwVrePzU-_76HruNsE;-><init>()V

    sput-object v0, Ldef/-$$Lambda$axb$hbfPvpcjEEwVrePzU-_76HruNsE;->INSTANCE:Ldef/-$$Lambda$axb$hbfPvpcjEEwVrePzU-_76HruNsE;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 0

    check-cast p1, Landroid/net/wifi/WifiConfiguration;

    invoke-static {p1}, Ldef/axb;->lambda$hbfPvpcjEEwVrePzU-_76HruNsE(Landroid/net/wifi/WifiConfiguration;)Z

    move-result p1

    return p1
.end method
