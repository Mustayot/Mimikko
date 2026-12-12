.class final Ldef/jr$a$2;
.super Ljava/lang/Object;
.source "Predicate.java"

# interfaces
.implements Ldef/jr;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/jr$a;->b(Ldef/jr;Ldef/jr;)Ldef/jr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/jr<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic arU:Ldef/jr;

.field final synthetic arV:Ldef/jr;


# direct methods
.method constructor <init>(Ldef/jr;Ldef/jr;)V
    .locals 0

    .line 51
    iput-object p1, p0, Ldef/jr$a$2;->arU:Ldef/jr;

    iput-object p2, p0, Ldef/jr$a$2;->arV:Ldef/jr;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 54
    iget-object v0, p0, Ldef/jr$a$2;->arU:Ldef/jr;

    invoke-interface {v0, p1}, Ldef/jr;->test(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Ldef/jr$a$2;->arV:Ldef/jr;

    invoke-interface {v0, p1}, Ldef/jr;->test(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method
