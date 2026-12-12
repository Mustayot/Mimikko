.class public final Ldef/qt;
.super Ldef/qu;
.source "PreloadTarget.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Z:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/qu<",
        "TZ;>;"
    }
.end annotation


# static fields
.field private static final aIX:I = 0x1

.field private static final aIY:Landroid/os/Handler;


# instance fields
.field private final auM:Lcom/bumptech/glide/l;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 21
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Ldef/qt$1;

    invoke-direct {v2}, Ldef/qt$1;-><init>()V

    invoke-direct {v0, v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    sput-object v0, Ldef/qt;->aIY:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>(Lcom/bumptech/glide/l;II)V
    .locals 0

    .line 46
    invoke-direct {p0, p2, p3}, Ldef/qu;-><init>(II)V

    .line 47
    iput-object p1, p0, Ldef/qt;->auM:Lcom/bumptech/glide/l;

    return-void
.end method

.method public static b(Lcom/bumptech/glide/l;II)Ldef/qt;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Z:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/bumptech/glide/l;",
            "II)",
            "Ldef/qt<",
            "TZ;>;"
        }
    .end annotation

    .line 42
    new-instance v0, Ldef/qt;

    invoke-direct {v0, p0, p1, p2}, Ldef/qt;-><init>(Lcom/bumptech/glide/l;II)V

    return-object v0
.end method


# virtual methods
.method public a(Ljava/lang/Object;Ldef/re;)V
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/re;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TZ;",
            "Ldef/re<",
            "-TZ;>;)V"
        }
    .end annotation

    .line 52
    sget-object p1, Ldef/qt;->aIY:Landroid/os/Handler;

    const/4 p2, 0x1

    invoke-virtual {p1, p2, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method clear()V
    .locals 1

    .line 57
    iget-object v0, p0, Ldef/qt;->auM:Lcom/bumptech/glide/l;

    invoke-virtual {v0, p0}, Lcom/bumptech/glide/l;->d(Ldef/qw;)V

    return-void
.end method
