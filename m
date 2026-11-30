Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028739;
	b=o0U4NaI/Ci9kqZibH1yfcZDwUk/sdR7yvoufPyFdHDqk03De0G7MFCbiOkhIi2EbDhoJ
	 eYhBgRpnxgGHDMieJi9vBFPatlDflsCJykq29Qpois6Cyv/yowwkUBZ7oJjEnZIFqOTMI
	 79XJu7eV2Bdl6qQ4NKBG0acEDeGMnDz9Vptw4Zgdx0QdEOLrR8TMEIloIr+lQj/1/FeO5
	 0C/woGZDF+M/Y4VShO15oLzMHunY8rYXOSnqWfjnJhRRvTpZE5QNwq5F9CrcgkXUXcXEo
	 Nsbd5mElWIBz7pQNqsV8+Eds3aH156Yu6G4rpB0p/DSoNtIbb/OKJvjkqPWQ0jEhoxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028739;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=KNrnj4+ZROXjstopjHZbpT1F+ndyD9fa/vEbvTY8ntw=;
	b=PeLY8KTc7xfNid230zyD4iOIeb3mkk75Tp9stczgTKwqgQWJW/2t29Wa4R51Oa0Xy/xR
	 Qh2jbHUI4hRoxTxpaVVfSUhpbDROKJKDoHghk+24qNDTKCVjdIK4QFbLqA5PCtaFzDi5e
	 XvnBMS7rbotp1jSaHDXYOuENMeQRJFJjpj4VC/sXs1vnXnkc8p6SuSMe/pttZ3n7onotA
	 PpCmffcevwnxBVFoommo1ZWie+13qvnEgvxlC/ZChO+2Qdb69SUphGsrYLQedA5ciIuDU
	 YUssvgqsmOqc+Ln5t1vQjjy7I/ZJHzBl+mmjf5FlcqRwsjdp2gLu2aOCHDhXu8dBqFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=mkTLrbEn;
	arc=none smtp.remote-ip=220.197.31.9
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CABC606A320
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 08:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CABC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=mkTLrbEn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=KNrnj4+ZROXjstopjHZbpT1F+ndyD9fa/vEbvTY8ntw=;
	b=mkTLrbEn2LgO+8+oNaWuTMKhnUyw6v7XqlblTCQ4nJlwRFa+hq+I3isp7VYkdX
	+f3prKE5u/Ldx8NIDsbv/TOYUZEQvYSvttZ9XVeJdtutlm/tzAd69LSbRALhFwra
	npgOKPK9TNkqxVie1AnZj6GS8sW/Yv10i9ZIsn+j/vkhQ=
From: Bilal Hashim <AeeSec@126.com>
To: Stefan Hajnoczi <stefanha@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 "Eugenio Perez" <eperezma@redhat.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] vhost/vsock: wait for RCU grace period before rehashing CID
Date: Mon, 30 Nov 2026 16:52:07 +0800
Message-ID: <179602872770.13688.17108715679213800277@126.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:QCkvCgAHGAo3OQ1reA+OEQ--.58894S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGw15ZF13tr4kWF48WFyUJrb_yoW5WFW3pr
	yYk3s3tw47JF1j93WfAr47JF1UGwn5Ary7Xr97W3Zayr48Kr1j9rZFga4FkFnrtFZ7XFyr
	JrsrKF15C34jyaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UGeHDUUUUU=
X-CM-SenderInfo: 5dhh2vbf6rjloofrz/xtbBrBh6FWsNOTjiGQAA3H

In vhost_vsock_set_cid(), when a vhost_vsock instance already has a CID
assigned, hash_del_rcu(&vsock->hash) is immediately followed by
hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid) without
waiting for an RCU grace period.

Reusing an hlist_node that was just removed with hash_del_rcu() overwrites
its next pointer while concurrent RCU readers in vhost_vsock_get()
(called from vhost_transport_send_pkt(), vhost_transport_cancel_pkt(),
vhost_vsock_reset_orphans(), etc.) may still be traversing that bucket.
This can cause RCU readers to:
- jump to another hash bucket or terminate early, missing unrelated active
  vhost_vsock instances (for example causing vhost_vsock_reset_orphans()
  to reset healthy connections or vhost_transport_send_pkt() to return
  -ENODEV); or
- loop indefinitely inside an RCU read-side critical section (RCU stall /
  soft lockup) when two instances in the same bucket are repeatedly
  rehashed via VHOST_VSOCK_SET_GUEST_CID.

Fix this by returning early when the CID is unchanged, calling
synchronize_rcu() after hash_del_rcu() before modifying vsock->guest_cid
and re-inserting into vhost_vsock_hash, and annotating concurrent accesses
to vsock->guest_cid with WRITE_ONCE()/READ_ONCE().

Found by manual code inspection.

Fixes: 433fc58e6bf2 ("VSOCK: Introduce vhost_vsock.ko")
Cc: stable@vger.kernel.org
Signed-off-by: Bilal Hashim <AeeSec@126.com>
---
 drivers/vhost/vsock.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

--- a/drivers/vhost/vsock.c
+++ b/drivers/vhost/vsock.c
@@ -78,7 +78,7 @@ static struct vhost_vsock *vhost_vsock_g
 
 	hash_for_each_possible_rcu(vhost_vsock_hash, vsock, hash, guest_cid,
 				   lockdep_is_held(&vhost_vsock_mutex)) {
-		u32 other_cid = vsock->guest_cid;
+		u32 other_cid = READ_ONCE(vsock->guest_cid);
 
 		/* Skip instances that have no CID yet */
 		if (other_cid == 0)
@@ -572,7 +572,7 @@ static void vhost_vsock_handle_tx_kick(s
 		hdr = virtio_vsock_hdr(skb);
 
 		/* Only accept correctly addressed packets */
-		if (le64_to_cpu(hdr->src_cid) == vsock->guest_cid &&
+		if (le64_to_cpu(hdr->src_cid) == READ_ONCE(vsock->guest_cid) &&
 		    le64_to_cpu(hdr->dst_cid) ==
 		    vhost_transport_get_local_cid())
 			virtio_transport_recv_pkt(&vhost_transport, skb,
@@ -856,10 +856,17 @@ static int vhost_vsock_set_cid(struct vh
 		return -EADDRINUSE;
 	}
 
-	if (vsock->guest_cid)
+	if (vsock->guest_cid == guest_cid) {
+		mutex_unlock(&vhost_vsock_mutex);
+		return 0;
+	}
+
+	if (vsock->guest_cid) {
 		hash_del_rcu(&vsock->hash);
+		synchronize_rcu();
+	}
 
-	vsock->guest_cid = guest_cid;
+	WRITE_ONCE(vsock->guest_cid, guest_cid);
 	hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid);
 	mutex_unlock(&vhost_vsock_mutex);
 

