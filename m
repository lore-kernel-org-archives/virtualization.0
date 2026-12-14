Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269783;
	b=iKafcHaTGJg+PjAd2dTLGGpnPPLSLR7Ful2Rw2+59MI7ac1M/bJjDXYkwBTjz9xrey5s
	 ja4LjGyOnZXfZFaXz0JeIxAP6qvaNpxZV5yuDZE/JnWwlv5n/Af4QiQne6AooH4BZ0d/y
	 NnJwCMdKDG/t5g/GbQJA4bfDWHGUPdizoz873BekrtlLDUI7bMjTLwHOwtLccLtKUSwyp
	 I6EOc6VpsqxHXJKtDoEMWLSNiM/35czhFKjRVtLj7iE1qfTFA7THatf3dUD7FSUv0gNzV
	 gWwo3H8LYx9RhZXV67NusUYC2UqkEMHfzUdfi0X+wyuljdgkl4uHEta7BELmWlsrCNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269783;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VqqI8dtCElJn7SWK+FGqraP0gLK1C3MFtszUSLqYCN0=;
	b=Qk7pGqOuQSV0oT0lhdsSLe7fnL07mpu3zyUETwHa5kFQTzrr8pSBlvjRnExCltbXNGNT
	 HbGrzpuCY4Vfj6uNt7/M0g+sQIvh91qz7yEpWFbf2zzk7bkoeDZ85wgp2sQJRFnU283Kb
	 CNnYg39SislzMv/giUU10b+kgnkLL/CxzLt2luqLT5032ypDhbKrCqJdhBbOLEWbmqtY6
	 BB543+jmY6WToeNWSoE2cae+1/rUKljhxAF0mCyLcav7DYICmkc1dRD92zqgG8IMrt5nV
	 YqapoQyqm1oR5wJ02sSQYVHYo35UcqlLrJ/3jumjDsmi+a86vwI1YtTy03Usi7YfrGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejJGBzuO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 321D4606A329;
	Mon, 14 Dec 2026 17:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejJGBzuO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797269782;
	b=wQVybAGNdi2uVc0G7yi9sdzel5BH+jUvSkHItFx7d5lBXvh1x+qlUFApppvN8aGykfxp
	 cxEq1hiMthwFmshQlb3YRKsTbCivnNug6crrj2I5VEuRWKP+AXpm3cbJMFn5eK1DiUH2v
	 zy1t3v9tQBzqSSA9aBFMU06l7WzJpgkXAuSIK/UthOeEtZ4+A6yzJyD1X4+oXJ0bQc5EG
	 0YAzyyDcSImY6FWPFKqPgy/q1K53eXnUdaCO4GCBw9CFLWYUiMYTyg7StmKzTREnjko/p
	 jIkGXPmHJ7y0wIIZIkxq+gdw8JPkWWhx7MfFaT35a9cCV290rQDQ6nhvvNBqo2p6tSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797269782;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VqqI8dtCElJn7SWK+FGqraP0gLK1C3MFtszUSLqYCN0=;
	b=yGyIQZ0NaGl5/he3E/2Eay38ky8nXqdhYyh2xY5fnI1qQJTw8RTVE+mk+cQlkhApLxZO
	 S4BgcJln+s331gcVwxIFDfBJ9LTAKijluCazxCEwo9lX/chhGLlYIAo7l6IMiw6c+7Fcf
	 Eno3Y6zrMoV6dcZ/PL71AFjzG3M/qZo4NplCp9fPwD82G6lw6dOefmIxoOQiI+IMNexdR
	 1/rH5rpGx6x2AohS88jRCkAroZchjFiHW/CfxKTzQaL6lHWNjfWVwJscvzpHA+U2AK71l
	 rjeLGMqcODc/056n53b056PLNUthacaVZ4GKcpfXe0FvWOEqMBoKMhBlyFakDoVQktw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 65F1B1F0156C;
	Mon, 14 Dec 2026 17:36:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269782;
	bh=VqqI8dtCElJn7SWK+FGqraP0gLK1C3MFtszUSLqYCN0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ejJGBzuOnsZF24rh7JPmD7kUNAxtgloJwliGm3EoVLp/WFpOhLebtGoZlJ+USEdKF
	 0Vqv2y2rc4sKHoX5+zvN8lVxeTv2cDkthUO5Hpmwe1nEYI1DP1qGXivK4s6mmnztFo
	 FHm36LWiy8DB093/MpyNtlWwDdZjHOXBy30W63ER0+4NCszISeguGEddY1C82DrY/J
	 9e6gcQPCt/VSgKv3vaHkbc1B261suisg6f79Opsmnhuc7AGH2RFOOG/Cm2ZzyO5nmK
	 aMT1/oZG1ZuRL1POQkuXhQiNC/Vftc5UFi999V9OxqxWL8DKO/sG5xahYjs04D9H2D
	 CCLlClM4cYseA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E601653CAD;
	Mon, 14 Dec 2026 17:36:20 +0000 (UTC)
