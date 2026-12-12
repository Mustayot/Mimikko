.class public Ldef/bqk$a;
.super Ljava/lang/Object;
.source "Case.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bqk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        "W:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final dGZ:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TW;"
        }
    .end annotation
.end field

.field private final dGn:Lio/requery/query/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/query/f<",
            "TV;*>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lio/requery/query/f;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/f<",
            "TV;*>;TW;)V"
        }
    .end annotation

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput-object p1, p0, Ldef/bqk$a;->dGn:Lio/requery/query/f;

    .line 71
    iput-object p2, p0, Ldef/bqk$a;->dGZ:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public aJb()Lio/requery/query/f;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/f<",
            "TV;*>;"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Ldef/bqk$a;->dGn:Lio/requery/query/f;

    return-object v0
.end method

.method public aJc()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TW;"
        }
    .end annotation

    .line 79
    iget-object v0, p0, Ldef/bqk$a;->dGZ:Ljava/lang/Object;

    return-object v0
.end method
