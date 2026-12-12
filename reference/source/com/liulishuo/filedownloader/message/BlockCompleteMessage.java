package com.liulishuo.filedownloader.message;

import def.apf;

/* loaded from: classes.dex */
public interface BlockCompleteMessage {
    MessageSnapshot Uy();

    public static class BlockCompleteMessageImpl extends MessageSnapshot implements BlockCompleteMessage {
        private final MessageSnapshot bzC;

        @Override // com.liulishuo.filedownloader.message.b
        public byte RN() {
            return (byte) 4;
        }

        public BlockCompleteMessageImpl(MessageSnapshot messageSnapshot) {
            super(messageSnapshot.getId());
            if (messageSnapshot.RN() != -3) {
                throw new IllegalArgumentException(apf.h("can't create the block complete message for id[%d], status[%d]", Integer.valueOf(messageSnapshot.getId()), Byte.valueOf(messageSnapshot.RN())));
            }
            this.bzC = messageSnapshot;
        }

        @Override // com.liulishuo.filedownloader.message.BlockCompleteMessage
        public MessageSnapshot Uy() {
            return this.bzC;
        }
    }
}
