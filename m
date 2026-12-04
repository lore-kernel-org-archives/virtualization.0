Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397122;
	b=PiqeLEogWuFoqi3Sl8UDhn3VTmBPpb9mW8n51BX1fBTjqdAh6F2MM72tn5s2Tu6RTu3L
	 +HRgDPQLuP3UPQFQmyDhXmpZN5+JEx/bS1NxA4QEFu/zYEa2dg0255Q+1WbN7/vjJ40ti
	 r3loIxST9VKC/j5VXJpEJP/icyWlZ3I/Va7uA/NWf3JdqKKHf/1cTDmZHkfn/9yLnQDGS
	 SbwFcbXC+2eP1yntDSSr5yIuowsMSF+/8QXwdvdgwGM9mhvbQvFzigqAYNYdCjhJf8A/O
	 VscQN+czxRQTXMV/JePceMi39WSwSHqXEVPBC2eMclbWwmc1OqHWgiZS3EDRSt1iz7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=maKflaiPp/YK1JfzITWg8f5N71eYZK+7tr9+lBawIHo=;
	b=M+vqa2sPtTpdYbnrIBO/mI2CNVE87dwD4sktH8dX/wRvM0ZsSOGKPUOe1IaCjHP3Dpd2
	 m3ZJKAyVmCkqNfsWf6qVNpscW75l4l0irf/zpZLUaLlCph6wAhXkPeQVZ6/y3l5uPa1Di
	 UY4nUn2nilCIbJ8BucLiXIuWXMIAtfrkCDEatFBN/vf7lC1cyFyS5Y+ztdKy0C/2CcnIl
	 6Y4skO2zdOosQxs1R9KYMeDunztk2tCBkVjElgIRwecbJ22474MDXAxIthQLcyH1jvdA+
	 ZGc7KJr716ah0hEE2aRzpxnwjwqic8aA6HpxQ+p77Fy0Kr882T/g3CJLw5JEA5ZXOdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLu6Bn+J;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E091606A683
	for <virtualization@lists.linux.dev>; Fri,  4 Dec 2026 15:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E091606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLu6Bn+J
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f05b465cd1so7871075ad.3
        for <virtualization@lists.linux.dev>; Fri, 04 Dec 2026 07:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397122; x=1797001922; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=maKflaiPp/YK1JfzITWg8f5N71eYZK+7tr9+lBawIHo=;
        b=jLu6Bn+JEPkcGgjbih76lApB84fLGZ62ega0edF6Po0qleBrzOMUOpH5dZKJ38vnTl
         1xtqDcNsbfUMJtQMHcHwAUZUiGdODtgXs5n451pcVFr/JtjYfLG6fCP7V2ciGLn03c8T
         ojFPXhoZWpzbF90png02+gTvk+uax+eJgDEb/x76VAuwwp/nxDnH31AOqImm8DbCsOSO
         Af00LbYRJ0eux1gpkiY+e/4Y9e88/fH7rwyUdJeeOoiNzKimofHMif667anCuZfW1hQM
         QMCvCdLMt3CieUtafwoGVjkd6QN9LOyw+OBknkcDIvuQMhrZQo9MZMdy4e6EyifIUlUj
         Rf0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397122; x=1797001922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=maKflaiPp/YK1JfzITWg8f5N71eYZK+7tr9+lBawIHo=;
        b=m389BFJuaTj0JuxHUfFK1Sn8QStpGMFQgdaURW9zUB7c/iL54k78eo7r9erPlUjMOL
         PGaa8PgHBLSC1qKZ7lTHMKPcRkmCsUVQmEE09QbxaMq9NALlU3Wa4qbioxDkG7hrV9o7
         XE5P25L6R2KvyGZfgt8SsXs6HznmrlO924Tq6IpzHDjSSmKFbI7VyhQ03r339V1geEbk
         eRVG1d3SumUvINsBBOiqjtpyw8O0XsD0icbUueJkcLAF44vxA+UnNCBNpqkkb6xq2YTh
         NMbpnzDKV2a9O9bJie4pKZ0Eag/ulB8U29i1iNyZ9Vw4UDKZDDh/YMpgDXg3GX+hjG8n
         TLkg==
X-Forwarded-Encrypted: i=1; AL+hErH80YsSp73+uQ6PnPjoRGMw6pblrQcMUTzzSPHDVfCGvUOCYmY+LCzrfz0SjmQNCA8pWzByay3MwUZrMDTsRA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFSp7EepdA0mvRN5ng3oIQVbId8I2COy5TjRc/k3cjRxYFMAZsK
	f8Ddffzh+0/3Sc+mouThJQJyGu5leTe1voABofkFjM2YxFEBoRQbpycQ
