.class public Lcom/android/launcher3/discovery/b;
.super Ljava/lang/Object;
.source "AppDiscoveryItem.java"


# instance fields
.field public final TP:Z

.field public final TQ:Z

.field public final TT:J

.field public final TU:Ljava/lang/String;

.field public final TV:Landroid/content/Intent;

.field public final TX:F

.field public final TY:Ljava/lang/String;

.field public final fC:Landroid/graphics/Bitmap;

.field public final packageName:Ljava/lang/String;

.field public final title:Ljava/lang/CharSequence;

.field public final yr:Landroid/content/Intent;


# direct methods
.method public constructor <init>(Ljava/lang/String;ZZFJLjava/lang/CharSequence;Ljava/lang/String;Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/content/Intent;Landroid/content/Intent;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/android/launcher3/discovery/b;->packageName:Ljava/lang/String;

    .line 52
    iput-boolean p2, p0, Lcom/android/launcher3/discovery/b;->TP:Z

    .line 53
    iput-boolean p3, p0, Lcom/android/launcher3/discovery/b;->TQ:Z

    .line 54
    iput p4, p0, Lcom/android/launcher3/discovery/b;->TX:F

    .line 55
    iput-wide p5, p0, Lcom/android/launcher3/discovery/b;->TT:J

    .line 56
    iput-object p11, p0, Lcom/android/launcher3/discovery/b;->yr:Landroid/content/Intent;

    .line 57
    iput-object p12, p0, Lcom/android/launcher3/discovery/b;->TV:Landroid/content/Intent;

    .line 58
    iput-object p7, p0, Lcom/android/launcher3/discovery/b;->title:Ljava/lang/CharSequence;

    .line 59
    iput-object p8, p0, Lcom/android/launcher3/discovery/b;->TU:Ljava/lang/String;

    .line 60
    iput-object p10, p0, Lcom/android/launcher3/discovery/b;->TY:Ljava/lang/String;

    .line 61
    iput-object p9, p0, Lcom/android/launcher3/discovery/b;->fC:Landroid/graphics/Bitmap;

    return-void
.end method
