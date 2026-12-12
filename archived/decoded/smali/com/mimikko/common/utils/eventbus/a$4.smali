.class Lcom/mimikko/common/utils/eventbus/a$4;
.super Ljava/lang/Object;
.source "RxBus.java"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/common/utils/eventbus/a;->a(Ljava/lang/reflect/Method;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bMx:Lcom/mimikko/common/utils/eventbus/a;

.field final synthetic bMy:Ljava/lang/reflect/Method;

.field final synthetic bMz:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/mimikko/common/utils/eventbus/a;Ljava/lang/reflect/Method;Ljava/lang/Object;)V
    .locals 0

    .line 211
    iput-object p1, p0, Lcom/mimikko/common/utils/eventbus/a$4;->bMx:Lcom/mimikko/common/utils/eventbus/a;

    iput-object p2, p0, Lcom/mimikko/common/utils/eventbus/a$4;->bMy:Ljava/lang/reflect/Method;

    iput-object p3, p0, Lcom/mimikko/common/utils/eventbus/a$4;->bMz:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 215
    :try_start_0
    iget-object v0, p0, Lcom/mimikko/common/utils/eventbus/a$4;->bMy:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/mimikko/common/utils/eventbus/a$4;->bMz:Ljava/lang/Object;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 217
    invoke-virtual {p1}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    :goto_0
    return-void
.end method
