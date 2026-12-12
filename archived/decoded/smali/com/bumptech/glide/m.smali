.class public abstract Lcom/bumptech/glide/m;
.super Ljava/lang/Object;
.source "TransitionOptions.java"

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<CHI",
        "LD:Lcom/bumptech/glide/m<",
        "TCHI",
        "LD;",
        "TTranscodeType;>;TranscodeType:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Cloneable;"
    }
.end annotation


# instance fields
.field private avM:Ldef/rf;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/rf<",
            "-TTranscodeType;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    invoke-static {}, Ldef/rd;->Bz()Ldef/rf;

    move-result-object v0

    iput-object v0, p0, Lcom/bumptech/glide/m;->avM:Ldef/rf;

    return-void
.end method

.method private wl()Lcom/bumptech/glide/m;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TCHI",
            "LD;"
        }
    .end annotation

    return-object p0
.end method


# virtual methods
.method public final b(Ldef/rf;)Lcom/bumptech/glide/m;
    .locals 0
    .param p1    # Ldef/rf;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/rf<",
            "-TTranscodeType;>;)TCHI",
            "LD;"
        }
    .end annotation

    .line 70
    invoke-static {p1}, Ldef/rx;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/rf;

    iput-object p1, p0, Lcom/bumptech/glide/m;->avM:Ldef/rf;

    .line 71
    invoke-direct {p0}, Lcom/bumptech/glide/m;->wl()Lcom/bumptech/glide/m;

    move-result-object p1

    return-object p1
.end method

.method public final b(Ldef/ri$a;)Lcom/bumptech/glide/m;
    .locals 1
    .param p1    # Ldef/ri$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/ri$a;",
            ")TCHI",
            "LD;"
        }
    .end annotation

    .line 57
    new-instance v0, Ldef/rh;

    invoke-direct {v0, p1}, Ldef/rh;-><init>(Ldef/ri$a;)V

    invoke-virtual {p0, v0}, Lcom/bumptech/glide/m;->b(Ldef/rf;)Lcom/bumptech/glide/m;

    move-result-object p1

    return-object p1
.end method

.method public final cj(I)Lcom/bumptech/glide/m;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TCHI",
            "LD;"
        }
    .end annotation

    .line 43
    new-instance v0, Ldef/rg;

    invoke-direct {v0, p1}, Ldef/rg;-><init>(I)V

    invoke-virtual {p0, v0}, Lcom/bumptech/glide/m;->b(Ldef/rf;)Lcom/bumptech/glide/m;

    move-result-object p1

    return-object p1
.end method

.method public synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 17
    invoke-virtual {p0}, Lcom/bumptech/glide/m;->wj()Lcom/bumptech/glide/m;

    move-result-object v0

    return-object v0
.end method

.method public final wi()Lcom/bumptech/glide/m;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TCHI",
            "LD;"
        }
    .end annotation

    .line 29
    invoke-static {}, Ldef/rd;->Bz()Ldef/rf;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bumptech/glide/m;->b(Ldef/rf;)Lcom/bumptech/glide/m;

    move-result-object v0

    return-object v0
.end method

.method public final wj()Lcom/bumptech/glide/m;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TCHI",
            "LD;"
        }
    .end annotation

    .line 85
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/m;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 87
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method final wk()Ldef/rf;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/rf<",
            "-TTranscodeType;>;"
        }
    .end annotation

    .line 92
    iget-object v0, p0, Lcom/bumptech/glide/m;->avM:Ldef/rf;

    return-object v0
.end method
