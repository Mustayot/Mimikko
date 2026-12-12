.class final Ldef/hn$25;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/is;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/hn;->a(Ljava/lang/Object;Ldef/is;Ldef/ie;)Ldef/hm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/is<",
        "Ldef/hn$b<",
        "TR;>;TR;>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 535
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/hn$b;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/hn$b<",
            "TR;>;)TR;"
        }
    .end annotation

    .line 538
    iget-object p1, p1, Ldef/hn$b;->a:Ljava/lang/Object;

    return-object p1
.end method

.method public synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 535
    check-cast p1, Ldef/hn$b;

    invoke-virtual {p0, p1}, Ldef/hn$25;->a(Ldef/hn$b;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
