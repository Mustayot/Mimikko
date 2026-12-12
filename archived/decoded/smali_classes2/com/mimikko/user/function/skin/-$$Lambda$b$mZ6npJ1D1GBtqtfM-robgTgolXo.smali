.class public final synthetic Lcom/mimikko/user/function/skin/-$$Lambda$b$mZ6npJ1D1GBtqtfM-robgTgolXo;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/user/function/skin/b;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/user/function/skin/b;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/user/function/skin/-$$Lambda$b$mZ6npJ1D1GBtqtfM-robgTgolXo;->f$0:Lcom/mimikko/user/function/skin/b;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/mimikko/user/function/skin/-$$Lambda$b$mZ6npJ1D1GBtqtfM-robgTgolXo;->f$0:Lcom/mimikko/user/function/skin/b;

    check-cast p1, Ljava/lang/Integer;

    invoke-static {v0, p1}, Lcom/mimikko/user/function/skin/b;->lambda$mZ6npJ1D1GBtqtfM-robgTgolXo(Lcom/mimikko/user/function/skin/b;Ljava/lang/Integer;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p1

    return-object p1
.end method