X-Gm-Gg: AZFdTZfOvpA1PYfkWTXI+rkggC/ZUJmzoXijsCGbT1ui96TBOp0Y7fufCIELvJGpndR
	pmMdpVPrjQIt8JXr8Z1aNMj5rEDXw4xrc27T/NZQRNk15GiS7+HXETJeKltJkg0W2vAmqe/aKlh
	GUFFXh9UX/z1tCrmva5ux0vy6tm62nnzDX5wLcjZx4EddUqcSucFbTCyfUuzl3cxh5Fwtno5Gv5
	EEdhD5AA9x86iup50V0SX+tc2JCtwfyktlMx4ER5xZ57uIi0RzzbvnTWmhEDifIiZweCMB/Qbqy
	dXabJueVTp8R1fjWcENblGCwuqMgVn9lylikO45TjVVHiOGKn030PAv3FSXUla0JBYWch2YO3Mi
	Tyf7VkYElrq+rscMj41f9IvVER+ZHwOCpa11mA7xGvJ2d04TNiPRKjdkht0RRoi0RgtFlcXX2tv
	0QaKnSw57Kh2cPeeQgJc95SqP6xfCkDlTjymqxRd9ExlBiiHASLf5AB4QCMzYDcGRGNmGOL5Sj4
	EuyQin4K3WF+FewyE6aWBGx/UGrgLeDartc97nNnYWVcxvrHoDx2UkgpjxgpttCzw7dIZaQ53Sb
	iUI4nCGl07rh0SqwDBGQNSfnV82Vnvb2CkOi9xFskbVZPSQsOA==
X-Received: by 2002:a17:902:cece:b0:2ed:379:1592 with SMTP id d9443c01a7336-2f1ba1a1933mr23493385ad.26.1796397121196;
        Fri, 04 Dec 2026 07:12:01 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7964777sm14078995ad.67.2026.12.04.07.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:12:00 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia Jia <physicalmtea@gmail.com>
Subject: [PATCH net-next v7 1/2] vsock/virtio: split socket lookup from locked RX processing
Date: Fri,  4 Dec 2026 15:11:02 +0000
Message-ID: <20261204151103.113676-2-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204151103.113676-1-physicalmtea@gmail.com>
References: <20261204151103.113676-1-physicalmtea@gmail.com>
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

Split virtio_transport_recv_pkt() so socket lookup is separate from
processing that occurs while holding the socket lock. This prepares the
receive path to retain a looked-up socket across multiple packets in a
later change.

Keep virtio_transport_recv_pkt() on its existing per-packet locking path.
Pass the caller-provided network namespace to the locked helper so reset
handling retains its existing semantics. Preserve source validation and
failure handling.

Signed-off-by: Jia Jia <physicalmtea@gmail.com>
Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
---
 net/vmw_vsock/virtio_transport_common.c | 132 ++++++++++++++----------
 1 file changed, 78 insertions(+), 54 deletions(-)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index f225f53ed4bab..bebf63115b263 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -1774,6 +1774,80 @@ static bool virtio_transport_valid_type(u16 type)
 	       (type == VIRTIO_VSOCK_TYPE_SEQPACKET);
 }
 
