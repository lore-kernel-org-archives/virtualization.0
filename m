Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827982;
	b=Wp849iy8Sw7uhWrwIP6JVryyz7XwTd+s0D8dw8Q+BEq4IzcRn8L9cQijDnHnu+prnLNh
	 DUZLouVt+CeEbtj7F/dwuPAtftKY4Ch4kHipnc7b2+3hVaW7WFi96xTKrWNlJ5Ni459tI
	 nEWMEe7wgvIiScHsRTnQRqltgzzUSC1tQdyEjMDiqdzkKUqer3V6tlWtcD4/9oMA5SIHG
	 dkm8fyJsejY2pbB6xvnVoiImxdSF4GXqwOXNw7e0yca5FN2T4dN+PzhE5eNSZba06QC7X
	 jK0c4t2s1FgGPhe23o+BNOCue4j/9FvwSfdY9MoED2G67msjNGDImKh/qPbbVBfNu2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=maKflaiPp/YK1JfzITWg8f5N71eYZK+7tr9+lBawIHo=;
	b=eA/iqlIefXOmr4k5VXWc7itEPf2WB31EHGBq5IZ6bgNJ0FrS5q33dvQsnFWfmhKLrziF
	 AGTEVPf8MLO9IPkNLSIlLA1r3XeS1+n6BOftopTuRpZ4hu3hahNP8VjeU8139qKXbNGVT
	 VgutnndHpxT0o3jLNqwnQgbqeUtxbTP8TwfSTcCn13lkCSnvtmvXzWXVM4iZ8trGods/U
	 kdxWkw7ojI4rzsj8JRDZ4Er6eU07qzjk9MV0jP5av1FtVbycZdqtujiaItZymKyJMp8Ny
	 0eI/0UKgha+PFuMtTeeUykkCdIcU7MclRMCnZARLSJB0IQQZJ/NpI+HU52XBL1eqhfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVC0tCsT;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7729560A260B
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 14:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7729560A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVC0tCsT
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1245475a91.0
        for <virtualization@lists.linux.dev>; Wed, 09 Dec 2026 06:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827981; x=1797432781; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=maKflaiPp/YK1JfzITWg8f5N71eYZK+7tr9+lBawIHo=;
        b=zVC0tCsToVS2WmWcRj2Yz+iEL1DN3Jq6Bsd13qab8mCBLtZsQdTX8QsccQQTD2M1c2
         DshH15JwGLV2vdGPDTNWhKzZkGLWaYxmC2qViQVZ3rP4GGt4OKQPVfhs75i2r6I+cL3I
         RKxLK4IX7tKXYZ7F+tA1O7fXCTU+wud+JWJgdZI2sK4Gnb5OJtNajw4rXLFu7p3f3MwT
         vGRjuexzGBfJoT1C4HEfq8ywOAXIS1N+1nDbdfqcsr8sB08EuEtFBB5/1LrcMBzzVyaE
         EAwtCaPHNx1VpMqyVzxZ3KO5NFsLd1BjOItn0c/PfwDUA360I8W4wXM/zbhr2BC99KBm
         XcKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827981; x=1797432781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=maKflaiPp/YK1JfzITWg8f5N71eYZK+7tr9+lBawIHo=;
        b=gHXBeDjJWP8B1ywgAUItaT7gVSbPgrs+39V1+eL6hwIo6MzlvgCo2HMbEsjs5anSz3
         tkB60u9G+8yov3mqxfW17qpM+ORb2ERRDc5fxOZViM6LofNVr3Defh0bJeQpFnoaMsT/
         7SHHUQ5E2/j7kMqFImeI+6ivZskfq6BsEdo97RLW8Pl+x6euTZOSG9BTpsCCgVeTcWS7
         6luKvxcORT68CMc7TR6P8++UVYrN76nId8jRu91l0eYX8f2TX871uGmxXJCOPM03XOE9
         AnsF/k5Gy3EsZbMJcJtF/+PlVV1bvV6kEzjmx+Nx9wDm+E2uK8FrOV4bVybJdg0gGUCL
         PJNw==
X-Forwarded-Encrypted: i=1; AL+hErGRuXE8+SjxEIgl/Q0/F2XOTdP8aisZCWladZtNiKGXi4rtfIqmC89VRyWrip/9ldq4HYgBSe/6hrt1koK7wA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHIJX5DkYKP7xP/SeKxIuXqdZHmlY5VB2HoPohkpzSdTuwweha+
	Etz8txi+1a98XZ+NnnOGbmPOpTzVmJouiE+4Q01ahaf6jWG2QQWCJeYQ
X-Gm-Gg: AZFdTZenHITeqg96mBPsz03hgKpiXJqDMuUOrg+9+MNLNnFvzczGBww3dbaS8tBLJ4e
	3oO5d/ieGwW7DXWY1vX2R/x1WHk8aBv4P7pcBAp2UlCNGHO6LcJKPyCedKkRSw4JgJjKTYcjWLJ
	4Id79cT9SBEg63m0bbA8sa4uG4Nc8fOVezic52KjZYqtjt78ovRq4YxqCG9GM7OoKynInZ7LLZO
	Vrex33LC645SAyidWNi7CtwrTc046D3mE0135egWNKv5jtoMsR0DDkslHcroUWUZSeKeK1pgFjh
	Fu9CTG39AEyA1qM9kfNSPTTBMDGowPogQXkRIS3MHCHeX4sBTt3PYAq/oZHwRU0B6HKrZesY82B
	jB1DHnkEEA+bQNrq6CQN275wyDQNtX7X4WbXYD64nofJ2/uCGLGUBmrHhezDXR7qR6sBjHhJ6Bm
	bWDIR6u4nq7to10PDXVgpfOTdFcW9X+W31CZjO+daGMA67Rho93fyL4vyQAiNCw9nBb02q3hdYV
	fiR8UrJu0DCAmSbzRipojuzv6Rt8BC0+lPFh5KoRaezKWs0WLEowWMaQkUDDnKcFCHjlLiyp5Oj
	K/SgJNnk0xJnhWEEoPQJBtDx7J/B
X-Received: by 2002:a17:90b:2d85:b0:39e:6c68:fd91 with SMTP id 98e67ed59e1d1-3b86f3a3b5fmr1984044a91.38.1796827980426;
        Wed, 09 Dec 2026 06:53:00 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f42c3f6b08sm18220715ad.64.2026.12.09.06.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:00 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	virtualization@lists.linux.dev
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Bobby Eshleman <bobbyeshleman@gmail.com>,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia Jia <physicalmtea@gmail.com>
Subject: [PATCH net-next v8 1/3] vsock/virtio: split socket lookup from locked RX processing
Date: Wed,  9 Dec 2026 14:52:47 +0000
Message-ID: <20261209145249.143330-2-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209145249.143330-1-physicalmtea@gmail.com>
References: <20261209145249.143330-1-physicalmtea@gmail.com>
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

