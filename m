Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269781;
	b=4iXmko8+LWcoSy13a1sDM3FrXwmvIav5vbma94CqvY5nMCyPpx/VunEByuCwox6vuVa3
	 u957JE4qyL6q2GVkNc+8ymkd7R8x/sQZc1uECa8zR+ScJfwbb6gZf6v1y+8AXT2V9Sb6W
	 5TCSbasx/9Mj9xSFnAoNiZMw5i4893dTlrchsPY97k7HeYvJNd53KRg1LgQuRxQ1LyipN
	 6dCRY/xqUKFTJIB+zErmr9v009LjMPKO9VrNl92cNEq6Yzxs9FDh0MkaQwNHeNp68c3gf
	 dLRrSQzur+Mgb8GJqBRBcOj4/CzoygFoOsUBSZ1cJhsqJF+6TmLXO/wWBIWTd5vreuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269781;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=12cYSIPkJYAZOKu1wdLplqAURMEZsUqU+6HROT1jdPA=;
	b=fjQTmAyK8OLRVqioZnzdjVIpGTnq7NIyjMvqWzcRgHxB1ZWxqLELJ6kkTAxSPzgJ8Bm0
	 EGj0pZqLOgTfu+tn3OCjEpNbSFk3WiGkIzBTdpZLNZ4MBJeQHO1F+yc9Fj9cM+cu8v4Ez
	 tvNdkgF2R9bZdM6fwYL8fg3nZEJdMJJxllKf6JkVGC3urRRBW9C+kSG0QxrDTATUnBOvO
	 Yr4qOS7JmJA91vsVaMAB4bKxfb1OWxDDPr5gyi2h2UQ45qrS/Vii5mh953kf/BmNZo4m1
	 7o7oKIAoEJgTdC/kDpW5XC38OMfwuc42u98cmnPCGgCcLkB9gDuyjm5RgvthDJfnkTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6Alte7U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FAB606A31D;
	Mon, 14 Dec 2026 17:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6Alte7U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797269781;
	b=bxwEWg95CX2+SXL66VEkm23es8jxNHinKwvi3ixwGkiSvntgpiy9A0dfb8yh69cbm+oT
	 jIxWSMWAljp7iKXrHXtBcx1CSJnONiPrqxy26iO2A5cdwv0jCiu+GX9+QOyNcHC8p3dyk
	 l0pLUjQjL8l6VvCD35GoH0YGryl8SUruKzYeuAQDck5mGCU2NhVe3+zIlnMmYjhtX9ekB
	 MC8KCKL4FnTPtcYNnDat0IuSbtQxdW5RpGCIZTwppyebDwekBI/6NjcSiBQoNarRYwM23
	 orHkrsqA7NCCgSwvBkDxmRB8eN7TlAWR9J4Mh+rsKEq0wz6vraDON2bFy7XP98kUtKw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797269781;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=12cYSIPkJYAZOKu1wdLplqAURMEZsUqU+6HROT1jdPA=;
	b=u7LNM7ttoFd+bkrJwuOEQmnzI3vFSIKiUKm7F6U6rH3H2s0E8QEvhKe6hZUHWI8AIcWW
	 4ASZWpWHt+jsz1qKRklQKY7aWBeHGadNP0Pj033L0VAcWy0Y7Kxr6q6Ni9IRwPfe2Dhw0
	 OLypVslrcFferQOMGHg3gfVmfXOlX/QgS3GDKk94z0wcv9RRNvuMMeTrL5+TGlBjDmA42
	 uCMuwRE0I08bWGQYzPfiWcZMJL067iuTCsUPQOTFrIwf7AIIGS11BT+zMc6OGYRCmb5LH
	 FGDCIp0jZcAwpioQldARnlvbSa1Rd63exDFKdKkKt4jiPE8mLeiJjF7Hs8M+Dm5KggQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B563D1F01565;
	Mon, 14 Dec 2026 17:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269781;
	bh=12cYSIPkJYAZOKu1wdLplqAURMEZsUqU+6HROT1jdPA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=B6Alte7Ud0/LVlkGcVEYDzPvEICSC74+J91tBQrB+PJEvgCf8wHwQS3xxmY0txrD3
	 kBSlQFdoo74qAaMfKkshz95TMX9S1vqbSaJTPBAPaRBLJ0zzNVyQ8FAKsjUsl8qR2R
	 llckX282BfX9RIIw+6uZJ4IsRwWbjahRbffjzbiHZhhaGDkvJqygUGeR+K93Dm7UwE
	 vpmI9xpXD1HVExGSWFTl1QFtZLpcceJHlkeBSLOyUq1RL73pk8IfXZTtVRqOls49F4
	 IJC11uFwmrknFjXJGVy2wp1DXALY0wEr2DxGcuijSVPdP0r/D8PuJstL4Y1mcf0GLd
	 uJOjW3vUku2xQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4234F53CA1;
	Mon, 14 Dec 2026 17:36:20 +0000 (UTC)
