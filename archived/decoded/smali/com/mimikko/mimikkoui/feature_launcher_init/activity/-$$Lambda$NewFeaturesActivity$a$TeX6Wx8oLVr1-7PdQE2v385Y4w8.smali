.class public final synthetic Lcom/mimikko/mimikkoui/feature_launcher_init/activity/-$$Lambda$NewFeaturesActivity$a$TeX6Wx8oLVr1-7PdQE2v385Y4w8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/is;


# instance fields
.field private final synthetic f$0:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/-$$Lambda$NewFeaturesActivity$a$TeX6Wx8oLVr1-7PdQE2v385Y4w8;->f$0:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/-$$Lambda$NewFeaturesActivity$a$TeX6Wx8oLVr1-7PdQE2v385Y4w8;->f$0:Landroid/content/Context;

    check-cast p1, Landroid/graphics/drawable/Drawable;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$a;->lambda$TeX6Wx8oLVr1-7PdQE2v385Y4w8(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)Landroid/widget/ImageView;

    move-result-object p1

    return-object p1
.end method
