.class Lcom/mimikko/common/utils/eventbus/a$3;
.super Ljava/lang/Object;
.source "RxBus.java"

# interfaces
.implements Lio/reactivex/functions/Predicate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Predicate<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic bMx:Lcom/mimikko/common/utils/eventbus/a;


# direct methods
.method constructor <init>(Lcom/mimikko/common/utils/eventbus/a;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lcom/mimikko/common/utils/eventbus/a$3;->bMx:Lcom/mimikko/common/utils/eventbus/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public test(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 157
    iget-object v0, p0, Lcom/mimikko/common/utils/eventbus/a$3;->bMx:Lcom/mimikko/common/utils/eventbus/a;

    iget-object v0, v0, Lcom/mimikko/common/utils/eventbus/a;->bMw:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
