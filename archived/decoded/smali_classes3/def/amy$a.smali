.class final Ldef/amy$a;
.super Ljava/lang/Object;
.source "FileDownloadMessageStation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/amy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation


# static fields
.field private static final bvV:Ldef/amy;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 42
    new-instance v0, Ldef/amy;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/amy;-><init>(Ldef/amy$1;)V

    sput-object v0, Ldef/amy$a;->bvV:Ldef/amy;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic SF()Ldef/amy;
    .locals 1

    .line 41
    sget-object v0, Ldef/amy$a;->bvV:Ldef/amy;

    return-object v0
.end method
