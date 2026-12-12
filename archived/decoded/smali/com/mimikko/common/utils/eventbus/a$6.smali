.class Lcom/mimikko/common/utils/eventbus/a$6;
.super Ljava/lang/Object;
.source "RxBus.java"

# interfaces
.implements Lio/reactivex/functions/Predicate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Class;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Predicate<",
        "Ldef/ate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic bMA:I

.field final synthetic bMx:Lcom/mimikko/common/utils/eventbus/a;


# direct methods
.method constructor <init>(Lcom/mimikko/common/utils/eventbus/a;I)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/mimikko/common/utils/eventbus/a$6;->bMx:Lcom/mimikko/common/utils/eventbus/a;

    iput p2, p0, Lcom/mimikko/common/utils/eventbus/a$6;->bMA:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Ldef/ate;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 104
    iget p1, p1, Ldef/ate;->code:I

    iget v0, p0, Lcom/mimikko/common/utils/eventbus/a$6;->bMA:I

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public synthetic test(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 101
    check-cast p1, Ldef/ate;

    invoke-virtual {p0, p1}, Lcom/mimikko/common/utils/eventbus/a$6;->b(Ldef/ate;)Z

    move-result p1

    return p1
.end method
