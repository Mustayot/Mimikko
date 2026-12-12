.class Ldef/atr$a;
.super Ljava/lang/Object;
.source "MRouter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/atr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static bKp:Ldef/atr;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 36
    new-instance v0, Ldef/atr;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/atr;-><init>(Ldef/atr$1;)V

    sput-object v0, Ldef/atr$a;->bKp:Ldef/atr;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic XM()Ldef/atr;
    .locals 1

    .line 35
    sget-object v0, Ldef/atr$a;->bKp:Ldef/atr;

    return-object v0
.end method