From: Jonathan Bastari Thamrin via B4 Relay <devnull+thamrinjonathan.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 00:36:03 +0700
Subject: [PATCH net v3 4/4] vhost/vsock: account guest TX skbs to the
 device owner's memcg
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-vsock-l2-v3-4-5baf349c006b@gmail.com>
References: <20261215-vsock-l2-v3-0-5baf349c006b@gmail.com>
In-Reply-To: <20261215-vsock-l2-v3-0-5baf349c006b@gmail.com>
To: Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Claudio Imbrenda <imbrenda@linux.ibm.com>, Cindy Lu <lulu@redhat.com>, 
 virtualization@lists.linux.dev, kvm@vger.kernel.org, netdev@vger.kernel.org, 
 Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797269778; l=5584;
 i=thamrinjonathan@gmail.com; s=20261102; h=from:subject:message-id;
 bh=jvTQc9qk1BpjTwCjwQnfJef+rQIAEAqqIsf9sXbsMio=;
 b=uh81gcz8bL+OTwxkRNnR3OmaFSo1NQa+WNywoLd9mzUZuBChd9diaUd/lr9f9/qfzkrJvCkh9
 ytDSVmrOzqSDJ9oaLq5l346h+pow4VsTH3TDbek2mGYvhLYND+Cs0qk
X-Developer-Key: i=thamrinjonathan@gmail.com; a=ed25519;
 pk=mr0q5PZVaUIrv8WvTxIfK7QVcAiRSYI8hOByBQL1ZRo=
X-Endpoint-Received: by B4 Relay for thamrinjonathan@gmail.com/20261102
 with auth_id=1383
X-Original-From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
Reply-To: thamrinjonathan@gmail.com
Content-Transfer-Encoding: 7bit

From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

vhost_vsock_alloc_skb() allocates the skb for every packet the guest
sends with GFP_KERNEL. Data skbs stay on the host socket's rx_queue
until the host application reads them, limited only by the receiver's
buf_alloc, and are not charged to any memcg.

Allocate data packets (OP_RW, including empty ones) with
GFP_KERNEL_ACCOUNT. The allocation runs in the vhost worker, which is a
thread of the device owner (or, in kthread mode, runs with the owner's
memcg active after the previous patch), so the memory is charged to the
owner's memcg, usually the VMM's, matching the TX side. Control packets
are not queued and stay uncharged.

The allocation runs with the TX vq mutex held, so it must not reclaim
hard or invoke the memcg OOM killer there. Use __GFP_NORETRY and
__GFP_NOWARN. Since __GFP_NORETRY gives up early on high-order pages, a
linear skb larger than a page that fails is retried with order-0
frags, so fragmentation alone doesn't fail it.

If the charge still fails, the packet can't be delivered. Instead of
dropping it silently, reset the connection, as
virtio_transport_recv_connected() does when a packet can't be queued:
send an RST to the guest, and give the host socket an RST in place of
the data. The descriptor is completed as usual. The host application
sees this as a reset by the peer (end of stream), not ENOBUFS, since
that would need a new flag through the common receive path.

Fixes: 433fc58e6bf2 ("VSOCK: Introduce vhost_vsock.ko")
Cc: stable@vger.kernel.org
Reported-by: Bobby Eshleman <bobbyeshleman@meta.com>
Closes: https://lore.kernel.org/all/axyPnjL3LdXPtPBz@devvm29614.prn0.facebook.com/
Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
---
 drivers/vhost/vsock.c | 74 ++++++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 68 insertions(+), 6 deletions(-)

diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
index 9948cd2314c7a..d9ee9e1c7adfb 100644
--- a/drivers/vhost/vsock.c
+++ b/drivers/vhost/vsock.c
@@ -358,8 +358,49 @@ vhost_transport_cancel_pkt(struct vsock_sock *vsk)
 	return ret;
 }
 
