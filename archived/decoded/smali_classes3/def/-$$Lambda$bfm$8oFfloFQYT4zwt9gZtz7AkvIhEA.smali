.class public final synthetic Ldef/-$$Lambda$bfm$8oFfloFQYT4zwt9gZtz7AkvIhEA;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/bfm$a;


# instance fields
.field private final synthetic f$0:Ldef/bet;

.field private final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Ldef/bet;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bfm$8oFfloFQYT4zwt9gZtz7AkvIhEA;->f$0:Ldef/bet;

    iput p2, p0, Ldef/-$$Lambda$bfm$8oFfloFQYT4zwt9gZtz7AkvIhEA;->f$1:I

    return-void
.end method


# virtual methods
.method public final obtain()Landroid/graphics/Bitmap;
    .locals 2

    iget-object v0, p0, Ldef/-$$Lambda$bfm$8oFfloFQYT4zwt9gZtz7AkvIhEA;->f$0:Ldef/bet;

    iget v1, p0, Ldef/-$$Lambda$bfm$8oFfloFQYT4zwt9gZtz7AkvIhEA;->f$1:I

    invoke-static {v0, v1}, Ldef/bfm;->lambda$8oFfloFQYT4zwt9gZtz7AkvIhEA(Ldef/bet;I)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method
