.class public Ldef/cle;
.super Ljava/lang/Object;
.source "StaticLoggerBinder.java"

# interfaces
.implements Ldef/cli;


# static fields
.field private static final efY:Ldef/cle;

.field public static efZ:Ljava/lang/String;

.field private static final ega:Ljava/lang/String;


# instance fields
.field private final egb:Ldef/cki;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    new-instance v0, Ldef/cle;

    invoke-direct {v0}, Ldef/cle;-><init>()V

    sput-object v0, Ldef/cle;->efY:Ldef/cle;

    const-string v0, "1.6.99"

    .line 59
    sput-object v0, Ldef/cle;->efZ:Ljava/lang/String;

    .line 61
    const-class v0, Ldef/cld;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/cle;->ega:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    new-instance v0, Ldef/cld;

    invoke-direct {v0}, Ldef/cld;-><init>()V

    iput-object v0, p0, Ldef/cle;->egb:Ldef/cki;

    return-void
.end method

.method public static baR()Ldef/cle;
    .locals 1

    .line 51
    sget-object v0, Ldef/cle;->efY:Ldef/cle;

    return-object v0
.end method


# virtual methods
.method public baS()Ldef/cki;
    .locals 1

    .line 74
    iget-object v0, p0, Ldef/cle;->egb:Ldef/cki;

    return-object v0
.end method

.method public baT()Ljava/lang/String;
    .locals 1

    .line 78
    sget-object v0, Ldef/cle;->ega:Ljava/lang/String;

    return-object v0
.end method
