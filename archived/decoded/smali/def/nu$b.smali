.class final Ldef/nu$b;
.super Ljava/lang/Object;
.source "DataUrlLoader.java"

# interfaces
.implements Ldef/lr;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/nu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "b"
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
.field private final aDq:Ljava/lang/String;

.field private final aDr:Ldef/nu$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/nu$a<",
            "TData;>;"
        }
    .end annotation
.end field

.field private data:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TData;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/String;Ldef/nu$a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ldef/nu$a<",
            "TData;>;)V"
        }
    .end annotation

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    iput-object p1, p0, Ldef/nu$b;->aDq:Ljava/lang/String;

    .line 74
    iput-object p2, p0, Ldef/nu$b;->aDr:Ldef/nu$a;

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

    .line 80
    :try_start_0
    iget-object p1, p0, Ldef/nu$b;->aDr:Ldef/nu$a;

    iget-object v0, p0, Ldef/nu$b;->aDq:Ljava/lang/String;

    invoke-interface {p1, v0}, Ldef/nu$a;->aW(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Ldef/nu$b;->data:Ljava/lang/Object;

    .line 81
    iget-object p1, p0, Ldef/nu$b;->data:Ljava/lang/Object;

    invoke-interface {p2, p1}, Ldef/lr$a;->G(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 83
    invoke-interface {p2, p1}, Ldef/lr$a;->d(Ljava/lang/Exception;)V

    :goto_0
    return-void
.end method

.method public cancel()V
    .locals 0

    return-void
.end method

.method public cleanup()V
    .locals 2

    .line 90
    :try_start_0
    iget-object v0, p0, Ldef/nu$b;->aDr:Ldef/nu$a;

    iget-object v1, p0, Ldef/nu$b;->data:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ldef/nu$a;->F(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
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

    .line 104
    iget-object v0, p0, Ldef/nu$b;->aDr:Ldef/nu$a;

    invoke-interface {v0}, Ldef/nu$a;->wW()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public wX()Lcom/bumptech/glide/load/DataSource;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 110
    sget-object v0, Lcom/bumptech/glide/load/DataSource;->LOCAL:Lcom/bumptech/glide/load/DataSource;

    return-object v0
.end method
