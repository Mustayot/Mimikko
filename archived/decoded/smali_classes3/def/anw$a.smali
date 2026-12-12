.class public Ldef/anw$a;
.super Ljava/lang/Object;
.source "FileDownloadUrlConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/anw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private bxb:Ljava/net/Proxy;

.field private bxc:Ljava/lang/Integer;

.field private bxd:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Ldef/anw$a;)Ljava/net/Proxy;
    .locals 0

    .line 151
    iget-object p0, p0, Ldef/anw$a;->bxb:Ljava/net/Proxy;

    return-object p0
.end method

.method static synthetic b(Ldef/anw$a;)Ljava/lang/Integer;
    .locals 0

    .line 151
    iget-object p0, p0, Ldef/anw$a;->bxc:Ljava/lang/Integer;

    return-object p0
.end method

.method static synthetic c(Ldef/anw$a;)Ljava/lang/Integer;
    .locals 0

    .line 151
    iget-object p0, p0, Ldef/anw$a;->bxd:Ljava/lang/Integer;

    return-object p0
.end method


# virtual methods
.method public a(Ljava/net/Proxy;)Ldef/anw$a;
    .locals 0

    .line 164
    iput-object p1, p0, Ldef/anw$a;->bxb:Ljava/net/Proxy;

    return-object p0
.end method

.method public il(I)Ldef/anw$a;
    .locals 0

    .line 183
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Ldef/anw$a;->bxc:Ljava/lang/Integer;

    return-object p0
.end method

.method public im(I)Ldef/anw$a;
    .locals 0

    .line 200
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Ldef/anw$a;->bxd:Ljava/lang/Integer;

    return-object p0
.end method
