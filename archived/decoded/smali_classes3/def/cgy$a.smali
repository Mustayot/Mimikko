.class Ldef/cgy$a;
.super Ljava/lang/ThreadLocal;
.source "ThreadStackFactoryImpl.java"

# interfaces
.implements Ldef/cgu;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/cgy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/cgy$a$a;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/ThreadLocal;-><init>()V

    return-void
.end method

.method constructor <init>(Ldef/cgy$1;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ldef/cgy$a;-><init>()V

    return-void
.end method


# virtual methods
.method public aWO()V
    .locals 2

    .line 48
    invoke-virtual {p0}, Ldef/cgy$a;->aXf()Ldef/cgy$a$a;

    move-result-object v0

    iget v1, v0, Ldef/cgy$a$a;->value:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Ldef/cgy$a$a;->value:I

    return-void
.end method

.method public aWP()V
    .locals 2

    .line 49
    invoke-virtual {p0}, Ldef/cgy$a;->aXf()Ldef/cgy$a$a;

    move-result-object v0

    iget v1, v0, Ldef/cgy$a$a;->value:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Ldef/cgy$a$a;->value:I

    return-void
.end method

.method public aWZ()Z
    .locals 1

    .line 50
    invoke-virtual {p0}, Ldef/cgy$a;->aXf()Ldef/cgy$a$a;

    move-result-object v0

    iget v0, v0, Ldef/cgy$a$a;->value:I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public aXa()V
    .locals 0

    .line 45
    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    return-void
.end method

.method public aXf()Ldef/cgy$a$a;
    .locals 1

    .line 41
    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/cgy$a$a;

    return-object v0
.end method

.method public initialValue()Ljava/lang/Object;
    .locals 1

    .line 38
    new-instance v0, Ldef/cgy$a$a;

    invoke-direct {v0}, Ldef/cgy$a$a;-><init>()V

    return-object v0
.end method
