Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810842;
	b=lGwfHcgnHZ/fB3FjSKoCZXOD5DxvzEpT4y2JPw0Sir9OOpgDE6FeW9c9RbuSeGO55TZo
	 bb35T7RmDQf8ZuVffzYmFK9XM7VTwUwJ4fFZB7elVdwlCWfJ3ekE38MnSv8ebRJXw/fMB
	 SwDp/nem2Fe9srj0jgJZSX/t61jClSNZNjp3UrcIS0m8Zfq6cG3jKzfL44Y4eXVC+ELIq
	 8uDA2Ahcp1+Y/njXXyEfG7InhhEy9Qi0oN91uhoXK4RH1H94tEsMl3yWBlBziZqjJ/P+E
	 4THVHsbAHGBeFzoa0qv98lnxGG2BqiNUOLcWJIKpMTsUo9Q4my6/JBDtOPNts87Rmxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RMwJNHnrCPSGP1/HMMN8I1TpD+zeCPGlr7hzyUDAncg=;
	b=OjgR9gOuUx0mhN5sWo5IIdN0kSw1NVose5AfqCXClncGO+X4r0A5P16CVI9pquUQc/MT
	 2J5AVeB1yTnM+STqPNX58gh+uVpWrTySmxtraFjc0VnhZKKRoxZdiwnmml1xO5KatX+9g
	 f9ao1etzzJLwefDEBW0sNB1AkukQzH7e9mYGuvKaClyBsiKJytnYwF64l93NAEkUumg7Y
	 IVG+4mXhnpHmDgYJdCTqCOAs6NsRdyuQx0mInqDAjTuVInniOcPMmIF7ii8h3cEc0PbpA
	 vd/UiBtGPyH1rws1OlgbD6I/m2rTgAXSsgIYJouSxGM4o62+ivZpneD+uv1KeSFGs1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OON9CpTz;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C702C606A684
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 13:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C702C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OON9CpTz
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f7470ce351so81017305ad.1
        for <virtualization@lists.linux.dev>; Fri, 01 Jan 2027 05:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810841; x=1799415641; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RMwJNHnrCPSGP1/HMMN8I1TpD+zeCPGlr7hzyUDAncg=;
        b=OON9CpTzis8or6XoLhfvmnneeif7dTVIQK/xbuPkt7r26WYyU5U/NKDUwqarqVUlCr
         bvTjcHSzscowJc311ezt4vss2S/dRQVg2jo+AvhiDLJBYbdgbVQtNr3WRTXTbF0ekhN9
         DzQfjGLg1E4SOictmc8q6mUO0qwoJix/iXLbC/lKa8PJ1aHMtyGx4uF/E8qGPsO/7jzS
         jSZqVjSSKtvl8/pb0r0eIe1DtDwo8Wo9sXO+7hjhEPUfnSc5uTmgiLvab+7wnfX6MR52
         lA57lsIK5c8LBdzro00524vHPR51oOBN1tQQF5vk1e96SPnyBcXk6J9wV3zfn93+x45l
         xS+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810841; x=1799415641;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RMwJNHnrCPSGP1/HMMN8I1TpD+zeCPGlr7hzyUDAncg=;
        b=Yb91R4inx0Qdoh1uBbQ2rSBeDDNuOdTIGAjqQiX73g4DBq0wGwIuraiEhCyZP/3vHH
         1ZkAiHihpXmJAqZQo5yfh/mC6zAlTPFi1c3yliUmWsC4Qqj857uHr9J31Eio9kjATk3u
         rSDQzcN1xKd4WjsXpTFhAOquLZX80Newug2bhCdXhVzzxf2vpbmYA1MuayLBtOiRqWgb
         u78hVW5iWnFWHbnhH2tg6oEtbaq37y/zrCxwFcOGxaavvHOaiQB5j1JRfbaT4cOnSVko
         2oASSAPK0ujII1LMbMO03qns1JQCM7+nOj5a6NPVb3TfYtebeiYlk5W+QrGYohodtlVn
         s9jg==
