.class public final synthetic Ldef/-$$Lambda$bmo$MYUeLI7F0lNa9VqFJdWuzN9WuCg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Landroid/content/Context;

.field private final synthetic f$1:Lcom/mimikko/wallpaper/beans/Wallpaper;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Lcom/mimikko/wallpaper/beans/Wallpaper;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bmo$MYUeLI7F0lNa9VqFJdWuzN9WuCg;->f$0:Landroid/content/Context;

    iput-object p2, p0, Ldef/-$$Lambda$bmo$MYUeLI7F0lNa9VqFJdWuzN9WuCg;->f$1:Lcom/mimikko/wallpaper/beans/Wallpaper;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Ldef/-$$Lambda$bmo$MYUeLI7F0lNa9VqFJdWuzN9WuCg;->f$0:Landroid/content/Context;

    iget-object v1, p0, Ldef/-$$Lambda$bmo$MYUeLI7F0lNa9VqFJdWuzN9WuCg;->f$1:Lcom/mimikko/wallpaper/beans/Wallpaper;

    check-cast p1, Landroid/graphics/Bitmap;

    invoke-static {v0, v1, p1}, Ldef/bmo;->lambda$MYUeLI7F0lNa9VqFJdWuzN9WuCg(Landroid/content/Context;Lcom/mimikko/wallpaper/beans/Wallpaper;Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
