.class final Lio/requery/sql/ap$1;
.super Ljava/lang/Object;
.source "ParameterInliner.java"

# interfaces
.implements Ldef/btr;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/sql/ap;->G(Ljava/util/ArrayList;)Ldef/btr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/btr<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic aem:Ljava/util/ArrayList;

.field index:I


# direct methods
.method constructor <init>(Ljava/util/ArrayList;)V
    .locals 0

    .line 133
    iput-object p1, p0, Lio/requery/sql/ap$1;->aem:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 134
    iput p1, p0, Lio/requery/sql/ap$1;->index:I

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 137
    iget-object v0, p0, Lio/requery/sql/ap$1;->aem:Ljava/util/ArrayList;

    iget v1, p0, Lio/requery/sql/ap$1;->index:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lio/requery/sql/ap$1;->index:I

    invoke-virtual {v0, v1, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return-void
.end method