X-Forwarded-Encrypted: i=1; AL+hErF85FswbM9vXqEVXWO9h9W41H/nqJcq1emTgX83QxL0dS/sPZt5DTDXBBkcLTIDkltaq7uBoJSo5dKcMSqcLQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHke2GlPw1VvrvyPYmF4ic5LImW8xLYoW8jYYMPZN7YPrXdMB4o
	J+j3QM3WGdc1Iv2IUKqLwiDjw6cB8MdaBuMTSEvPjTb88FYA5zzPIhXMtMP1nw==
X-Gm-Gg: AZFdTZecPYsUOQed3A8GZWE0wmhCeMSRnATXSmJm87qyfFSKAGSEfE65s2jl97lrl1T
	fYcicxlgAn8KZmJMeuvqIq+VUe90thT+5lw+KBjcpZM2xlGhcz/LQDcW0FwgSC2zNeFEdDXRTJI
	/Z/C6jzfit9W9b6riKvjdTkc6Q4XgaFm4MyZNe2Trg/yRI6tE/v4OaeoYwmlSM8sOpY236RBrL/
	lXDMglGcnoCSP9pVUTz9BYI1LAQ8uG5mst5rx4fSuChnMJLhi1VwAx8fEtVp82QSU83KJMYrDLL
	/xfO9B8qDqfDE6z5c9XSVdBoe40QZv940jdo9HiCU4wcLgTFFjZdI3y1/vbSkArVEVBtIuyXzhO
	azjRIkLtn7fAyMfG1nVvMLhfTD21MhwAy/8ncQCvWXA4/wch/VEMCF9qHq4QFX1HPsV7ijfqQ4f
	t4Oww6Gla5C3H6EXfzAJmJ75yQx/aJlm7W1kXdlaA8dNaPuP6l89j4ueWpht/kmWFVJXzHs5Cf3
	hrKyMrt0NpeBMC1tXkIwAa4B0MilbVsLK2G7hvh4ZgO0fjLaSH2jXURxwcCUinHWDxkROCJalRT
	Ngipq7iiGk27I2t4CwFiLrALPQBcMNn/cSN8he0/Elcr6UA=
X-Received: by 2002:a17:902:db0a:b0:2f7:6018:ee85 with SMTP id d9443c01a7336-2f771b06aa4mr271350395ad.0.1798810840900;
        Fri, 01 Jan 2027 05:40:40 -0800 (PST)
Received: from dbg-srv ([188.253.12.30])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7e3ea3a54sm144800365ad.66.2027.01.01.05.40.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:40:40 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefano Garzarella <sgarzare@osdev.it>,
	Bobby Eshleman <bobbyeshleman@meta.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net] vsock/virtio: trim consumed offset bytes in read_skb()
Date: Fri,  1 Jan 2027 13:40:09 +0000
Message-ID: <20270101134009.45637-1-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A partial SOCK_STREAM read advances VIRTIO_VSOCK_SKB_CB(skb)->offset
without changing skb->data or skb->len. If the socket is then added to
a sockmap with an SK_SKB verdict program, a later data packet triggers
virtio_transport_read_skb(). It passes the full skb to
sk_psock_verdict_recv(), which ignores the vsock offset. With SK_PASS,
a 100-byte packet with 40 bytes already read is delivered as 100 bytes
instead of the remaining 60.

