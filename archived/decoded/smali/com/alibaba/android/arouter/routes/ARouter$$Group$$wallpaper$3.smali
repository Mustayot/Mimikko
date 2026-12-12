.class Lcom/alibaba/android/arouter/routes/ARouter$$Group$$wallpaper$3;
.super Ljava/util/HashMap;
.source "ARouter$$Group$$wallpaper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alibaba/android/arouter/routes/ARouter$$Group$$wallpaper;->loadInto(Ljava/util/Map;)V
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
.field final synthetic this$0:Lcom/alibaba/android/arouter/routes/ARouter$$Group$$wallpaper;


# direct methods
.method constructor <init>(Lcom/alibaba/android/arouter/routes/ARouter$$Group$$wallpaper;)V
    .locals 1

    .line 28
    iput-object p1, p0, Lcom/alibaba/android/arouter/routes/ARouter$$Group$$wallpaper$3;->this$0:Lcom/alibaba/android/arouter/routes/ARouter$$Group$$wallpaper;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const-string p1, "position"

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/alibaba/android/arouter/routes/ARouter$$Group$$wallpaper$3;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
