package org.mimikko.observation;

import android.content.Context;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.graphics.Bitmap;
import android.os.CancellationSignal;
import android.os.ParcelFileDescriptor;
import android.provider.DocumentsContract.Document;
import android.provider.DocumentsContract.Root;
import android.provider.DocumentsProvider;
import java.io.*;
import java.util.Arrays;

/** Only synthetic, read-only, fixed asset IDs. Android's DocumentsUI grants access. */
public final class SyntheticDocuments extends DocumentsProvider {
    public static final String LABEL="Synthetic Album Probe";
    public static String title(int i) { return "probe-"+i+(i==5?".mp4":".png"); }
    public static int color(int i) { return 0xff000000 | (((i*29)&255)<<16) | (((i*47)&255)<<8) | ((i*71)&255); }
    @Override public boolean onCreate() { return true; }
    private MatrixCursor cursor(String[] projection,String[] defaults) { return new MatrixCursor(projection==null?defaults:projection); }
    @Override public Cursor queryRoots(String[] projection) {
        MatrixCursor c=cursor(projection,new String[]{Root.COLUMN_ROOT_ID,Root.COLUMN_FLAGS,Root.COLUMN_TITLE,Root.COLUMN_DOCUMENT_ID,Root.COLUMN_MIME_TYPES});
        MatrixCursor.RowBuilder r=c.newRow();
        for (String col:c.getColumnNames()) switch(col) {
            case Root.COLUMN_ROOT_ID: case Root.COLUMN_DOCUMENT_ID: r.add("root"); break;
            case Root.COLUMN_TITLE: r.add(LABEL); break;
            case Root.COLUMN_FLAGS: r.add(Root.FLAG_LOCAL_ONLY); break;
            case Root.COLUMN_MIME_TYPES: r.add("image/*\nvideo/*"); break;
            default: r.add(null);
        }
        return c;
    }
    private int number(String id) throws FileNotFoundException {
        if(id==null||!id.matches("p[1-8]")) throw new FileNotFoundException();
        return Integer.parseInt(id.substring(1));
    }
    private MatrixCursor docs(String[] projection) {
        return cursor(projection,new String[]{Document.COLUMN_DOCUMENT_ID,Document.COLUMN_DISPLAY_NAME,Document.COLUMN_MIME_TYPE,Document.COLUMN_FLAGS,Document.COLUMN_SIZE,Document.COLUMN_LAST_MODIFIED});
    }
    private void row(MatrixCursor c,String id) throws FileNotFoundException {
        boolean root=id.equals("root"); int i=root?0:number(id);
        MatrixCursor.RowBuilder r=c.newRow();
        for(String col:c.getColumnNames()) switch(col) {
            case Document.COLUMN_DOCUMENT_ID:r.add(id);break;
            case Document.COLUMN_DISPLAY_NAME:r.add(root?LABEL:title(i));break;
            case Document.COLUMN_MIME_TYPE:r.add(root?Document.MIME_TYPE_DIR:i==5?"video/mp4":"image/png");break;
            case Document.COLUMN_FLAGS:r.add(0);break;
            case Document.COLUMN_SIZE:r.add(root?null:fixture(i).length());break;
            case Document.COLUMN_LAST_MODIFIED:r.add(0L);break;
            default:r.add(null);
        }
    }
    @Override public Cursor queryDocument(String id,String[] projection) throws FileNotFoundException { MatrixCursor c=docs(projection);row(c,id);return c; }
    @Override public Cursor queryChildDocuments(String parent,String[] projection,String order) throws FileNotFoundException {
        if(!"root".equals(parent))throw new FileNotFoundException();
        MatrixCursor c=docs(projection);
        for(int i=1;i<=8;i++)row(c,"p"+i);
        return c;
    }
    private synchronized File fixture(int n) throws FileNotFoundException {
        File f=new File(getContext().getCacheDir(),title(n));
        if(!f.exists()) try (OutputStream out=new FileOutputStream(f)) {
            if(n==5) try(InputStream in=getContext().getAssets().open("synthetic.mp4")) {
                byte[] b=new byte[8192]; int count;while((count=in.read(b))!=-1)out.write(b,0,count);
            } else {
                Bitmap b=Bitmap.createBitmap(64,64,Bitmap.Config.ARGB_8888);
                try { b.eraseColor(color(n)); if(!b.compress(Bitmap.CompressFormat.PNG,100,out))throw new IOException(); } finally { b.recycle(); }
            }
        } catch(IOException e){f.delete();throw new FileNotFoundException();}
        return f;
    }
    @Override public ParcelFileDescriptor openDocument(String id,String mode,CancellationSignal cancel) throws FileNotFoundException {
        if(!"r".equals(mode))throw new FileNotFoundException();
        return ParcelFileDescriptor.open(fixture(number(id)),ParcelFileDescriptor.MODE_READ_ONLY);
    }
}
