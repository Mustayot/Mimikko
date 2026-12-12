.class Lio/requery/meta/s$1;
.super Ljava/lang/Object;
.source "TypeBuilder.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/meta/s;-><init>(Ljava/lang/Class;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lio/requery/meta/a<",
        "TT;*>;>;"
    }
.end annotation


# instance fields
.field final synthetic dFt:Lio/requery/meta/s;


# direct methods
.method constructor <init>(Lio/requery/meta/s;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lio/requery/meta/s$1;->dFt:Lio/requery/meta/s;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lio/requery/meta/a;Lio/requery/meta/a;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TT;*>;",
            "Lio/requery/meta/a<",
            "TT;*>;)I"
        }
    .end annotation

    .line 37
    invoke-interface {p1}, Lio/requery/meta/a;->aGS()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 40
    :cond_0
    invoke-interface {p2}, Lio/requery/meta/a;->aGS()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 43
    :cond_1
    invoke-interface {p1}, Lio/requery/meta/a;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2}, Lio/requery/meta/a;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 34
    check-cast p1, Lio/requery/meta/a;

    check-cast p2, Lio/requery/meta/a;

    invoke-virtual {p0, p1, p2}, Lio/requery/meta/s$1;->compare(Lio/requery/meta/a;Lio/requery/meta/a;)I

    move-result p1

    return p1
.end method
