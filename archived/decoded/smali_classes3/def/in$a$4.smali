.class final Ldef/in$a$4;
.super Ljava/lang/Object;
.source "DoublePredicate.java"

# interfaces
.implements Ldef/in;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/in$a;->k(Ldef/in;)Ldef/in;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic arq:Ldef/in;


# direct methods
.method constructor <init>(Ldef/in;)V
    .locals 0

    .line 83
    iput-object p1, p0, Ldef/in$a$4;->arq:Ldef/in;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(D)Z
    .locals 1

    .line 86
    iget-object v0, p0, Ldef/in$a$4;->arq:Ldef/in;

    invoke-interface {v0, p1, p2}, Ldef/in;->test(D)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method
