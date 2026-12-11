Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957868;
	b=MGTasy8jbJy1n6A5Qx+1yJiot0grb3lCxhSxmhgdokrKLU/sn++ILObOjZx12CNGjWxa
	 Jf7LTzwuS8rfFEb+DddG+V1qwQ7WoITCO3/Ealp7OiJommdY6Qv8fEeoV8mGZ6wV8cD+7
	 9ueXGlMVb1y2Duu/ZhkNlGTNQAgscdd7eMpkncABUTB1jEY56wkzHvhhqQK3snPs9FoYM
	 l9b4SgH6+j2ndWMV56PnD3KicH3fa4B/iks5GYC277UFiKaf8z7xYDqcQGgWRHA4TcW+P
	 KsrPx9Dky1zacJ3lFdsZm2WFy82YS6oUcTm3vW1Q0hLvfs1h+ElHB4zEstQ7x00YmtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yWCq3h4bCmPlQUnBhcl0VGcF2DSb1/PB+gNIKjAGzEc=;
	b=c9lrQrNUHDrTLfJd4QRF+yoBA6OozFCaE/bRy3GgZfKywN88KsCVnFELNVfPGJqyQbEH
	 2Iy8La1q4Ektww3cxHKgJR4jTnOZeP8hsKMwkVjigp2UtFNT3+Hb+Oh2jOsey4PKYCFyF
	 hLoJIP41ixHwRA2cR/gyR3BTwVYnQGJCNNhZtrMId66ztcK/7eNz9GigVlzEKwlm6s+DE
	 vMG+KppnRwWdAlargEnX++MdmcpLuKMnjkxf7B4CcecwfrRKy2nb+KSaBgXVwlAhT5sMz
	 juHcxLH9XV2/P8GHnLWq6CKOPLqsBmqBId/9ZiN1YrVF4abU1Pe+B1SthklWycqqmLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aR/cyilt";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011E1606A327
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 02:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 011E1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aR/cyilt
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so883139eec.1
        for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 18:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957867; x=1797562667; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWCq3h4bCmPlQUnBhcl0VGcF2DSb1/PB+gNIKjAGzEc=;
        b=aR/cyilt6aZT7hGgjKLL4/tdDNc5WEwZD966lLTX0JxINhW8jqU+7/kC8LPk0ct4mn
         GmTkLQsKv4DZBaD9XvknT7YB4sVYxMT8lNvl+ph9dhm59JKx0KJM/TaslogZ6PIcI40C
         8Ahr8ybNK6vGGXmHIiOSpvnlx0A4FYB/Zjc7q+9+lvnRg/0yrsfU1rZyiPsB7tD5ggkd
         jc5iMKijgUGvYjWcSrOxcrn3joqR2Eiuha7fibUjOGC4Tj+JSXu0l7MR+rd53kofbxBr
         VwbsynCNkbqM2XbEIitReO54CxxPw1g8o00vcpkmhDN0UNId8U+XTGRymlzcNgVeLDi2
         CJhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957867; x=1797562667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yWCq3h4bCmPlQUnBhcl0VGcF2DSb1/PB+gNIKjAGzEc=;
        b=UC5I/Z22y1lxorwxSkS31jzunkfVeTvQuED+UvlIPLUkaMfbpmJ8UhHBxQxmKPNbM3
         /x0FjYXNKzSO3cGkMqf+oYf8CNmlMM/3QC8NXXEag8wHKOLJ6A61xQD65+LfeLaPSsUw
         pL4vuRmWjc70uXXWmdk5EgQvSUh1VvB1cnx9ZXTJSWELLJvZkoqSbM0WbtLHN9tTSDQf
         ft0ehJr3iv3u5AE6VMSHwU1tjwYP75fF5lIUjavsBNwIDuVP78cXYud1zinm0bwubHZV
         yJNDiXwdX5KSnrXCGgXDFzNtpIahspBc3zzRn2tu0zdRLLDrY7g/FFvcnc/s6cecD+kl
         Wo2g==
X-Forwarded-Encrypted: i=1; AL+hErHVCfCqdt+T8+Qz3rUJz7S4k6ljAowuXLQWs3Ep/qJ6S316isMVxyF8JAWHO5Egp8TW3HM8fOfUZ91YxcutCQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGolVypLsGKyxKDb7P2aoHy9UwQci3LoqC/WinTlCxc1DWRkq7g
	L8wslWDczxc8Ml1KjoIdV91gdn8DUSFrA+Lz0yIFbCo6T8uI/3sCRyqa
X-Gm-Gg: AZFdTZez8UiG8tLN7TUlAB/Z7zAJU1/DLfzt1vXa63GsbcdR0ERQbSXkWbfPfAgbWYc
	SzjwSx9zJGhmpK1IzNtFTj/1w3soCEIJtCJPRCxLZOXiY3RYaGTO7SgLb4SnGsLXaCQ4MP0SDBp
	GDuExI8pMcp1YGwpLbu+lpflgwYJFuBdMp9fP5EJYaGmITkfNVwEHN8PVmvs3ZTKLFSmU+lfo+/
	j5VN0N9ShYBdSvChiOA1P1teq2/9y/vd8M9C7sq/sfLKbgZBHzVJynZC1VuxiigBE6op+EoPF/f
	1haslKx9G0H69RsGk7hEa1kxo4fy/DvAi47otA9N7xlmBg3hmwcGtaPtVzcSUfTs3DkLA2KUnJe
	0mSy8K9zPBURPj7PlCd0WgfDY7goG5N/lLCjvR/tohCPhpbiK/+wd4V+JSkf5u5BCrZ23y8qIVr
	jJeUxvkdm2Ijt1+cJuuYvlBMHBKA1cP0k04GQQD/Adgofpc3QnoilwHMBP5tsT6sWVpqAoFkMvY
	oJ7di8Hhf4N4AofrxgZ5xUdgasIo35kpmkkDvgYd8peLBFolLGvuwioxdoS8r8BNSonKDqX8LCr
	/O5owoOIw7/H8XvYopgjRrORxBhI
X-Received: by 2002:a05:7300:6d08:b0:376:5b99:a816 with SMTP id 5a478bee46e88-389e34467b2mr1213811eec.3.1796957866416;
        Thu, 10 Dec 2026 18:57:46 -0800 (PST)
Received: from dbg-srv ([111.194.74.218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e776d434sm975543eec.13.2026.12.10.18.57.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:57:46 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@gmail.com>
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v9 1/3] vsock/virtio: split socket lookup from locked RX processing
Date: Fri, 11 Dec 2026 02:56:53 +0000
Message-ID: <20261211025655.17892-2-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211025655.17892-1-physicalmtea@gmail.com>
References: <20261211025655.17892-1-physicalmtea@gmail.com>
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
Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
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

base-commit: 8df0638138d3e0344fd1fb36cf2d1ca1cf5028f0
-- 
2.53.0

