.class final Ldef/id$a$1;
.super Ljava/lang/Object;
.source "BiFunction.java"

# interfaces
.implements Ldef/id;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/id$a;->a(Ldef/id;Ldef/is;)Ldef/id;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/id<",
        "TT;TU;TV;>;"
    }
.end annotation


# instance fields
.field final synthetic aqZ:Ldef/is;

.field final synthetic ara:Ldef/id;


# direct methods
.method constructor <init>(Ldef/is;Ldef/id;)V
    .locals 0

    .line 45
    iput-object p1, p0, Ldef/id$a$1;->aqZ:Ldef/is;

    iput-object p2, p0, Ldef/id$a$1;->ara:Ldef/id;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TU;)TV;"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Ldef/id$a$1;->aqZ:Ldef/is;

    iget-object v1, p0, Ldef/id$a$1;->ara:Ldef/id;

    invoke-interface {v1, p1, p2}, Ldef/id;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Ldef/is;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
