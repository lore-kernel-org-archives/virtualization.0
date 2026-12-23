Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798027292;
	b=diio73mYf5Qr6hzGsAYaZs1lhucvcGpo5TEUKIzKoBpeb6Y/03mbwcxrn7BL9vp9NX1a
	 xPprTkGqA7rIn1CFSklOXiKEZBL+05VTFPeUk6Qq0oqZYDdnxPWaPdLIq2MOOAsGFCVEM
	 p6PcrMrnYmnSDRtILMa6V9GCO2I5dz53clsjSQmSf2DHXTEx1MLq+9ekomY09Cv/bgIvH
	 TueEpcly6kWx7UHWBZ/b6VLAO8P9KsPzksyd14zsIKnsQpsMv73cMTZf0SrpGgoQMPz9L
	 MAbcgVk8G3Zv21rRGTkY6Y8XKFoZ3/La9OAHfskmRBtYePb4pRYLgMOmQYaLoymvIFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027292;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OFDYRwPVp55snf/8hDC077GDNUWb5akk/4Zlp+Oo5G0=;
	b=ahWu6D2S+fHrfHQLYY09bfWQyX+tBMviiHdK3KEyoYOIXrOGkwqo8+vvBvTpTMFIl5qt
	 FU+JfGsIs9P440jcy7y8fZG42i+v7Z7acioo2pE3ufOpdR2mYkwbAxE8ObsdHYzEAVDU5
	 Syyz2ZSsXynoK2hbOuOXmq/ul3BgQjCcLS8KRDMPNbapwxclo2XN9FUfkl9N5UkoLQwpL
	 2txAnx+jwk+ST4KyQB59KP5kFExUGEu479WsZq/gbzFTZfsCi8uWoRDarKKW/Nxh1kCxy
	 j3Fwm2d7zbTyOobBIX/fL9664mVr7rV3K9HlOhxavf5ix3znn+AAicmlHSvkqYrs47g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTLIUctU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A421606A680
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 12:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTLIUctU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798027291;
	b=Amsbjc7xjoK0QQeYfjKRrhV5hZmaLCJNv0GviLI+PzKTy80N9CUVvitnDQEsWXikcyhA
	 bdnLaRHh5/2nUvDkw7bc4pMenj10fwr5W0mFpekz9XSXnNE0sW5X4c+qbVFkdLu2MoH/O
	 REJgOSke1byIz5ztn8mZKIj0X68aXuTq6TpI7xfmNQbEz3sXwPzxwr2KF7fsAhXxIXGLf
	 RqLBfO3dwphHDLZLdz1PwwqDFlubE1w/AzlWsZYsIUnC20kY5nlqykO4v7gUkffcwIFKN
	 fy2J4PyDgEey4yTFbFXBpuISoGZLpr6048uF/OQvx5eil11rlsDFlOEUduMr2e6xXIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798027291;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OFDYRwPVp55snf/8hDC077GDNUWb5akk/4Zlp+Oo5G0=;
	b=vgDw1BuHFxRwJOV6XVXjk4+o+izaC7d/AMwObTiw88j+Z99QGFOTrf6lNdwqFlF1MZo5
	 yYEzty6db9QJwFzBx6xlvt/6NKVkOMjh4uamGMwxjy6ZWMFc9KZZxRBXmd+mrxPINj86g
	 1jd4TrUQ7zjeIIKGGrLlvDuREcnkPdeLoK+XRlmLw2MaCaP8NTT1wPeOfNC2v1iAhcGMK
	 zUp09CV6pDaH6vzjnIC9FxKV+IemUL2K0jtAxzfg2Kdvirqu2pylBos0TrNkmYp9oYl9L
	 iRzcqo+x3JvjwQoCUkqJ3wO7o/r96PPMNjaSNgBbT+jq6XWqIk8wmiKJWHA/5PnYvdg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0E55D1F000DA;
	Wed, 23 Dec 2026 12:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027291;
	bh=OFDYRwPVp55snf/8hDC077GDNUWb5akk/4Zlp+Oo5G0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kTLIUctUlu/znEyBaT+1uE7C9eSUceTH9Me9VxMP4y8jXe4XsqoCdtTAeLxWyY+L3
	 lLRtkGvRqN5gLSDZs4lHumR0BWOnx37IWj/DLEtaZM1lLD+Azf7zJu67LuM+fcbgYU
	 5bT8etuwbBw2+a/xH3UOCIdp6Y+pF21frn2ie9loVGxV613qjDRBxkqaozzyVQ3360
	 wpyM9fFm5aBdWNaewPdVQhbYqXmAUn9w4zGhHKv2GviUI9ymt1FKUTNsdPEjnHHib3
	 aoTn7uLwPK4E+nbwb6GFV2D6aQLZNSQY2GDRm7Jhg0GL7Xo3ksi3o39biG+VtLxOKl
	 CTocv4R9vO4Ow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 64F5956F8F;
	Wed, 23 Dec 2026 12:01:30 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Wed, 23 Dec 2026 12:01:30 +0000
