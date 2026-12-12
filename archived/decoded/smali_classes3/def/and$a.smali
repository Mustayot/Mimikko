.class final Ldef/and$a;
.super Ljava/lang/Object;
.source "FileDownloadServiceProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/and;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation


# static fields
.field private static final bwn:Ldef/and;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 39
    new-instance v0, Ldef/and;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/and;-><init>(Ldef/and$1;)V

    sput-object v0, Ldef/and$a;->bwn:Ldef/and;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic SV()Ldef/and;
    .locals 1

    .line 38
    sget-object v0, Ldef/and$a;->bwn:Ldef/and;

    return-object v0
.end method
