/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.mb
 * 原始类名 : StreamLocalUriFetcher
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/mb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ContentResolver;
import android.content.UriMatcher;
import android.net.Uri;
import android.provider.ContactsContract;
import android.support.annotation.NonNull;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;

/* compiled from: StreamLocalUriFetcher.java */
/* loaded from: classes.dex */
public class StreamLocalUriFetcher extends LocalUriFetcher<InputStream> {
    private static final int ayd = 1;
    private static final int aye = 2;
    private static final int ayf = 3;
    private static final int ayg = 4;
    private static final int ayh = 5;
    private static final UriMatcher ayi = new UriMatcher(-1);

    static {
        ayi.addURI("com.android.contacts", "contacts/lookup/*/#", 1);
        ayi.addURI("com.android.contacts", "contacts/lookup/*", 1);
        ayi.addURI("com.android.contacts", "contacts/#/photo", 2);
        ayi.addURI("com.android.contacts", "contacts/#", 3);
        ayi.addURI("com.android.contacts", "contacts/#/display_photo", 4);
        ayi.addURI("com.android.contacts", "phone_lookup/*", 5);
    }

    public mb(ContentResolver contentResolver, Uri uri) {
        super(contentResolver, uri);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.lz
    /* renamed from: d, reason: merged with bridge method [inline-methods] */
    public InputStream b(Uri uri, ContentResolver contentResolver) throws FileNotFoundException {
        InputStream e = e(uri, contentResolver);
        if (e != null) {
            return e;
        }
        throw new FileNotFoundException("InputStream is null for " + uri);
    }

    private InputStream e(Uri uri, ContentResolver contentResolver) throws FileNotFoundException {
        int match = ayi.match(uri);
        if (match != 1) {
            if (match == 3) {
                return openContactPhotoInputStream(contentResolver, uri);
            }
            if (match != 5) {
                return contentResolver.openInputStream(uri);
            }
        }
        Uri lookupContact = ContactsContract.Contacts.lookupContact(contentResolver, uri);
        if (lookupContact == null) {
            throw new FileNotFoundException("Contact cannot be found");
        }
        return openContactPhotoInputStream(contentResolver, lookupContact);
    }

    private InputStream openContactPhotoInputStream(ContentResolver contentResolver, Uri uri) {
        return ContactsContract.Contacts.openContactPhotoInputStream(contentResolver, uri, true);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.lz
    /* renamed from: j, reason: merged with bridge method [inline-methods] */
    public void F(InputStream inputStream) throws IOException {
        inputStream.close();
    }

    @Override // def.lr
    @NonNull
    public Class<InputStream> wW() {
        return InputStream.class;
    }
}
