.class Ldef/xo$a;
.super Ljava/lang/Object;
.source "Pinger.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/xo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic aQC:Ldef/xo;


# direct methods
.method private constructor <init>(Ldef/xo;)V
    .locals 0

    .line 119
    iput-object p1, p0, Ldef/xo$a;->aQC:Ldef/xo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/xo;Ldef/xo$1;)V
    .locals 0

    .line 119
    invoke-direct {p0, p1}, Ldef/xo$a;-><init>(Ldef/xo;)V

    return-void
.end method


# virtual methods
.method public Gu()Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 123
    iget-object v0, p0, Ldef/xo$a;->aQC:Ldef/xo;

    invoke-static {v0}, Ldef/xo;->a(Ldef/xo;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 119
    invoke-virtual {p0}, Ldef/xo$a;->Gu()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
