.class final Ldef/jb$a$2;
.super Ljava/lang/Object;
.source "IntPredicate.java"

# interfaces
.implements Ldef/jb;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/jb$a;->b(Ldef/jb;Ldef/jb;)Ldef/jb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic arF:Ldef/jb;

.field final synthetic arG:Ldef/jb;


# direct methods
.method constructor <init>(Ldef/jb;Ldef/jb;)V
    .locals 0

    .line 47
    iput-object p1, p0, Ldef/jb$a$2;->arF:Ldef/jb;

    iput-object p2, p0, Ldef/jb$a$2;->arG:Ldef/jb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(I)Z
    .locals 1

    .line 50
    iget-object v0, p0, Ldef/jb$a$2;->arF:Ldef/jb;

    invoke-interface {v0, p1}, Ldef/jb;->test(I)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Ldef/jb$a$2;->arG:Ldef/jb;

    invoke-interface {v0, p1}, Ldef/jb;->test(I)Z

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
