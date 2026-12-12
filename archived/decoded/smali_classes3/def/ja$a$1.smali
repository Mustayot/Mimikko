.class final Ldef/ja$a$1;
.super Ljava/lang/Object;
.source "IntFunction.java"

# interfaces
.implements Ldef/ja;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ja$a;->a(Ldef/ka;Ljava/lang/Object;)Ldef/ja;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ja<",
        "TR;>;"
    }
.end annotation


# instance fields
.field final synthetic arE:Ldef/ka;

.field final synthetic arp:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ldef/ka;Ljava/lang/Object;)V
    .locals 0

    .line 58
    iput-object p1, p0, Ldef/ja$a$1;->arE:Ldef/ka;

    iput-object p2, p0, Ldef/ja$a$1;->arp:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TR;"
        }
    .end annotation

    .line 63
    :try_start_0
    iget-object v0, p0, Ldef/ja$a$1;->arE:Ldef/ka;

    invoke-interface {v0, p1}, Ldef/ka;->apply(I)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 65
    :catch_0
    iget-object p1, p0, Ldef/ja$a$1;->arp:Ljava/lang/Object;

    return-object p1
.end method
