Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798786152;
	b=14mNCDyqomRad/U1ZxnW99/a4L5ETdNKDtm1shNTd6NbiYQYzn/Bwg3ZIlq3xjvan67l
	 aiEyx7tXv4kt1n97j8dmieu90Y0jw+uzlPzIvmri/2VWdsdX3IBIlBnfTxWxjei5aBMFt
	 zTxyEqCKZ41bo4q8HT28ehIaLMbOIoA0F2vC3RbJBWsBryAA6hpKZIh3QG/kUyP7BF+UZ
	 OvVZTQd72lZpIo76bUeXWbOeelC6YuXkfcv5dArdhzqwlPCZYxruSiKyocLrkNaJrTuOR
	 Uf9psxqNI0SzUKHe6Ygop3nKl7Xqm5aNN6SKvzmc8NxUWek2cB88DZFBf5oEc6v2E1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786152;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EWs0QAWmI2uebuPuEWVco4n2hHaKfsCbamUVem0vpFc=;
	b=TLJb+CWsF5XqvQgerv4scRJQuTpHUpGpd6XKs9nhTanQbsRAmmn6PgeaSiute6BqFGZr
	 KOY4f54yfH04uFUBv4oYNQmuA1jUGnz1FdKxNLLc2Eg8xyaHFwIzpGyaUcOfBME8fa1EH
	 MJyuTN3GGZHA96DWITuseX3JN7HXt74ZMmFtRvStTDGux1iuhA0+9hV/MNAtuRBbFCR9b
	 jT0kuOX63hztK4GY+AfmJIAXzbYlBrNk6EmAX0dkdgPY5NrAhogiFhMfKZQtyp3uIzYP5
	 7y3swU8Hbhh8L5Z5EoO+kiTWtiwkOqAg/qaWXwO4XBrfwgyANJkfamT/abVR0IxRrRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XB6bz+hr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9BB606A31F;
	Fri,  1 Jan 2027 06:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XB6bz+hr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798786151;
	b=AOkSCnKwFTtaXggALwJlWKpIvsoWY+kY9qZAFk/Ku/eKoPYmE8igfoQrL4NIPuzwrsdk
	 vjXR8Rq5yVqyoXDnIjM/Rd44ZUn/1PWyF0srVTXIA+WLzebplFNHvdsCurYfWOySSMmRZ
	 LGjfm4TT+nGMYjtwwrq67vmy4OSG18QvVoX20WINm2jEynSWiiDa42dIwMEgy08ZemvF1
	 HCulUMKshy44RtOjxB2O63nHuGRjNIDBz1Cj1NDvJzzmAY6jH4fhUpzk3Q8unjb0nKaGu
	 +GAfsSrf+t/IvFm+qRfq8Wnt3lVBKP2NkV1pEdviSbP2AoyyPEHRBds7ONIN/gz5IUQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798786151;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EWs0QAWmI2uebuPuEWVco4n2hHaKfsCbamUVem0vpFc=;
	b=o3i7mlrRyauxr9ZsaVhdEYfqMkPf3RTkLGBL4plAPcnYHZFy0dzst+b3K3Wo5q08nHNV
	 XjINI6qhqdBr5bawtIePrEiLoA79xNnmqMujrG2by0fWztiH4AE6wi8EueztzbPvSrqd/
	 gDY2k/+5xx7K+DzdCIo2JVJEZ0Ny0CSuKifKCqVfsuBaImHABSINDNhg2b3yCAX5SYl8C
	 S2y96Jkp4GAaTb8nTiIOCwxZ1fokjAxsbMW9OaZUTSdXpaL0auZvkasED/fvOe3nCbPND
	 CtXkBEy5mIYEotQg9pzeuG7n9jyN5BZwLKrYQ8gbw58Ml5Y9qzE1FFDn9BYj5cKHlrg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D95FA1F000C4;
	Fri,  1 Jan 2027 06:49:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798786151;
	bh=EWs0QAWmI2uebuPuEWVco4n2hHaKfsCbamUVem0vpFc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=XB6bz+hr2KRbQy5gqKJVk7z2plWZUJhO6QNApzOeKvDwC5TXdd8Ipp/kqnbsnk685
	 tUWzyQjcMRLiNWF+3Dn2U3o3sJAyXRbLRZFCcyGuBJOhPxg5InRe6wLt4tIzsaGQeu
	 vfnDYCCpU7z9u7k6TomK3pMYbPKYUnH3zMY99zscM4MmMwJ0NIz50uoJZq9OUim/aW
	 T2WH5mhrsVyDIe9lAfvxYAL6/XWy6/pdMX+JArc6mUyxHpFaUN7wwHDiIZX+lI4ouh
	 QOi3XgOgxJbVD0KsONK5W/4HzmTI5sD1XcVVyG3PsgSY8fhQmA57DWCZU5cFEM/J7N
	 D3PKbU8TVBGSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 38D5854FF9;
	Fri,  1 Jan 2027 06:49:10 +0000 (UTC)
