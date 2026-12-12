package com.googlecode.mp4parser.authoring.tracks;

import android.support.v4.internal.view.SupportMenu;
import def.aay;
import def.abd;
import def.abg;
import def.agz;
import def.bnh;
import def.sr;
import def.uk;
import def.us;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.channels.Channels;
import java.nio.channels.WritableByteChannel;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.xml.namespace.NamespaceContext;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathConstants;
import javax.xml.xpath.XPathExpressionException;
import javax.xml.xpath.XPathFactory;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;
import org.xml.sax.SAXException;

/* compiled from: SMPTETTTrackImpl.java */
/* loaded from: classes.dex */
public class s extends aay {
    public static final String bfO = "http://www.smpte-ra.org/schemas/2052-1/2010/smpte-tt";
    List<abd> aNE;
    uk baO;
    abg baT;
    us baU;
    private long[] bcU;
    bnh bfP;
    boolean bfQ;

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
    }

    @Override // def.abf
    public String getHandler() {
        return "subt";
    }

    static long cF(String str) {
        Matcher matcher = Pattern.compile("([0-9][0-9]):([0-9][0-9]):([0-9][0-9])([\\.:][0-9][0-9]?[0-9]?)?").matcher(str);
        if (matcher.matches()) {
            String group = matcher.group(1);
            String group2 = matcher.group(2);
            String group3 = matcher.group(3);
            String group4 = matcher.group(4);
            if (group4 == null) {
                group4 = ".000";
            }
            String replace = group4.replace(":", ".");
            double parseLong = (Long.parseLong(group) * 60 * 60 * 1000) + (Long.parseLong(group2) * 60 * 1000) + (Long.parseLong(group3) * 1000);
            double parseDouble = Double.parseDouble("0" + replace) * 1000.0d;
            Double.isNaN(parseLong);
            return (long) (parseLong + parseDouble);
        }
        throw new RuntimeException("Cannot match " + str + " to time expression");
    }

    public static String a(Document document) {
        return document.getDocumentElement().getAttribute("xml:lang");
    }

    public static long b(Document document) {
        XPathFactory newInstance = XPathFactory.newInstance();
        a aVar = new a(null);
        XPath newXPath = newInstance.newXPath();
        newXPath.setNamespaceContext(aVar);
        try {
            NodeList nodeList = (NodeList) newXPath.compile("//*[@begin]").evaluate(document, XPathConstants.NODESET);
            long j = 0;
            for (int i = 0; i < nodeList.getLength(); i++) {
                j = Math.min(cF(nodeList.item(i).getAttributes().getNamedItem("begin").getNodeValue()), j);
            }
            return j;
        } catch (XPathExpressionException e) {
            throw new RuntimeException(e);
        }
    }

    public static long c(Document document) {
        long cF;
        XPathFactory newInstance = XPathFactory.newInstance();
        a aVar = new a(null);
        XPath newXPath = newInstance.newXPath();
        newXPath.setNamespaceContext(aVar);
        try {
            NodeList nodeList = (NodeList) newXPath.compile("//*[@begin]").evaluate(document, XPathConstants.NODESET);
            long j = 0;
            for (int i = 0; i < nodeList.getLength(); i++) {
                Node item = nodeList.item(i);
                String nodeValue = item.getAttributes().getNamedItem("begin").getNodeValue();
                if (item.getAttributes().getNamedItem("dur") != null) {
                    cF = cF(nodeValue) + cF(item.getAttributes().getNamedItem("dur").getNodeValue());
                } else if (item.getAttributes().getNamedItem("end") != null) {
                    cF = cF(item.getAttributes().getNamedItem("end").getNodeValue());
                } else {
                    throw new RuntimeException("neither end nor dur attribute is present");
                }
                j = Math.max(cF, j);
            }
            return j;
        } catch (XPathExpressionException e) {
            throw new RuntimeException(e);
        }
    }

    public s(File... fileArr) throws IOException, ParserConfigurationException, SAXException, XPathExpressionException {
        super(fileArr[0].getName());
        this.baT = new abg();
        this.baO = new uk();
        this.bfP = new bnh();
        this.aNE = new ArrayList();
        this.baU = new us();
        this.bcU = new long[fileArr.length];
        DocumentBuilderFactory newInstance = DocumentBuilderFactory.newInstance();
        newInstance.setNamespaceAware(true);
        DocumentBuilder newDocumentBuilder = newInstance.newDocumentBuilder();
        a aVar = null;
        long j = 0;
        int i = 0;
        String str = null;
        while (i < fileArr.length) {
            final File file = fileArr[i];
            us.a aVar2 = new us.a();
            this.baU.Cg().add(aVar2);
            aVar2.aq(1L);
            Document parse = newDocumentBuilder.parse(file);
            String a2 = a(parse);
            if (str == null) {
                str = a2;
            } else if (!str.equals(a2)) {
                throw new RuntimeException("Within one Track all sample documents need to have the same language");
            }
            XPathFactory newInstance2 = XPathFactory.newInstance();
            a aVar3 = new a(aVar);
            XPath newXPath = newInstance2.newXPath();
            newXPath.setNamespaceContext(aVar3);
            long c = c(parse);
            this.bcU[i] = c - j;
            NodeList nodeList = (NodeList) newXPath.compile("/ttml:tt/ttml:body/ttml:div/@smpte:backgroundImage").evaluate(parse, XPathConstants.NODESET);
            HashMap hashMap = new HashMap();
            HashSet hashSet = new HashSet();
            for (int i2 = 0; i2 < nodeList.getLength(); i2++) {
                hashSet.add(nodeList.item(i2).getNodeValue());
            }
            ArrayList<String> arrayList = new ArrayList(hashSet);
            Collections.sort(arrayList);
            int i3 = 1;
            for (String str2 : arrayList) {
                hashMap.put(str2, "urn:dece:container:subtitleimageindex:" + i3 + str2.substring(str2.lastIndexOf(".")));
                i3++;
            }
            if (!arrayList.isEmpty()) {
                final String str3 = new String(q(new FileInputStream(file)));
                for (Map.Entry entry : hashMap.entrySet()) {
                    str3 = str3.replace((CharSequence) entry.getKey(), (CharSequence) entry.getValue());
                }
                final ArrayList arrayList2 = new ArrayList();
                this.aNE.add(new abd() { // from class: com.googlecode.mp4parser.authoring.tracks.s.1
                    @Override // def.abd
                    public void c(WritableByteChannel writableByteChannel) throws IOException {
                        writableByteChannel.write(ByteBuffer.wrap(sr.bi(str3)));
                        Iterator it = arrayList2.iterator();
                        while (it.hasNext()) {
                            FileInputStream fileInputStream = new FileInputStream((File) it.next());
                            byte[] bArr = new byte[8096];
                            while (true) {
                                int read = fileInputStream.read(bArr);
                                if (-1 == read) {
                                    break;
                                } else {
                                    writableByteChannel.write(ByteBuffer.wrap(bArr, 0, read));
                                }
                            }
                        }
                    }

                    @Override // def.abd
                    public long getSize() {
                        long length = sr.bi(str3).length;
                        Iterator it = arrayList2.iterator();
                        while (it.hasNext()) {
                            length += ((File) it.next()).length();
                        }
                        return length;
                    }

                    @Override // def.abd
                    public ByteBuffer asByteBuffer() {
                        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                        try {
                            c(Channels.newChannel(byteArrayOutputStream));
                            return ByteBuffer.wrap(byteArrayOutputStream.toByteArray());
                        } catch (IOException e) {
                            throw new RuntimeException(e);
                        }
                    }
                });
                us.a.C0150a c0150a = new us.a.C0150a();
                c0150a.ar(sr.bl(str3));
                aVar2.DB().add(c0150a);
                Iterator it = arrayList.iterator();
                while (it.hasNext()) {
                    File file2 = new File(file.getParentFile(), (String) it.next());
                    arrayList2.add(file2);
                    us.a.C0150a c0150a2 = new us.a.C0150a();
                    c0150a2.ar(file2.length());
                    aVar2.DB().add(c0150a2);
                }
            } else {
                this.aNE.add(new abd() { // from class: com.googlecode.mp4parser.authoring.tracks.s.2
                    @Override // def.abd
                    public void c(WritableByteChannel writableByteChannel) throws IOException {
                        Channels.newOutputStream(writableByteChannel).write(s.this.q(new FileInputStream(file)));
                    }

                    @Override // def.abd
                    public long getSize() {
                        return file.length();
                    }

                    @Override // def.abd
                    public ByteBuffer asByteBuffer() {
                        try {
                            return ByteBuffer.wrap(s.this.q(new FileInputStream(file)));
                        } catch (IOException e) {
                            throw new RuntimeException(e);
                        }
                    }
                });
            }
            i++;
            j = c;
            aVar = null;
        }
        this.baT.setLanguage(agz.dh(str));
        this.bfP.lW(bfO);
        this.bfP.lX(bfO);
        if (this.bfQ) {
            this.bfP.lY("image/png");
        } else {
            this.bfP.lY("");
        }
        this.baO.b(this.bfP);
        this.baT.ai(30000L);
        this.baT.dI(SupportMenu.USER_MASK);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public byte[] q(InputStream inputStream) throws IOException {
        byte[] bArr = new byte[8096];
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        while (true) {
            int read = inputStream.read(bArr);
            if (-1 != read) {
                byteArrayOutputStream.write(bArr, 0, read);
            } else {
                return byteArrayOutputStream.toByteArray();
            }
        }
    }

    @Override // def.abf
    public uk Dk() {
        return this.baO;
    }

    @Override // def.abf
    public long[] JZ() {
        long[] jArr = new long[this.bcU.length];
        for (int i = 0; i < jArr.length; i++) {
            jArr[i] = (this.bcU[i] * this.baT.CE()) / 1000;
        }
        return jArr;
    }

    @Override // def.abf
    public abg Ka() {
        return this.baT;
    }

    @Override // def.abf
    public List<abd> JY() {
        return this.aNE;
    }

    @Override // def.aay, def.abf
    public us JM() {
        return this.baU;
    }

    /* compiled from: SMPTETTTrackImpl.java */
    private static class a implements NamespaceContext {
        private a() {
        }

        /* synthetic */ a(a aVar) {
            this();
        }

        @Override // javax.xml.namespace.NamespaceContext
        public String getNamespaceURI(String str) {
            if (str.equals("ttml")) {
                return "http://www.w3.org/ns/ttml";
            }
            if (str.equals("smpte")) {
                return s.bfO;
            }
            return null;
        }

        @Override // javax.xml.namespace.NamespaceContext
        public Iterator getPrefixes(String str) {
            return Arrays.asList("ttml", "smpte").iterator();
        }

        @Override // javax.xml.namespace.NamespaceContext
        public String getPrefix(String str) {
            if (str.equals("http://www.w3.org/ns/ttml")) {
                return "ttml";
            }
            if (str.equals(s.bfO)) {
                return "smpte";
            }
            return null;
        }
    }
}
