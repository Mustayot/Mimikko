.class final Ldef/anh$a;
.super Ljava/lang/Object;
.source "FileDownloader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/anh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation


# static fields
.field private static final bwC:Ldef/anh;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 130
    new-instance v0, Ldef/anh;

    invoke-direct {v0}, Ldef/anh;-><init>()V

    sput-object v0, Ldef/anh$a;->bwC:Ldef/anh;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic Tp()Ldef/anh;
    .locals 1

    .line 129
    sget-object v0, Ldef/anh$a;->bwC:Ldef/anh;

    return-object v0
.end method
