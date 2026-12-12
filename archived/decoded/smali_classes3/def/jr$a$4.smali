.class final Ldef/jr$a$4;
.super Ljava/lang/Object;
.source "Predicate.java"

# interfaces
.implements Ldef/jr;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/jr$a;->m(Ldef/jr;)Ldef/jr;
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


# direct methods
.method constructor <init>(Ldef/jr;)V
    .locals 0

    .line 86
    iput-object p1, p0, Ldef/jr$a$4;->arU:Ldef/jr;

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

    .line 89
    iget-object v0, p0, Ldef/jr$a$4;->arU:Ldef/jr;

    invoke-interface {v0, p1}, Ldef/jr;->test(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method
