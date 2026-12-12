.class Ldef/ams$a;
.super Ljava/lang/Object;
.source "FileDownloadEventPool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final bvy:Ldef/ams;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 27
    new-instance v0, Ldef/ams;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/ams;-><init>(Ldef/ams$1;)V

    sput-object v0, Ldef/ams$a;->bvy:Ldef/ams;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic Sz()Ldef/ams;
    .locals 1

    .line 26
    sget-object v0, Ldef/ams$a;->bvy:Ldef/ams;

    return-object v0
.end method
