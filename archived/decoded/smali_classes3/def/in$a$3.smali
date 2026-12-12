.class final Ldef/in$a$3;
.super Ljava/lang/Object;
.source "DoublePredicate.java"

# interfaces
.implements Ldef/in;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/in$a;->c(Ldef/in;Ldef/in;)Ldef/in;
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

    .line 67
    iput-object p1, p0, Ldef/in$a$3;->arq:Ldef/in;

    iput-object p2, p0, Ldef/in$a$3;->arr:Ldef/in;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(D)Z
    .locals 2

    .line 70
    iget-object v0, p0, Ldef/in$a$3;->arq:Ldef/in;

    invoke-interface {v0, p1, p2}, Ldef/in;->test(D)Z

    move-result v0

    iget-object v1, p0, Ldef/in$a$3;->arr:Ldef/in;

    invoke-interface {v1, p1, p2}, Ldef/in;->test(D)Z

    move-result p1

    xor-int/2addr p1, v0

    return p1
.end method
