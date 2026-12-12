.class Ldef/blt$1;
.super Ljava/lang/Object;
.source "CustomSchemaUpdater.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/blt;->upgrade(Ljava/sql/Connection;Lio/requery/sql/bc;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lio/requery/meta/a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dvs:Ldef/blt;


# direct methods
.method constructor <init>(Ldef/blt;)V
    .locals 0

    .line 108
    iput-object p1, p0, Ldef/blt$1;->dvs:Ldef/blt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lio/requery/meta/a;Lio/requery/meta/a;)I
    .locals 1

    .line 111
    invoke-interface {p1}, Lio/requery/meta/a;->aGP()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Lio/requery/meta/a;->aGP()Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    return p1

    .line 114
    :cond_0
    invoke-interface {p1}, Lio/requery/meta/a;->aGP()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 108
    check-cast p1, Lio/requery/meta/a;

    check-cast p2, Lio/requery/meta/a;

    invoke-virtual {p0, p1, p2}, Ldef/blt$1;->compare(Lio/requery/meta/a;Lio/requery/meta/a;)I

    move-result p1

    return p1
.end method
