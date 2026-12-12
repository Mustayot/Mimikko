.class public final synthetic Ldef/-$$Lambda$bmo$63qcauhIt9jMJzgBugfMht03SqM;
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

    iput-object p1, p0, Ldef/-$$Lambda$bmo$63qcauhIt9jMJzgBugfMht03SqM;->f$0:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Ldef/-$$Lambda$bmo$63qcauhIt9jMJzgBugfMht03SqM;->f$0:Landroid/content/Context;

    check-cast p1, Lcom/mimikko/wallpaper/beans/Wallpaper;

    invoke-static {v0, p1}, Ldef/bmo;->lambda$63qcauhIt9jMJzgBugfMht03SqM(Landroid/content/Context;Lcom/mimikko/wallpaper/beans/Wallpaper;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method
