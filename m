Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797131194;
	b=Yj4ZK97+bSa4+hoh/XNhAL4txJqMRK8p3BqwFh8+8adKDV9uvMnrgfX20zUN3WAi/d+b
	 elDdyZfMI6aR604Exl+5157Q6EK2+Uh4lTC+Ip2983JTCg8FHgIQHEKJZ68xfa+nK4E7C
	 LBocU+VI/O1OvQFp12COXHm5XW6u3GH+QxFmA+MIOaxs2f/X8vFS/dGXZDSzR0ZA4Ierz
	 OUY984jwbmWHk+nBUTLyj4gUWm9GowEZLrskanGAKbJWM+UhAAur9JtfwXBWW3vdbGx5L
	 dDjmhuQ6oGFTIF9xzQxOSR69JuZ7vqPAv1vaEdGi3pBEXJCb10iGqRZqs395URTuUEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131194;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=85yYq28s7qj7fG+jsYovmAbK1argA5WSMzxIXOTlHEk=;
	b=becu3I7rY7vw2KRIERX6WxupOmJWtmA/ILnJtUkrcz1vCwkVYBf4d1Kt/uQdyNaIw9Mn
	 JRN1CjLjm3JZCnFtJXaYsU/w1obVVcJBi8AprXsjqxvN1uCxcpKU15CgkXR33CC4bF/ON
	 7A9poOL9mNxzHfohIcR0QQBObBef06tNJs42/F2MzrGZZFqaCArh2UK18nYJgXBj7nMHd
	 rBz71zz1pRlM1yMUMt6kDM34nshXD+y970EvjTDnQgq325e+iH6/w8pFZO79buLxEWPrR
	 ccSRSbA4pR9hstehUqjtUrESu65jb4FI5P1UfVCydNIPPH2i9khNOqY0I9/q0wniemQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3GKaWDA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF343606A338;
	Sun, 13 Dec 2026 03:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3GKaWDA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797131194;
	b=du8cqAD/pboLMC1VZ6DezGLwsgbsryHyAw4fh65Kpi5G+bwkk5Jvk9GeGtPj9rcYCdf9
	 FUbBcqHP9OB/XFzDVV+8Ti2yQOatutq5ks3RSM+i8Z2v0AW133u/tL8M3vb60I4dWaGY8
	 6cvpG7xaa64dGueyusKqrIOiTt3DVDBT5kyRhrsi0YzCVVIA0CmOYJUIf3HEB45Xs97ID
	 +73xhmJZQAnVWlSSdvXZwDpKu9vx3672sjbMdVwvimNFyXQhHxlwgFuOY5A4dHy+c3Hrn
	 MHfp6KcXt5eq3gOBG7Ugb9MdjHl1KhIp5YXYYT4rdlIObLD/+fexRtaOk4dFMvwzUew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797131194;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=85yYq28s7qj7fG+jsYovmAbK1argA5WSMzxIXOTlHEk=;
	b=q1CnF1CZPEob79TGhDOh/lu/GyYLCRw+VHPoP55XPh041zmUnjASN3To3ONwJBVt20jC
	 0f3I7BG0xb+G8emXL9J0DUDTxFCptlEwlByMxxzk/tuNskj8mhzyEEBDNpG60vhHVKVoj
	 3VgiuWeShqHKllqTBZstTCW6tNpOdiwAveO+ovzM7si6Xu9W4hN2h0BXvxSq5iT5zidbd
	 IQ3MztR0Mn78IYVhv9GR8aFHsOQAat34R5N69xtDAbs7S0UA62O3azrbbkBkWw0mrLUzR
	 b97H+rRjZwfp/3KZpQJhz2iV1CCmJqjX92Mzlw+ghGHoyfj/1mhcveYRIgaolyPI2Dg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B93781F01566;
	Sun, 13 Dec 2026 03:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797131194;
	bh=85yYq28s7qj7fG+jsYovmAbK1argA5WSMzxIXOTlHEk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=j3GKaWDAO+TiTtRzctec2he8b6ZfAyz50rLXwvlsal+bg5kB9rg+cvcCpVc4FrHil
	 iZwzeJXs22xwtAJGRsJq3XrcOGqxNYj/SDK47rb2avRtqIul4FWfYW8jzdt08Nj1R0
	 DzxKqESWnzmZbl8UsODmf0b/97RPf+yFV2wGYLQikCcVxv6X6xrJ6ybFInNzT76koQ
	 OItH0WGXXkQ8OfHZOf7oF85yDvp2vL4nqWpN7G7rB5sxEmIZCU2fQ+8iRXMbsdE9JE
	 MN9ECB0PYWpdhE1tlwXknoOsQS3PSdxf5YSKlMj9CH7KXZiFly0/NqLGaMedjeULBP
	 50upHo4mdKIiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 496B2531C6;
	Sun, 13 Dec 2026 03:06:33 +0000 (UTC)
