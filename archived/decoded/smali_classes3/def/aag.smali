.class public final Ldef/aag;
.super Ljava/lang/Object;
.source "MapFactories.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/aag$a;,
        Ldef/aag$b;
    }
.end annotation


# static fields
.field private static volatile aZQ:Ldef/aag$b;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 64
    new-instance v0, Ldef/aag$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/aag$a;-><init>(Ldef/aag$1;)V

    sput-object v0, Ldef/aag;->aZQ:Ldef/aag$b;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Jv()Ldef/aag$b;
    .locals 1

    .line 53
    sget-object v0, Ldef/aag;->aZQ:Ldef/aag$b;

    return-object v0
.end method

.method static a(Ldef/aag$b;)V
    .locals 0

    .line 49
    sput-object p0, Ldef/aag;->aZQ:Ldef/aag$b;

    return-void
.end method