From: Jonathan Bastari Thamrin via B4 Relay <devnull+thamrinjonathan.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 00:36:00 +0700
Subject: =?utf-8?q?=5BPATCH_net_v3_1/4=5D_vsock/virtio=3A_account_TX_skbs?=
 =?utf-8?q?_to_the_sender=E2=80=99s_memcg?=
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
Message-Id: <20261215-vsock-l2-v3-1-5baf349c006b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797269778; l=2259;
 i=thamrinjonathan@gmail.com; s=20261102; h=from:subject:message-id;
 bh=0N9jmHCpM947iAmZ84v6C1Bx74qXYozj/JXKZ+igSKg=;
 b=5sTjtAfhZgT5/uphXgOLHWkJpNkA2HknZXvZpl+Na7nYTprg0y4OWRPlc24PhoHU0jSVV92jz
 UyOyjvRDcx+CJkr5J+FnuxO9Qinmvznj1nsi5TEaC94Nt+eQs+pusAV
X-Developer-Key: i=thamrinjonathan@gmail.com; a=ed25519;
 pk=mr0q5PZVaUIrv8WvTxIfK7QVcAiRSYI8hOByBQL1ZRo=
X-Endpoint-Received: by B4 Relay for thamrinjonathan@gmail.com/20261102
 with auth_id=1383
X-Original-From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
Reply-To: thamrinjonathan@gmail.com
Content-Transfer-Encoding: 7bit

From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

virtio_transport_alloc_skb() allocates every packet with GFP_KERNEL, so
the memory is not accounted to any memory cgroup. A socket's receive
buffer can be raised to VIRTIO_VSOCK_MAX_BUF_SIZE (4 GiB - 1) with
SO_VM_SOCKETS_BUFFER_SIZE, which needs no privilege, and the sender can
keep sending until the buffer is full. If the receiver never reads, the
queued skbs stay in kernel memory which the sender's cgroup never sees,
so an unprivileged task can hold far more memory than its memory.max
allows.

Allocate data packets using GFP_KERNEL_ACCOUNT instead, so the memory is
accounted to the sending task's cgroup and limited by it, as AF_UNIX and
pipe buffers already do. This fix doesn't add a cap so a task without a
memcg limit could still queue up to the buffer size per direction.

All data packets (VIRTIO_VSOCK_OP_RW) are charged, including empty ones,
since any of them can be queued on the receiver. Control packets (credit
update, shutdown, reset, response) are never queued, and failing them at
the memcg limit could stall a sender waiting for credit or leave a
connection half-open, so they stay uncharged.

This issue was found with the help of Claude Code and confirmed with a
reproducer.

Fixes: 06a8fc78367d ("VSOCK: Introduce virtio_vsock_common.ko")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
---
 net/vmw_vsock/virtio_transport_common.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 1e762a480df49..198ddf6765dd1 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -227,7 +227,12 @@ static struct sk_buff *virtio_transport_alloc_skb(struct virtio_vsock_pkt_info *
 	if (!zcopy)
 		skb_len += payload_len;
 
-	skb = virtio_vsock_alloc_skb(skb_len, GFP_KERNEL);
+	/* Only charge data packets. Control packets (credit update,
+	 * shutdown, reset, response) must not fail because the memcg is full.
+	 */
+	skb = virtio_vsock_alloc_skb(skb_len,
+				     info->op == VIRTIO_VSOCK_OP_RW ?
+				     GFP_KERNEL_ACCOUNT : GFP_KERNEL);
 	if (!skb)
 		return NULL;
 

-- 
2.56.0


