.class Ldef/byz$a;
.super Ljava/lang/Object;
.source "CallableReference.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/byz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation

.annotation build Lkotlin/ad;
    aMJ = "1.2"
.end annotation


# static fields
.field private static final dPs:Ldef/byz$a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 51
    new-instance v0, Ldef/byz$a;

    invoke-direct {v0}, Ldef/byz$a;-><init>()V

    sput-object v0, Ldef/byz$a;->dPs:Ldef/byz$a;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ldef/byz$a;
    .locals 1

    .line 50
    sget-object v0, Ldef/byz$a;->dPs:Ldef/byz$a;

    return-object v0
.end method

.method private readResolve()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/ObjectStreamException;
        }
    .end annotation

    .line 54
    sget-object v0, Ldef/byz$a;->dPs:Ldef/byz$a;

    return-object v0
.end method
