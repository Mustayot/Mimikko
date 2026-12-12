.class public final synthetic Lcom/mimikko/user/function/login/-$$Lambda$b$GOO5wEgZK11qc6c1wh-6EcHrK90;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/user/function/login/-$$Lambda$b$GOO5wEgZK11qc6c1wh-6EcHrK90;->f$0:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/mimikko/user/function/login/-$$Lambda$b$GOO5wEgZK11qc6c1wh-6EcHrK90;->f$0:Landroid/content/Context;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/mimikko/user/function/login/b;->lambda$GOO5wEgZK11qc6c1wh-6EcHrK90(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method
