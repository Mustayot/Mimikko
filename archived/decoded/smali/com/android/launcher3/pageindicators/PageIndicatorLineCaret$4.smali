.class Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$4;
.super Ljava/lang/Object;
.source "PageIndicatorLineCaret.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aht:Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;


# direct methods
.method constructor <init>(Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$4;->aht:Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 111
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$4;->aht:Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->b(Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;I)V

    return-void
.end method