Commit a463f55c791b ("vsock/virtio: account only unread bytes in
read_skb()") fixed rx_bytes accounting for this case. The skb passed
to recv_actor() still contains the consumed prefix.

Trim the consumed prefix before calling recv_actor(). The prefix can
extend into page fragments, so skb_pull() is not sufficient. pskb_pull()
may allocate memory to linearize bytes that are about to be discarded.
Trim both linear data and page fragments in place, including zerocopy
skbs.

Fixes: 0df7cd3c13e4 ("vsock/virtio/vhost: read data from non-linear skb")
Link: https://lore.kernel.org/all/179172875205.434549.8636973340087490564@kernel.org/
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
Hi Stefano, Bobby,

Sashiko pointed out this bug while reviewing my earlier vsock
optimization series. Since it affects sockmap, I'd like to fix it before
continuing the work to reduce CPU cycles.

Thanks,
Jia

 net/vmw_vsock/virtio_transport_common.c | 54 ++++++++++++++++++++++++-
 1 file changed, 53 insertions(+), 1 deletion(-)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 1e762a4..ae59ad2 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -11,6 +11,7 @@
 #include <linux/sched/signal.h>
 #include <linux/ctype.h>
 #include <linux/list.h>
+#include <linux/skbuff_ref.h>
 #include <linux/virtio_vsock.h>
 #include <uapi/linux/vsockmon.h>
 
@@ -1921,6 +1922,50 @@ int virtio_transport_purge_skbs(void *vsk, struct sk_buff_head *queue)
 }
 EXPORT_SYMBOL_GPL(virtio_transport_purge_skbs);
 
+/*
+ * RX skbs are neither shared nor cloned and have no frag_list.
+ * The consumed offset does not exceed skb->len.
+ */
+static void virtio_transport_skb_trim_head(struct sk_buff *skb, u32 offset)
+{
+	struct skb_shared_info *shinfo;
+	u32 headlen = skb_headlen(skb);
+	int i, k = 0;
+	u32 eat;
+
+	if (offset <= headlen) {
+		__skb_pull(skb, offset);
+		return;
+	}
+
+	if (headlen) {
+		__skb_pull(skb, headlen);
+		offset -= headlen;
+	}
+
+	shinfo = skb_shinfo(skb);
+	eat = offset;
+	for (i = 0; i < shinfo->nr_frags; i++) {
+		u32 size = skb_frag_size(&shinfo->frags[i]);
+
+		if (size <= eat) {
+			skb_frag_unref(skb, i);
+			eat -= size;
+		} else {
+			shinfo->frags[k] = shinfo->frags[i];
+			if (eat) {
+				skb_frag_off_add(&shinfo->frags[k], eat);
+				skb_frag_size_sub(&shinfo->frags[k], eat);
+				eat = 0;
+			}
+			k++;
+		}
+	}
+	shinfo->nr_frags = k;
+	skb->data_len -= offset;
+	skb->len -= offset;
+}
+
 int virtio_transport_read_skb(struct vsock_sock *vsk, skb_read_actor_t recv_actor)
 {
 	struct virtio_vsock_sock *vvs = vsk->trans;
@@ -1928,6 +1973,7 @@ int virtio_transport_read_skb(struct vsock_sock *vsk, skb_read_actor_t recv_acto
 	struct virtio_vsock_hdr *hdr;
 	struct sk_buff *skb;
 	u32 bytes_read;
+	u32 consumed;
 	u32 pkt_len;
 	int off = 0;
 	int err;
@@ -1947,10 +1993,16 @@ int virtio_transport_read_skb(struct vsock_sock *vsk, skb_read_actor_t recv_acto
 		vvs->msg_count--;
 
 	pkt_len = le32_to_cpu(hdr->len);
-	bytes_read = skb->len - VIRTIO_VSOCK_SKB_CB(skb)->offset;
+	consumed = VIRTIO_VSOCK_SKB_CB(skb)->offset;
+	bytes_read = skb->len - consumed;
 	virtio_transport_dec_rx_pkt(vvs, bytes_read, pkt_len);
 	spin_unlock_bh(&vvs->rx_lock);
 
+	if (unlikely(consumed)) {
+		virtio_transport_skb_trim_head(skb, consumed);
+		VIRTIO_VSOCK_SKB_CB(skb)->offset = 0;
+	}
+
 	virtio_transport_send_credit_update(vsk);
 
 	return recv_actor(sk, skb);
-- 
2.53.0