Subject: [PATCH v2] vdpa/mlx5: do not use a fixed Toeplitz key for the RX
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
Message-Id: <20261223-b4-vdpa-rss-key-v2-1-47f5bfd26832@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBBFf4V07RA6RSKu/A/Doo9RChFIB6qE8
 O8Crl2e5NxzF8EUPLG4JosIFD37vtsAT4mwte6eBN5tLDDDQiIqMDlEN2gIzNDSDK68KFNgVuJ
 Zi201BHr4z1G8Vz/myTRkxz2zG7XnsQ/zcRnl7v2vRwkSKHfKWKlVQe7W6Bcx6/dMIbV9OrWiW
 tf1CxO4NTHIAAAA
X-Change-ID: 20261223-b4-vdpa-rss-key-d983b620925a
To: Dragos Tatulea <dtatulea@nvidia.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Cc: virtualization@lists.linux.dev, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798027290; l=4876;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=zU0se1SuwFhktvtqeatOxCdj2RS3Cps3Tocx3lDGGnk=;
 b=2wEfPwXQ2nPreFgA91ueb3/MJWom66lHpst/mb7tMNZTMGRMB/EFg+jntbV9KYkHVywHhfPDr
 ABiGkoyMsXEBB9HSh4v6I6JmFIyb48HcZF4HvS+YMswo+I52oBin/V8
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 8bit

From: James Sawyer <james@jamessawyer.co.uk>

create_tir() programs a fixed, built-in Toeplitz key, so which receive
virtqueue a guest flow lands on depends only on its 4-tuple, and anyone
with the driver source can compute it. A remote sender can therefore
pick flows that share a chosen flow's virtqueue (and vCPU), defeating
the spreading the TIR exists to provide.

Give each device its own random key, generated once when the device is
added and kept across teardown and setup.