From: Rahul Kumar Rai via B4 Relay <devnull+learn.rahul.rai.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 12:19:08 +0530
Subject: [PATCH net] vsock/virtio: don't wait for more data than the peer
 can send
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
Message-Id: <20270101-gift-53-0101-121718-v1-1-3484b5297c75@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMBCE4Vchc3aT7hoEfRXjodQF10M1bTEmh
 Hen4vGbZP4FWZNpxqVZkPRj2V6xgg8NwsPHScnu1RAnnWPHNNlYqD3SDhbuuKfgRPuzDN6fFPX
 5Tjrad69eEbXg9h/zPDw1lF8P67oBpzK+v3wAAAA=
X-Change-ID: 20270101-gift-53-0101-121718-c02e892baa6e
To: Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@osdev.it>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, 
 netdev@vger.kernel.org, stable@vger.kernel.org, 
 Rahul Kumar Rai <learn.rahul.rai@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798786149; l=3065;
 i=learn.rahul.rai@gmail.com; s=20260822; h=from:subject:message-id;
 bh=jhd4S3di8y0dil6smV7DjWoiOgifhe3GEsmWvZ/tP+g=;
 b=pslgvXnipK63NbRARTsbNfcoPda71J//F9CVr8dk+04kf6QYKk4pF8PwrvQcXGvNObarNnxsa
 3Ac0/23UxtjCb1EFdu7A9LoWt5MaJ3gx7rNT9DvwsrHY+GigpNkUbMG
X-Developer-Key: i=learn.rahul.rai@gmail.com; a=ed25519;
 pk=FKMDyIZj21KmruJbeSaCjxqun1AusvFUl0dM21tRMF4=
X-Endpoint-Received: by B4 Relay for learn.rahul.rai@gmail.com/20260822
 with auth_id=970
X-Original-From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
Reply-To: learn.rahul.rai@gmail.com
Content-Transfer-Encoding: 7bit

From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>

Since commit 8ee784fdf006 ("vsock/virtio: cap TX credit to local buffer
size"), the sender stops at its own buffer size. If SO_RCVLOWAT of the
receiver is larger than that, both sides get stuck: the receiver waits for
data in poll(), the sender waits for credit.

Fix this by treating the socket as readable when the peer can't send more
without a credit update, as tcp_epollin_ready() does.

Reproduced on v6.18.71 and v7.4, but not on v6.18, over vsock_loopback with
a 1M buffer and SO_RCVLOWAT 512K on the receiver and the default buffer on
the sender. With this patch the receiver wakes up. vsock_test passes.

Found and written with an AI assistant (Claude Code).

Fixes: 8ee784fdf006 ("vsock/virtio: cap TX credit to local buffer size")
Cc: stable@vger.kernel.org
Signed-off-by: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
---
This is separate from the SEQPACKET regression I reported on 31 December.

I can share the reproducer, or turn it into a vsock_test case.

"vsock: wait for EOM before reporting SEQPACKET readable" touches the same
lines. I can rebase on top of it.
---
 net/vmw_vsock/virtio_transport_common.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index bd2d43ff1213..9e0aa6abc9e2 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -974,6 +974,22 @@ static u32 virtio_transport_tx_buf_size(struct virtio_vsock_sock *vvs)
 	return min(vvs->peer_buf_alloc, vvs->buf_alloc);
 }
 
+/* The peer may have a smaller buffer and stop before SO_RCVLOWAT is reached.
+ * Don't wait for more than it can send without a credit update.
+ */
+static bool virtio_transport_is_readable(struct vsock_sock *vsk, size_t target)
+{
+	struct virtio_vsock_sock *vvs = vsk->trans;
+	s64 data = vsock_stream_has_data(vsk);
+	size_t window;
+
+	spin_lock_bh(&vvs->tx_lock);
+	window = virtio_transport_tx_buf_size(vvs);
+	spin_unlock_bh(&vvs->tx_lock);
+
+	return data > 0 && data >= min(target, window);
+}
+
 int
 virtio_transport_seqpacket_enqueue(struct vsock_sock *vsk,
 				   struct msghdr *msg,
@@ -1107,7 +1123,7 @@ virtio_transport_notify_poll_in(struct vsock_sock *vsk,
 				size_t target,
 				bool *data_ready_now)
 {
-	*data_ready_now = vsock_stream_has_data(vsk) >= target;
+	*data_ready_now = virtio_transport_is_readable(vsk, target);
 
 	return 0;
 }
@@ -1602,7 +1618,9 @@ virtio_transport_recv_connected(struct sock *sk,
 			vsock_remove_sock(vsk);
 			break;
 		}
-		vsock_data_ready(sk);
+		if (virtio_transport_is_readable(vsk, sk->sk_rcvlowat) ||
+		    sock_flag(sk, SOCK_DONE))
+			sk->sk_data_ready(sk);
 		return err;
 	case VIRTIO_VSOCK_OP_CREDIT_REQUEST:
 		virtio_transport_send_credit_update(vsk);

---
base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
change-id: 20270101-gift-53-0101-121718-c02e892baa6e

Best regards,
--  
Rahul Kumar Rai <learn.rahul.rai@gmail.com>


