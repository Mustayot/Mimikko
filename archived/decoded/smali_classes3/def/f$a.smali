.class Ldef/f$a;
.super Ldef/f$e;
.source "SafeIterableMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/f$e<",
        "TK;TV;>;"
    }
.end annotation


# direct methods
.method constructor <init>(Ldef/f$c;Ldef/f$c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/f$c<",
            "TK;TV;>;",
            "Ldef/f$c<",
            "TK;TV;>;)V"
        }
    .end annotation

    .line 270
    invoke-direct {p0, p1, p2}, Ldef/f$e;-><init>(Ldef/f$c;Ldef/f$c;)V

    return-void
.end method


# virtual methods
.method a(Ldef/f$c;)Ldef/f$c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/f$c<",
            "TK;TV;>;)",
            "Ldef/f$c<",
            "TK;TV;>;"
        }
    .end annotation

    .line 275
    iget-object p1, p1, Ldef/f$c;->aR:Ldef/f$c;

    return-object p1
.end method

.method b(Ldef/f$c;)Ldef/f$c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/f$c<",
            "TK;TV;>;)",
            "Ldef/f$c<",
            "TK;TV;>;"
        }
    .end annotation

    .line 280
    iget-object p1, p1, Ldef/f$c;->aS:Ldef/f$c;

    return-object p1
.end method
