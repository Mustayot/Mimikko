.class Lcom/mimikko/schedule/utils/audiopicker/a;
.super Landroid/support/v4/content/CursorLoader;
.source "AudioLoader.java"


# static fields
.field private static final ddN:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const-string v0, "_id"

    const-string v1, "title"

    const-string v2, "_data"

    const-string v3, "_size"

    const-string v4, "date_added"

    const-string v5, "duration"

    .line 17
    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mimikko/schedule/utils/audiopicker/a;->ddN:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 34
    invoke-direct {p0, p1}, Landroid/support/v4/content/CursorLoader;-><init>(Landroid/content/Context;)V

    .line 36
    sget-object p1, Lcom/mimikko/schedule/utils/audiopicker/a;->ddN:[Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/utils/audiopicker/a;->setProjection([Ljava/lang/String;)V

    const-string p1, "external"

    .line 37
    invoke-static {p1}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/utils/audiopicker/a;->setUri(Landroid/net/Uri;)V

    const-string p1, "date_added DESC"

    .line 38
    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/utils/audiopicker/a;->setSortOrder(Ljava/lang/String;)V

    const-string p1, "mime_type=? or mime_type=? or mime_type=? or mime_type=?"

    .line 40
    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/utils/audiopicker/a;->setSelection(Ljava/lang/String;)V

    const-string p1, "audio/mpeg"

    const-string v0, "audio/mp3"

    const-string v1, "audio/x-ms-wma"

    const-string v2, "audio/flac"

    .line 45
    filled-new-array {p1, v0, v1, v2}, [Ljava/lang/String;

    move-result-object p1

    .line 46
    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/utils/audiopicker/a;->setSelectionArgs([Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 30
    invoke-direct/range {p0 .. p6}, Landroid/support/v4/content/CursorLoader;-><init>(Landroid/content/Context;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
