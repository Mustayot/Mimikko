.class Lcom/pingplusplus/android/f$d;
.super Ljava/lang/Object;
.source ""


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/pingplusplus/android/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "d"
.end annotation


# static fields
.field private static final a:Lcom/pingplusplus/android/f;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/pingplusplus/android/f;

    invoke-static {}, Lcom/pingplusplus/android/f;->b()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/pingplusplus/android/f;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/pingplusplus/android/f$d;->a:Lcom/pingplusplus/android/f;

    return-void
.end method

.method static synthetic a()Lcom/pingplusplus/android/f;
    .locals 1

    sget-object v0, Lcom/pingplusplus/android/f$d;->a:Lcom/pingplusplus/android/f;

    return-object v0
.end method
