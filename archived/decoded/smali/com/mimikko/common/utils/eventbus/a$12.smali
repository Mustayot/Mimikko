.class Lcom/mimikko/common/utils/eventbus/a$12;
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
        "Ljava/lang/reflect/Method;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic bMx:Lcom/mimikko/common/utils/eventbus/a;


# direct methods
.method constructor <init>(Lcom/mimikko/common/utils/eventbus/a;)V
    .locals 0

    .line 173
    iput-object p1, p0, Lcom/mimikko/common/utils/eventbus/a$12;->bMx:Lcom/mimikko/common/utils/eventbus/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Ljava/lang/reflect/Method;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 176
    const-class v0, Lcom/mimikko/common/utils/eventbus/b;

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Method;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result p1

    return p1
.end method

.method public synthetic test(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 173
    check-cast p1, Ljava/lang/reflect/Method;

    invoke-virtual {p0, p1}, Lcom/mimikko/common/utils/eventbus/a$12;->b(Ljava/lang/reflect/Method;)Z

    move-result p1

    return p1
.end method
