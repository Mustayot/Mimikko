.class final Ldef/amw$a;
.super Ljava/lang/Object;
.source "FileDownloadList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/amw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation


# static fields
.field private static final bvI:Ldef/amw;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 34
    new-instance v0, Ldef/amw;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/amw;-><init>(Ldef/amw$1;)V

    sput-object v0, Ldef/amw$a;->bvI:Ldef/amw;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic SC()Ldef/amw;
    .locals 1

    .line 33
    sget-object v0, Ldef/amw$a;->bvI:Ldef/amw;

    return-object v0
.end method
