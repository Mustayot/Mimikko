.class public final synthetic Ldef/-$$Lambda$bjb$MtEgg7KJbzIy8m27xS8AHtXzb3A;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Ldef/bjb;

.field private final synthetic f$1:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Ldef/bjb;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bjb$MtEgg7KJbzIy8m27xS8AHtXzb3A;->f$0:Ldef/bjb;

    iput-object p2, p0, Ldef/-$$Lambda$bjb$MtEgg7KJbzIy8m27xS8AHtXzb3A;->f$1:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Ldef/-$$Lambda$bjb$MtEgg7KJbzIy8m27xS8AHtXzb3A;->f$0:Ldef/bjb;

    iget-object v1, p0, Ldef/-$$Lambda$bjb$MtEgg7KJbzIy8m27xS8AHtXzb3A;->f$1:Landroid/content/Context;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, p1}, Ldef/bjb;->lambda$MtEgg7KJbzIy8m27xS8AHtXzb3A(Ldef/bjb;Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method
