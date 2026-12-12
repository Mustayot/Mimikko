.class final Ldef/aof$a;
.super Ljava/lang/Object;
.source "CustomComponentHolder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/aof;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation


# static fields
.field private static final bxW:Ldef/aof;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    new-instance v0, Ldef/aof;

    invoke-direct {v0}, Ldef/aof;-><init>()V

    sput-object v0, Ldef/aof$a;->bxW:Ldef/aof;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic TY()Ldef/aof;
    .locals 1

    .line 47
    sget-object v0, Ldef/aof$a;->bxW:Ldef/aof;

    return-object v0
.end method
