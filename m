Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797991475;
	b=OExthCbY1XXQ3B7eS3XyYA3+knNqCuk0UP4l6LJn66UOQaKljNZhOLR0XtBvOHSg2BA0
	 6XMXsXp08NDpBKqJ6iMEa/ocLDSKx2D9Ci8UymgA9c+Rm7N1lxNXlu35ymDM2DzXMuiy7
	 jVoxe/PfwiruBb2I2WUAF3jghT1sLpICfyYR97n2hhw+BsSJCojJnkvchw1y+fNTZapOW
	 2WD3BZtKNv4kcy2CtKGOKa5RFt1IYjzEJUkd4+U4NmgEbxZm0Gu/PXJQG86yxQFqvsZ2g
	 xqlmeXUNKCOjHJE2Yly9DiStA9WrgCZrSXYvgEzp7gWz4ZvZN3RO4s/TkCXNTHGLNow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991475;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6xj77HA4nGJA4mk4d8kCw5hyc0MMz9nHo8CsUbpNQNI=;
	b=PL7av338XnYPyjGa4rwJ102UgU2SWPVmj+Tj6JISU5vFX4e09tEI+gUMwWddI9qQwJz9
	 GiSevvWZF7m1mXsZ2nbQgc5ickB5DrD4PkO4d1r5uZkfIsKPptoyVkJbU/g7RnanBc2UP
	 a4LSJdVB1j38gh4/Fxj4/QusFmGN9D2iZzEdiTHjgBhZpCwEPVisFMUFiiA264KXCyrwG
	 qooZzyKHets9YHhAQ1FnSI0kjKj5lSnJq62kvc5bS9VK34+9KR6VkYsQjD7bIn6T4QX0M
	 hiKNIGnV1hjskhQS7l3E7jcwBAXtpYPw8g3NN0Qgg2ktfEAUg2RQ0gZSvDHFL6lkd+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnKBhMW2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C303606A31A
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 02:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnKBhMW2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797991474;
	b=Uyp+PqQMnWN9JH+oHI2ted4smDQ9gPMboqVBItPxiZ53kUALzTvK6JhQRF87oLDsZq84
	 Lw9NeuNHQ/prLkdUuomMfgzwL2bfN90eZlnaX4KnrnhDiHaK10tX9SdDD2O9qP/KxFSHZ
	 GRvtdypJtry2/Vv7wTzG7BpLgI0eCD1n9j0JwCLn8+HDxd88YLABnsMQljEd+Q5du2avi
	 VRvwjdx54wUO0vtI4RxTWfmsNmapmvxwVXOs4ea2NnM74wGJw6q0QjZdGTVay+8tLS4Ny
	 jdo+IVgJ0ER9M4YV6nDW/m39vbc6CAU79IslZRGSnkckmFlKQVH6rwldYkU02uxXm5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797991474;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6xj77HA4nGJA4mk4d8kCw5hyc0MMz9nHo8CsUbpNQNI=;
	b=MQjHYGbLbrfY3IIW/cC6CvCTzq+wz/2bLtDolhKZhQ0lmz77EpDvMDNMza4N9Q4dl+v3
	 hE+wyUd7gzqb05UeT35KW+aX+vJbSnlOIR845ZWRRtM2p/nm+w3TzBJimDpsDxCy8W4E3
	 ANANBKrrF8vFwCB+kTJXT1ZP18qPEQNWKQXMN4EH6kwEPgWLuPm0c2pbXcznyPxniu8Or
	 SZ5E59XTAdynMB5D9eWTmBC8w3DtrV4YUKmqcrxRV9w1f787W2OB+aIHQFAg6gfr6z/Xn
	 C8wqnZR5TtekrUFahcrdI6CFnFzttqK5GuRwWLwRuS6QXzoPqyKsykEqguK1SWZPwlA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 332F31F000D9;
	Wed, 23 Dec 2026 02:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991474;
	bh=6xj77HA4nGJA4mk4d8kCw5hyc0MMz9nHo8CsUbpNQNI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=GnKBhMW2URktp7cYE/Fz3x36bG90L0Y1EmIwZks6a/yRbOC0GJU6PTiE4cET5nyJL
	 V6gMZCFERB3i/K2P+dmORf0QpblSi/kde/KaenJ8cZCY5ClU7zRj5fZ8dnGKSAI0ok
	 Y4uvcoKLiXySE/nqfQOnsvMKZx0/N29GF7N5siKS8CSL8V74oTT3UWTfx6yIM7KMz6
	 kS7atdCqPcqVl9+cVJEmyECqLQ16y3bpQ5cRgQJv/+nltWdY5eQoXAwY9wjogjhDRE
	 1ExxtNQmWo+d3yWEfEGFuJYL7QObXGmcN+BvB62/fBAwDaNQXBUWCOAJzFIrUuPC78
	 wlbUIsr5kAr2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 87EC356CC6;
	Wed, 23 Dec 2026 02:04:33 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Wed, 23 Dec 2026 02:04:33 +0000
