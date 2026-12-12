.class public final synthetic Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$b$lLdDrTDfUaOteYPenhFDW2x34wU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$b$lLdDrTDfUaOteYPenhFDW2x34wU;->f$0:Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$b$lLdDrTDfUaOteYPenhFDW2x34wU;->f$0:Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;

    check-cast p1, Landroid/graphics/Bitmap;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->lambda$lLdDrTDfUaOteYPenhFDW2x34wU(Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
