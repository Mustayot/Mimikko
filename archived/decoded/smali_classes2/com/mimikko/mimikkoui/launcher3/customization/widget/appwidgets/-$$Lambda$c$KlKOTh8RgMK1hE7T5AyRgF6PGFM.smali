.class public final synthetic Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$c$KlKOTh8RgMK1hE7T5AyRgF6PGFM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/is;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$c$KlKOTh8RgMK1hE7T5AyRgF6PGFM;->f$0:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/-$$Lambda$c$KlKOTh8RgMK1hE7T5AyRgF6PGFM;->f$0:Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;

    check-cast p1, Landroid/content/ComponentName;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;->lambda$KlKOTh8RgMK1hE7T5AyRgF6PGFM(Lcom/mimikko/mimikkoui/launcher3/customization/widget/appwidgets/c;Landroid/content/ComponentName;)Lcom/android/launcher3/model/p;

    move-result-object p1

    return-object p1
.end method
