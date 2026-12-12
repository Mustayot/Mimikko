.class Lcom/android/launcher3/j$d;
.super Ljava/lang/Object;
.source "DefaultLayoutParser.java"

# interfaces
.implements Lcom/android/launcher3/f$g;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/j;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "d"
.end annotation


# instance fields
.field final synthetic uQ:Lcom/android/launcher3/j;


# direct methods
.method constructor <init>(Lcom/android/launcher3/j;)V
    .locals 0

    .line 233
    iput-object p1, p0, Lcom/android/launcher3/j$d;->uQ:Lcom/android/launcher3/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/res/XmlResourceParser;)J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 239
    iget-object p1, p0, Lcom/android/launcher3/j$d;->uQ:Lcom/android/launcher3/j;

    iget-object p1, p1, Lcom/android/launcher3/j;->qW:Landroid/content/pm/PackageManager;

    invoke-static {p1}, Lcom/android/launcher3/au;->b(Landroid/content/pm/PackageManager;)Lcom/android/launcher3/au;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 241
    invoke-virtual {p1}, Lcom/android/launcher3/au;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "partner_folder"

    const-string v2, "xml"

    .line 243
    invoke-virtual {p1}, Lcom/android/launcher3/au;->getPackageName()Ljava/lang/String;

    move-result-object p1

    .line 242
    invoke-virtual {v0, v1, v2, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_0

    .line 245
    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object p1

    const-string v1, "folder"

    .line 246
    invoke-static {p1, v1}, Lcom/android/launcher3/f;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 248
    new-instance v1, Lcom/android/launcher3/f$c;

    iget-object v2, p0, Lcom/android/launcher3/j$d;->uQ:Lcom/android/launcher3/j;

    iget-object v3, p0, Lcom/android/launcher3/j$d;->uQ:Lcom/android/launcher3/j;

    invoke-virtual {v3, v0}, Lcom/android/launcher3/j;->a(Landroid/content/res/Resources;)Landroid/util/ArrayMap;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lcom/android/launcher3/f$c;-><init>(Lcom/android/launcher3/f;Landroid/util/ArrayMap;)V

    .line 249
    invoke-virtual {v1, p1}, Lcom/android/launcher3/f$c;->a(Landroid/content/res/XmlResourceParser;)J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, -0x1

    return-wide v0
.end method
