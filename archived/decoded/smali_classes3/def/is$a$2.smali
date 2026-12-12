.class final Ldef/is$a$2;
.super Ljava/lang/Object;
.source "Function.java"

# interfaces
.implements Ldef/is;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/is$a;->a(Ldef/jy;Ljava/lang/Object;)Ldef/is;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/is<",
        "TT;TR;>;"
    }
.end annotation


# instance fields
.field final synthetic arp:Ljava/lang/Object;

.field final synthetic arx:Ldef/jy;


# direct methods
.method constructor <init>(Ldef/jy;Ljava/lang/Object;)V
    .locals 0

    .line 99
    iput-object p1, p0, Ldef/is$a$2;->arx:Ldef/jy;

    iput-object p2, p0, Ldef/is$a$2;->arp:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TR;"
        }
    .end annotation

    .line 104
    :try_start_0
    iget-object v0, p0, Ldef/is$a$2;->arx:Ldef/jy;

    invoke-interface {v0, p1}, Ldef/jy;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 106
    :catch_0
    iget-object p1, p0, Ldef/is$a$2;->arp:Ljava/lang/Object;

    return-object p1
.end method
