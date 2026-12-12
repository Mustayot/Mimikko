.class Lcom/alibaba/android/arouter/routes/ARouter$$Group$$store$1;
.super Ljava/util/HashMap;
.source "ARouter$$Group$$store.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alibaba/android/arouter/routes/ARouter$$Group$$store;->loadInto(Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/HashMap<",
        "Ljava/lang/String;",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/alibaba/android/arouter/routes/ARouter$$Group$$store;


# direct methods
.method constructor <init>(Lcom/alibaba/android/arouter/routes/ARouter$$Group$$store;)V
    .locals 1

    .line 17
    iput-object p1, p0, Lcom/alibaba/android/arouter/routes/ARouter$$Group$$store$1;->this$0:Lcom/alibaba/android/arouter/routes/ARouter$$Group$$store;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const-string p1, "commodityBannerId"

    const/16 v0, 0x8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/alibaba/android/arouter/routes/ARouter$$Group$$store$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