netdev_rss_key_fill() is not used, for two reasons. The guest can see
which virtqueue each of its flows arrives on, and Toeplitz is linear in
the key, so a guest could solve for the host-wide key that the host's
own NICs use. And the TIR hashes symmetrically
(rx_hash_symmetric, i.e. RXH_XFRM_SYM_OR_XOR), so each port enters the
hash twice, as sport | dport and sport ^ dport. The fixup in
netdev_rss_key_fill() sets the key bit that maps a field's lowest bit
to hash bit 0 at every 16-bit offset. With the two port fields on
16-bit boundaries, flipping bit 0 of sport for an even dport flips both
inputs and the two contributions cancel, so with two virtqueues sport 2k
and 2k + 1 always share a queue (Sashiko pointed this out on v1; a
simulation of the fixup agrees).

Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
See the patch description.
---
Changes in v2:
- Use a per-device get_random_bytes() key instead of
  netdev_rss_key_fill() fixup cancels under the symmetric (OR/XOR) hash
  this TIR uses (both points from Sashiko's review of v1).
- Drop RFC: v1 asked which key to use; the second point settles it.
- Link to v1: https://patch.msgid.link/20261223-b4-vdpa-rss-key-v1-1-e4d3bc1a36ed@jamessawyer.co.uk

To: Dragos Tatulea <dtatulea@nvidia.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
To: Jason Wang <jasowangio@gmail.com>
To: Eugenio Pérez <eperezma@redhat.com>
To: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Cc: virtualization@lists.linux.dev
netdev_rss_key_fill(): keeps the host-wide key from guests, and the
---
 drivers/vdpa/mlx5/net/mlx5_vnet.c | 10 ++++------
 drivers/vdpa/mlx5/net/mlx5_vnet.h |  2 ++
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/vdpa/mlx5/net/mlx5_vnet.c b/drivers/vdpa/mlx5/net/mlx5_vnet.c
index a175f734517d..aa2b1b7ddcd7 100644
--- a/drivers/vdpa/mlx5/net/mlx5_vnet.c
+++ b/drivers/vdpa/mlx5/net/mlx5_vnet.c
@@ -2,6 +2,7 @@
 /* Copyright (c) 2020 Mellanox Technologies Ltd. */
 
 #include <linux/module.h>
+#include <linux/random.h>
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
@@ -1844,7 +1840,8 @@ static int create_tir(struct mlx5_vdpa_net *ndev)
 	MLX5_SET(tirc, tirc, rx_hash_symmetric, 1);
 	MLX5_SET(tirc, tirc, rx_hash_fn, MLX5_RX_HASH_FN_TOEPLITZ);
 	rss_key = MLX5_ADDR_OF(tirc, tirc, rx_hash_toeplitz_key);
-	memcpy(rss_key, rx_hash_toeplitz_key, sizeof(rx_hash_toeplitz_key));
+	BUILD_BUG_ON(sizeof(ndev->rss_key) != MLX5_FLD_SZ_BYTES(tirc, rx_hash_toeplitz_key));
+	memcpy(rss_key, ndev->rss_key, sizeof(ndev->rss_key));
 
 	outer = MLX5_ADDR_OF(tirc, tirc, rx_hash_field_selector_outer);
 	MLX5_SET(rx_hash_field_select, outer, l3_prot_type, MLX5_L3_PROT_TYPE_IPV4);
@@ -3922,6 +3919,7 @@ static int mlx5_vdpa_dev_add(struct vdpa_mgmt_dev *v_mdev, const char *name,
 		return PTR_ERR(ndev);
 
 	ndev->mvdev.max_vqs = max_vqs;
+	get_random_bytes(ndev->rss_key, sizeof(ndev->rss_key));
 	mvdev = &ndev->mvdev;
 	mvdev->mdev = mdev;
 	/* cpu_to_mlx5vdpa16() below depends on this flag */
diff --git a/drivers/vdpa/mlx5/net/mlx5_vnet.h b/drivers/vdpa/mlx5/net/mlx5_vnet.h
index 00e79a7d0be8..d88e6b9056c1 100644
--- a/drivers/vdpa/mlx5/net/mlx5_vnet.h
+++ b/drivers/vdpa/mlx5/net/mlx5_vnet.h
@@ -59,6 +59,8 @@ struct mlx5_vdpa_net {
 	bool needs_teardown;
 	u32 cur_num_vqs;
 	u32 rqt_size;
+	/* Toeplitz key of the RX TIR, private to this device */
+	u8 rss_key[40];
 	bool nb_registered;
 	struct notifier_block nb;
 	struct vdpa_callback config_cb;

---
base-commit: 52ea7895c537e60cb3b6e15831ab729d3f9fac2e
change-id: 20261223-b4-vdpa-rss-key-d983b620925a

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


