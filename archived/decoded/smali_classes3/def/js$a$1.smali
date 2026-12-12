.class final Ldef/js$a$1;
.super Ljava/lang/Object;
.source "Supplier.java"

# interfaces
.implements Ldef/js;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/js$a;->a(Ldef/ki;Ljava/lang/Object;)Ldef/js;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/js<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic arX:Ldef/ki;

.field final synthetic arp:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ldef/ki;Ljava/lang/Object;)V
    .locals 0

    .line 49
    iput-object p1, p0, Ldef/js$a$1;->arX:Ldef/ki;

    iput-object p2, p0, Ldef/js$a$1;->arp:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 54
    :try_start_0
    iget-object v0, p0, Ldef/js$a$1;->arX:Ldef/ki;

    invoke-interface {v0}, Ldef/ki;->get()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 56
    :catch_0
    iget-object v0, p0, Ldef/js$a$1;->arp:Ljava/lang/Object;

    return-object v0
.end method
