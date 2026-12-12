.class Lcom/android/launcher3/j$c;
.super Lcom/android/launcher3/f$c;
.source "DefaultLayoutParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/j;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "c"
.end annotation


# instance fields
.field final synthetic uQ:Lcom/android/launcher3/j;


# direct methods
.method constructor <init>(Lcom/android/launcher3/j;)V
    .locals 0

    .line 259
    iput-object p1, p0, Lcom/android/launcher3/j$c;->uQ:Lcom/android/launcher3/j;

    invoke-direct {p0, p1}, Lcom/android/launcher3/f$c;-><init>(Lcom/android/launcher3/f;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/res/XmlResourceParser;)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "folderItems"

    const/4 v1, 0x0

    .line 264
    invoke-static {p1, v0, v1}, Lcom/android/launcher3/f;->a(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_0

    .line 266
    iget-object p1, p0, Lcom/android/launcher3/j$c;->uQ:Lcom/android/launcher3/j;

    iget-object p1, p1, Lcom/android/launcher3/j;->mSourceRes:Landroid/content/res/Resources;

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object p1

    const-string v0, "folder"

    .line 267
    invoke-static {p1, v0}, Lcom/android/launcher3/f;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 269
    :cond_0
    invoke-super {p0, p1}, Lcom/android/launcher3/f$c;->a(Landroid/content/res/XmlResourceParser;)J

    move-result-wide v0

    return-wide v0
.end method