+/* The payload of a guest data packet could not be charged to the device
+ * owner's memcg. Like virtio_transport_recv_connected() does when a packet
+ * cannot be queued, reset the connection instead of losing data silently:
+ * send an RST to the guest and hand the host socket an RST in place of the
+ * data. Only reply to correctly addressed packets, so a guest cannot make
+ * us send resets on behalf of another CID.
+ */
 static struct sk_buff *
-vhost_vsock_alloc_skb(struct vhost_virtqueue *vq,
+vhost_vsock_reset_nomem(struct vhost_vsock *vsock, struct virtio_vsock_hdr *hdr)
+{
+	struct virtio_vsock_hdr *rhdr;
+	struct sk_buff *skb, *reply;
+
+	if (le64_to_cpu(hdr->src_cid) == vsock->guest_cid &&
+	    le64_to_cpu(hdr->dst_cid) == vhost_transport_get_local_cid()) {
+		reply = virtio_vsock_alloc_skb(sizeof(*rhdr), GFP_KERNEL);
+		if (reply) {
+			rhdr = virtio_vsock_hdr(reply);
+			memset(rhdr, 0, sizeof(*rhdr));
+			rhdr->src_cid = hdr->dst_cid;
+			rhdr->src_port = hdr->dst_port;
+			rhdr->dst_cid = hdr->src_cid;
+			rhdr->dst_port = hdr->src_port;
+			rhdr->type = hdr->type;
+			rhdr->op = cpu_to_le16(VIRTIO_VSOCK_OP_RST);
+			virtio_vsock_skb_set_reply(reply);
+			vhost_transport_send_pkt(reply, vsock->net);
+		}
+	}
+
+	skb = virtio_vsock_alloc_skb(sizeof(*hdr), GFP_KERNEL);
+	if (!skb)
+		return NULL;
+
+	hdr->op = cpu_to_le16(VIRTIO_VSOCK_OP_RST);
+	hdr->len = 0;
+	hdr->flags = 0;
+	memcpy(virtio_vsock_hdr(skb), hdr, sizeof(*hdr));
+	return skb;
+}
+
+static struct sk_buff *
+vhost_vsock_alloc_skb(struct vhost_vsock *vsock, struct vhost_virtqueue *vq,
 		      unsigned int out, unsigned int in)
 {
 	struct virtio_vsock_hdr hdr;
@@ -395,10 +436,31 @@ vhost_vsock_alloc_skb(struct vhost_virtqueue *vq,
 	if (payload_len > len - sizeof(hdr))
 		return NULL;
 
-	/* Allocate only for the payload declared in the header. */
-	skb = virtio_vsock_alloc_skb(payload_len + sizeof(hdr), GFP_KERNEL);
-	if (!skb)
-		return NULL;
+	/* Allocate only for the payload declared in the header. Charge data
+	 * packets, including empty ones, since they can be queued on the
+	 * receiving socket. Control packets are not charged, as on the TX
+	 * side. The charge must not reclaim hard or OOM-kill in the owner's
+	 * memcg while we hold the vq mutex: if it fails, reset the connection.
+	 */
+	if (le16_to_cpu(hdr.op) == VIRTIO_VSOCK_OP_RW) {
+		gfp_t gfp = GFP_KERNEL_ACCOUNT | __GFP_NORETRY | __GFP_NOWARN;
+
+		skb = virtio_vsock_alloc_skb(payload_len + sizeof(hdr), gfp);
+		/* A linear skb can need a high-order page, which
+		 * __GFP_NORETRY gives up on early. Retry with order-0
+		 * frags so fragmentation alone doesn't reset the connection.
+		 */
+		if (!skb && payload_len > SKB_WITH_OVERHEAD(PAGE_SIZE))
+			skb = __virtio_vsock_alloc_skb_with_frags(VIRTIO_VSOCK_SKB_HEADROOM,
+								  payload_len, gfp);
+		if (!skb)
+			return vhost_vsock_reset_nomem(vsock, &hdr);
+	} else {
+		skb = virtio_vsock_alloc_skb(payload_len + sizeof(hdr),
+					     GFP_KERNEL);
+		if (!skb)
+			return NULL;
+	}
 
 	memcpy(virtio_vsock_hdr(skb), &hdr, sizeof(hdr));
 
@@ -572,7 +634,7 @@ static void vhost_vsock_handle_tx_kick(struct vhost_work *work)
 			break;
 		}
 
-		skb = vhost_vsock_alloc_skb(vq, out, in);
+		skb = vhost_vsock_alloc_skb(vsock, vq, out, in);
 		if (!skb) {
 			vq_err(vq, "Faulted on pkt\n");
 			continue;

-- 
2.56.0