+static struct sock *
+virtio_transport_find_socket(struct sockaddr_vm *src,
+			     struct sockaddr_vm *dst, struct net *net)
+{
+	struct sock *sk;
+
+	sk = vsock_find_connected_socket_net(src, dst, net);
+	if (!sk)
+		sk = vsock_find_bound_socket_net(dst, net);
+
+	return sk;
+}
+
+/*
+ * The caller holds sk's socket lock.
+ */
+static void
+virtio_transport_recv_pkt_locked(struct virtio_transport *t,
+				 struct sk_buff *skb, struct sock *sk,
+				 struct net *net)
+{
+	struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
+	struct vsock_sock *vsk = vsock_sk(sk);
+	struct sockaddr_vm src;
+	bool space_available;
+
+	vsock_addr_init(&src, le64_to_cpu(hdr->src_cid),
+			le32_to_cpu(hdr->src_port));
+
+	/*
+	 * The socket may have been closed or reassigned after lookup but before
+	 * its socket lock was acquired. Listener sockets have no assigned
+	 * transport.
+	 */
+	if (sock_flag(sk, SOCK_DONE) ||
+	    (sk->sk_state != TCP_LISTEN &&
+	     !vsock_check_source(vsk, &t->transport, &src))) {
+		(void)virtio_transport_reset_no_sock(t, skb, net);
+		kfree_skb(skb);
+		return;
+	}
+
+	space_available = virtio_transport_space_update(sk, skb);
+
+	/* Update CID in case it has changed after a transport reset event */
+	if (vsk->local_addr.svm_cid != VMADDR_CID_ANY)
+		vsk->local_addr.svm_cid = le64_to_cpu(hdr->dst_cid);
+
+	if (space_available)
+		sk->sk_write_space(sk);
+
+	switch (sk->sk_state) {
+	case TCP_LISTEN:
+		virtio_transport_recv_listen(sk, skb, t);
+		kfree_skb(skb);
+		break;
+	case TCP_SYN_SENT:
+		virtio_transport_recv_connecting(sk, skb);
+		kfree_skb(skb);
+		break;
+	case TCP_ESTABLISHED:
+		virtio_transport_recv_connected(sk, skb);
+		break;
+	case TCP_CLOSING:
+		virtio_transport_recv_disconnecting(sk, skb);
+		kfree_skb(skb);
+		break;
+	default:
+		(void)virtio_transport_reset_no_sock(t, skb, net);
+		kfree_skb(skb);
+		break;
+	}
+}
+
 /* We are under the virtio-vsock's vsock->rx_lock or vhost-vsock's vq->mutex
  * lock.
  */
@@ -1782,9 +1856,7 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
 {
 	struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
 	struct sockaddr_vm src, dst;
-	struct vsock_sock *vsk;
 	struct sock *sk;
-	bool space_available;
 
 	vsock_addr_init(&src, le64_to_cpu(hdr->src_cid),
 			le32_to_cpu(hdr->src_port));
@@ -1808,13 +1880,10 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
 	/* The socket must be in connected or bound table
 	 * otherwise send reset back
 	 */
-	sk = vsock_find_connected_socket_net(&src, &dst, net);
+	sk = virtio_transport_find_socket(&src, &dst, net);
 	if (!sk) {
-		sk = vsock_find_bound_socket_net(&dst, net);
-		if (!sk) {
-			(void)virtio_transport_reset_no_sock(t, skb, net);
-			goto free_pkt;
-		}
+		(void)virtio_transport_reset_no_sock(t, skb, net);
+		goto free_pkt;
 	}
 
 	if (virtio_transport_get_type(sk) != le16_to_cpu(hdr->type)) {
@@ -1828,53 +1897,8 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
 		goto free_pkt;
 	}
 
-	vsk = vsock_sk(sk);
-
 	lock_sock(sk);
-
-	/* Check if sk has been closed or assigned to another transport before
-	 * lock_sock (note: listener sockets are not assigned to any transport)
-	 */
-	if (sock_flag(sk, SOCK_DONE) ||
-	    (sk->sk_state != TCP_LISTEN &&
-	     !vsock_check_source(vsk, &t->transport, &src))) {
-		(void)virtio_transport_reset_no_sock(t, skb, net);
-		release_sock(sk);
-		sock_put(sk);
-		goto free_pkt;
-	}
-
-	space_available = virtio_transport_space_update(sk, skb);
-
-	/* Update CID in case it has changed after a transport reset event */
-	if (vsk->local_addr.svm_cid != VMADDR_CID_ANY)
-		vsk->local_addr.svm_cid = dst.svm_cid;
-
-	if (space_available)
-		sk->sk_write_space(sk);
-
-	switch (sk->sk_state) {
-	case TCP_LISTEN:
-		virtio_transport_recv_listen(sk, skb, t);
-		kfree_skb(skb);
-		break;
-	case TCP_SYN_SENT:
-		virtio_transport_recv_connecting(sk, skb);
-		kfree_skb(skb);
-		break;
-	case TCP_ESTABLISHED:
-		virtio_transport_recv_connected(sk, skb);
-		break;
-	case TCP_CLOSING:
-		virtio_transport_recv_disconnecting(sk, skb);
-		kfree_skb(skb);
-		break;
-	default:
-		(void)virtio_transport_reset_no_sock(t, skb, net);
-		kfree_skb(skb);
-		break;
-	}
-
+	virtio_transport_recv_pkt_locked(t, skb, sk, net);
 	release_sock(sk);
 
 	/* Release refcnt obtained when we fetched this socket out of the
-- 
2.53.0

