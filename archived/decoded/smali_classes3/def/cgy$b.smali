.class Ldef/cgy$b;
.super Ljava/lang/ThreadLocal;
.source "ThreadStackFactoryImpl.java"

# interfaces
.implements Ldef/cgw;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/cgy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/ThreadLocal;-><init>()V

    return-void
.end method

.method constructor <init>(Ldef/cgy$1;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ldef/cgy$b;-><init>()V

    return-void
.end method


# virtual methods
.method public aWU()Ljava/util/Stack;
    .locals 1

    .line 24
    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Stack;

    return-object v0
.end method

.method public aXc()V
    .locals 0

    .line 27
    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    return-void
.end method

.method public initialValue()Ljava/lang/Object;
    .locals 1

    .line 21
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    return-object v0
.end method
