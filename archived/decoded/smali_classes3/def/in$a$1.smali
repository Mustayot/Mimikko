.class final Ldef/in$a$1;
.super Ljava/lang/Object;
.source "DoublePredicate.java"

# interfaces
.implements Ldef/in;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/in$a;->a(Ldef/in;Ldef/in;)Ldef/in;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic arq:Ldef/in;

.field final synthetic arr:Ldef/in;


# direct methods
.method constructor <init>(Ldef/in;Ldef/in;)V
    .locals 0

    .line 33
    iput-object p1, p0, Ldef/in$a$1;->arq:Ldef/in;

    iput-object p2, p0, Ldef/in$a$1;->arr:Ldef/in;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(D)Z
    .locals 1

    .line 36
    iget-object v0, p0, Ldef/in$a$1;->arq:Ldef/in;

    invoke-interface {v0, p1, p2}, Ldef/in;->test(D)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/in$a$1;->arr:Ldef/in;

    invoke-interface {v0, p1, p2}, Ldef/in;->test(D)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
