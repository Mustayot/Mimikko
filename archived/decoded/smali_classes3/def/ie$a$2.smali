.class final Ldef/ie$a$2;
.super Ljava/lang/Object;
.source "BinaryOperator.java"

# interfaces
.implements Ldef/ie;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ie$a;->m(Ljava/util/Comparator;)Ldef/ie;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ie<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic aqj:Ljava/util/Comparator;


# direct methods
.method constructor <init>(Ljava/util/Comparator;)V
    .locals 0

    .line 50
    iput-object p1, p0, Ldef/ie$a$2;->aqj:Ljava/util/Comparator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)TT;"
        }
    .end annotation

    .line 53
    iget-object v0, p0, Ldef/ie$a$2;->aqj:Ljava/util/Comparator;

    invoke-interface {v0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, p2

    :goto_0
    return-object p1
.end method
