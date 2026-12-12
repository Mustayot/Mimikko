package com.googlecode.mp4parser.authoring.tracks;

import def.aay;
import def.abd;
import def.abe;
import def.abg;
import def.ach;
import def.ta;
import def.uj;
import def.uk;
import def.us;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.Collections;
import java.util.Date;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.SortedMap;
import java.util.TreeMap;

/* compiled from: Amf0Track.java */
/* loaded from: classes.dex */
public class d extends aay {
    private abg baT;
    SortedMap<Long, byte[]> bcs;

    @Override // def.aay, def.abf
    public List<ta.a> JJ() {
        return null;
    }

    @Override // def.aay, def.abf
    public long[] JK() {
        return null;
    }

    @Override // def.aay, def.abf
    public List<uj.a> JL() {
        return null;
    }

    @Override // def.aay, def.abf
    public us JM() {
        return null;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
    }

    @Override // def.abf
    public String getHandler() {
        return "data";
    }

    public d(Map<Long, byte[]> map) {
        super(ach.TYPE);
        this.bcs = new TreeMap<Long, byte[]>() { // from class: com.googlecode.mp4parser.authoring.tracks.d.1
        };
        this.baT = new abg();
        this.bcs = new TreeMap(map);
        this.baT.setCreationTime(new Date());
        this.baT.b(new Date());
        this.baT.ai(1000L);
        this.baT.setLanguage("eng");
    }

    @Override // def.abf
    public List<abd> JY() {
        LinkedList linkedList = new LinkedList();
        Iterator<byte[]> it = this.bcs.values().iterator();
        while (it.hasNext()) {
            linkedList.add(new abe(ByteBuffer.wrap(it.next())));
        }
        return linkedList;
    }

    @Override // def.abf
    public uk Dk() {
        uk ukVar = new uk();
        ach achVar = new ach();
        achVar.eh(1);
        ukVar.b(achVar);
        return ukVar;
    }

    @Override // def.abf
    public long[] JZ() {
        LinkedList linkedList = new LinkedList(this.bcs.keySet());
        Collections.sort(linkedList);
        long[] jArr = new long[linkedList.size()];
        for (int i = 0; i < linkedList.size(); i++) {
            jArr[i] = ((Long) linkedList.get(i)).longValue() - 0;
        }
        return jArr;
    }

    @Override // def.abf
    public abg Ka() {
        return this.baT;
    }
}