From: Jonathan Bastari Thamrin via B4 Relay <devnull+thamrinjonathan.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 10:06:23 +0700
Subject: [PATCH net v2 2/2] vhost/vsock: account guest TX skbs to the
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
Message-Id: <20261213-vsock-l2-v2-2-90822a0ee463@gmail.com>
References: <20261213-vsock-l2-v2-0-90822a0ee463@gmail.com>
In-Reply-To: <20261213-vsock-l2-v2-0-90822a0ee463@gmail.com>
To: Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, 
 netdev@vger.kernel.org, 
 Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797131191; l=1769;
 i=thamrinjonathan@gmail.com; s=20261102; h=from:subject:message-id;
 bh=sxG8kuD+Ir9sZ6NcCa60zUcQ4rR/6Z8k5i2Ey5SPWQ4=;
 b=IaHCSu8OJJuno/33dwNNESyyheje4CpmuICX5A12sdoaYYB6zAnrwJK9BolGeuJ+JzZ5+Fcvu
 Lvf5xfNDaa1A8DjhhviQ+H9Q47X03wmg3e8G8KvUQFNmzFnP3OZ+qoW
X-Developer-Key: i=thamrinjonathan@gmail.com; a=ed25519;
 pk=mr0q5PZVaUIrv8WvTxIfK7QVcAiRSYI8hOByBQL1ZRo=
X-Endpoint-Received: by B4 Relay for thamrinjonathan@gmail.com/20261102
 with auth_id=1383
X-Original-From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
Reply-To: thamrinjonathan@gmail.com
Content-Transfer-Encoding: 7bit

From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

vhost_vsock_alloc_skb() allocates the skb for every packet the guest
sends with GFP_KERNEL. These skbs stay on the host socket's rx_queue
until the host application reads them, limited only by the receiver's
buf_alloc, and are not charged to any memcg.

Allocate them with GFP_KERNEL_ACCOUNT. The allocation runs in the vhost
worker, which belongs to the device owner, so the memory is charged to
the owner's memcg (usually the VMM), matching the TX side change in the
previous patch.

As in the previous patch, only packets that carry payload are charged,
so a guest's control packets are never dropped because the owner's
memcg is full.

Fixes: 433fc58e6bf2 ("VSOCK: Introduce vhost_vsock.ko")
Cc: stable@vger.kernel.org
Reported-by: Bobby Eshleman <bobbyeshleman@meta.com>
Closes: https://lore.kernel.org/all/axyPnjL3LdXPtPBz@devvm29614.prn0.facebook.com/
Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
---
 drivers/vhost/vsock.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
index 88a310390eb0a..9e6a960fb1924 100644
--- a/drivers/vhost/vsock.c
+++ b/drivers/vhost/vsock.c
@@ -393,8 +393,11 @@ vhost_vsock_alloc_skb(struct vhost_virtqueue *vq,
 	if (payload_len > len - sizeof(hdr))
 		return NULL;
 
-	/* Allocate only for the payload declared in the header. */
-	skb = virtio_vsock_alloc_skb(payload_len + sizeof(hdr), GFP_KERNEL);
+	/* Allocate only for the payload declared in the header, and only
+	 * charge packets that carry payload, as on the TX side.
+	 */
+	skb = virtio_vsock_alloc_skb(payload_len + sizeof(hdr),
+				     payload_len ? GFP_KERNEL_ACCOUNT : GFP_KERNEL);
 	if (!skb)
 		return NULL;
 

-- 
2.56.0


