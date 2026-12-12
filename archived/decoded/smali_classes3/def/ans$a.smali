.class Ldef/ans$a;
.super Ljava/lang/Object;
.source "QueuesHandler.java"

# interfaces
.implements Ldef/amm$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/ans;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private final bwP:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ldef/ans$b;",
            ">;"
        }
    .end annotation
.end field

.field private bwQ:I


# direct methods
.method private constructor <init>(Ljava/lang/ref/WeakReference;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Ldef/ans$b;",
            ">;)V"
        }
    .end annotation

    .line 253
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 254
    iput-object p1, p0, Ldef/ans$a;->bwP:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/ref/WeakReference;Ldef/ans$1;)V
    .locals 0

    .line 250
    invoke-direct {p0, p1}, Ldef/ans$a;-><init>(Ljava/lang/ref/WeakReference;)V

    return-void
.end method


# virtual methods
.method public a(Ldef/amm;)V
    .locals 1

    .line 266
    iget-object p1, p0, Ldef/ans$a;->bwP:Ljava/lang/ref/WeakReference;

    if-eqz p1, :cond_0

    iget-object p1, p0, Ldef/ans$a;->bwP:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 267
    iget-object p1, p0, Ldef/ans$a;->bwP:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/ans$b;

    iget v0, p0, Ldef/ans$a;->bwQ:I

    invoke-static {p1, v0}, Ldef/ans$b;->a(Ldef/ans$b;I)V

    :cond_0
    return-void
.end method

.method public ij(I)Ldef/amm$a;
    .locals 0

    .line 260
    iput p1, p0, Ldef/ans$a;->bwQ:I

    return-object p0
.end method
