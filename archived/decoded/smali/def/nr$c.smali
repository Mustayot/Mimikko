.class Ldef/nr$c;
.super Ljava/lang/Object;
.source "ByteArrayLoader.java"

# interfaces
.implements Ldef/lr;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/nr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Data:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/lr<",
        "TData;>;"
    }
.end annotation


# instance fields
.field private final aDj:Ldef/nr$b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/nr$b<",
            "TData;>;"
        }
    .end annotation
.end field

.field private final aDl:[B


# direct methods
.method constructor <init>([BLdef/nr$b;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ldef/nr$b<",
            "TData;>;)V"
        }
    .end annotation

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput-object p1, p0, Ldef/nr$c;->aDl:[B

    .line 62
    iput-object p2, p0, Ldef/nr$c;->aDj:Ldef/nr$b;

    return-void
.end method


# virtual methods
.method public a(Lcom/bumptech/glide/Priority;Ldef/lr$a;)V
    .locals 1
    .param p1    # Lcom/bumptech/glide/Priority;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/lr$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/Priority;",
            "Ldef/lr$a<",
            "-TData;>;)V"
        }
    .end annotation

    .line 67
    iget-object p1, p0, Ldef/nr$c;->aDj:Ldef/nr$b;

    iget-object v0, p0, Ldef/nr$c;->aDl:[B

    invoke-interface {p1, v0}, Ldef/nr$b;->v([B)Ljava/lang/Object;

    move-result-object p1

    .line 68
    invoke-interface {p2, p1}, Ldef/lr$a;->G(Ljava/lang/Object;)V

    return-void
.end method

.method public cancel()V
    .locals 0

    return-void
.end method

.method public cleanup()V
    .locals 0

    return-void
.end method

.method public wW()Ljava/lang/Class;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "TData;>;"
        }
    .end annotation

    .line 84
    iget-object v0, p0, Ldef/nr$c;->aDj:Ldef/nr$b;

    invoke-interface {v0}, Ldef/nr$b;->wW()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public wX()Lcom/bumptech/glide/load/DataSource;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 90
    sget-object v0, Lcom/bumptech/glide/load/DataSource;->LOCAL:Lcom/bumptech/glide/load/DataSource;

    return-object v0
.end method