Subject: [PATCH RFC] vdpa/mlx5: do not use a fixed Toeplitz key for the RX
 TIR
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
Message-Id: <20261223-b4-vdpa-rss-key-v1-1-e4d3bc1a36ed@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNj3SQT3bKUgkTdouJi3ezUSt0USwvjJDMjA0sj00QloK6CotS0zAq
 widFKQW7OSrEQweLSpKzU5BKQWUq1tQBVxwUKeAAAAA==
X-Change-ID: 20261223-b4-vdpa-rss-key-d983b620925a
To: Dragos Tatulea <dtatulea@nvidia.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Cc: virtualization@lists.linux.dev, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797991473; l=3236;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=pPEA00yp3lNoXGB9B6OkMHdYNA6g5wQLZkcUMGg+fQs=;
 b=1/4D0WqjtcMFedyQq3AO0Wn+GCiHaygZx5wgeDgjOu7JUnrzz2nlSN6W0WVEU1FQD7AVnkUOM
 gqo0IUC5UTlCBQbgaLicEe4k1uwSdMAPgZDAuNFbAkBsBzF4oBpqqNY
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

create_tir() programs a fixed, built-in Toeplitz key, so which receive
virtqueue a guest flow lands on depends only on its 4-tuple, and anyone
with the driver source can compute it. A remote sender can therefore
pick flows that share a chosen flow's virtqueue (and vCPU), defeating
the spreading the TIR exists to provide.

Use netdev_rss_key_fill(), as commit 960fb622f851 ("net: provide a per
host RSS key generic infrastructure") recommends for drivers. That also
picks up the fixup that makes the key spread consecutive port values
over every power-of-two queue count.

RFC: this hands the host-wide key to a device whose queue placement the
guest can observe. Toeplitz is linear in the key, so a guest that
records the virtqueue each of its own flows arrives on can, in
principle, solve for the key bits covered by the 4-tuple. The host key
is already world-readable on the host via
/proc/sys/net/core/netdev_rss_key, so it is not treated as a secret
there. If guests should not learn it, the alternative is a per-device
get_random_bytes() key. That loses the queue-spreading fixup, which is
static to net/ethtool/common.c. Which do the maintainers prefer?

Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Single-patch RFC; see the patch description.
---
 drivers/vdpa/mlx5/net/mlx5_vnet.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/vdpa/mlx5/net/mlx5_vnet.c b/drivers/vdpa/mlx5/net/mlx5_vnet.c
index a175f734517d..301efa8696a3 100644
--- a/drivers/vdpa/mlx5/net/mlx5_vnet.c
+++ b/drivers/vdpa/mlx5/net/mlx5_vnet.c
@@ -2,6 +2,7 @@
 /* Copyright (c) 2020 Mellanox Technologies Ltd. */
 
 #include <linux/module.h>
+#include <linux/netdevice.h>
 #include <linux/vdpa.h>
 #include <linux/vringh.h>
 #include <uapi/linux/virtio_net.h>
@@ -1822,11 +1823,6 @@ static int create_tir(struct mlx5_vdpa_net *ndev)
 #define HASH_IP_L4PORTS                                                                            \
 	(MLX5_HASH_FIELD_SEL_SRC_IP | MLX5_HASH_FIELD_SEL_DST_IP | MLX5_HASH_FIELD_SEL_L4_SPORT |  \
 	 MLX5_HASH_FIELD_SEL_L4_DPORT)
-	static const u8 rx_hash_toeplitz_key[] = { 0x2c, 0xc6, 0x81, 0xd1, 0x5b, 0xdb, 0xf4, 0xf7,
-						   0xfc, 0xa2, 0x83, 0x19, 0xdb, 0x1a, 0x3e, 0x94,
-						   0x6b, 0x9e, 0x38, 0xd9, 0x2c, 0x9c, 0x03, 0xd1,
-						   0xad, 0x99, 0x44, 0xa7, 0xd9, 0x56, 0x3d, 0x59,
-						   0x06, 0x3c, 0x25, 0xf3, 0xfc, 0x1f, 0xdc, 0x2a };
 	void *rss_key;
 	void *outer;
 	void *tirc;
@@ -1844,7 +1840,7 @@ static int create_tir(struct mlx5_vdpa_net *ndev)
 	MLX5_SET(tirc, tirc, rx_hash_symmetric, 1);
 	MLX5_SET(tirc, tirc, rx_hash_fn, MLX5_RX_HASH_FN_TOEPLITZ);
 	rss_key = MLX5_ADDR_OF(tirc, tirc, rx_hash_toeplitz_key);
-	memcpy(rss_key, rx_hash_toeplitz_key, sizeof(rx_hash_toeplitz_key));
+	netdev_rss_key_fill(rss_key, MLX5_FLD_SZ_BYTES(tirc, rx_hash_toeplitz_key));
 
 	outer = MLX5_ADDR_OF(tirc, tirc, rx_hash_field_selector_outer);
 	MLX5_SET(rx_hash_field_select, outer, l3_prot_type, MLX5_L3_PROT_TYPE_IPV4);

---
base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
change-id: 20261223-b4-vdpa-rss-key-d983b620925a

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


