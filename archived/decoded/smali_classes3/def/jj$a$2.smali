.class final Ldef/jj$a$2;
.super Ljava/lang/Object;
.source "LongPredicate.java"

# interfaces
.implements Ldef/jj;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/jj$a;->b(Ldef/jj;Ldef/jj;)Ldef/jj;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic arP:Ldef/jj;

.field final synthetic arQ:Ldef/jj;


# direct methods
.method constructor <init>(Ldef/jj;Ldef/jj;)V
    .locals 0

    .line 50
    iput-object p1, p0, Ldef/jj$a$2;->arP:Ldef/jj;

    iput-object p2, p0, Ldef/jj$a$2;->arQ:Ldef/jj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(J)Z
    .locals 1

    .line 53
    iget-object v0, p0, Ldef/jj$a$2;->arP:Ldef/jj;

    invoke-interface {v0, p1, p2}, Ldef/jj;->test(J)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Ldef/jj$a$2;->arQ:Ldef/jj;

    invoke-interface {v0, p1, p2}, Ldef/jj;->test(J)Z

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
