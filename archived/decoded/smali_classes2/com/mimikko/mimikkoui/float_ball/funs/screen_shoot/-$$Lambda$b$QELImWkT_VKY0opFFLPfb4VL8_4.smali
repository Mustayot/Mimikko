.class public final synthetic Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$b$QELImWkT_VKY0opFFLPfb4VL8_4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Landroid/media/Image;


# direct methods
.method public synthetic constructor <init>(Landroid/media/Image;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$b$QELImWkT_VKY0opFFLPfb4VL8_4;->f$0:Landroid/media/Image;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$b$QELImWkT_VKY0opFFLPfb4VL8_4;->f$0:Landroid/media/Image;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->lambda$QELImWkT_VKY0opFFLPfb4VL8_4(Landroid/media/Image;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method
