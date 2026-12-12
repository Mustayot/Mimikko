.class final Ldef/nj$a;
.super Ljava/lang/Object;
.source "SafeKeyGenerator.java"

# interfaces
.implements Ldef/sb$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/nj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation


# instance fields
.field final aCu:Ljava/security/MessageDigest;

.field private final azb:Ldef/sd;


# direct methods
.method constructor <init>(Ljava/security/MessageDigest;)V
    .locals 1

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    invoke-static {}, Ldef/sd;->BM()Ldef/sd;

    move-result-object v0

    iput-object v0, p0, Ldef/nj$a;->azb:Ldef/sd;

    .line 66
    iput-object p1, p0, Ldef/nj$a;->aCu:Ljava/security/MessageDigest;

    return-void
.end method


# virtual methods
.method public xE()Ldef/sd;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 72
    iget-object v0, p0, Ldef/nj$a;->azb:Ldef/sd;

    return-object v0
.end method
