Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798121456;
	b=h+PmGHM+F2Lg06P92b5IIIUcm+Otkr6giCQo1B/cFKb28x3XDvTcNhdAinyYQOz9bOi0
	 Pz72eKkwSpL/j0P32jrXognMLjqLA3Uz7j2lHLpb3h1Qo21ssKnN2dprCvjyT2aSjuL8j
	 BJ7makCELEGVJ0s4uLGzMc1+MlghLTYrHpHtfgcoMuC/dH4iT85+jhbP7S9MI0qiJlL7r
	 +1swZMKppLMN3dTzIm3/x3tD7w9NtNtSWU3kfYSlrdZ5eT3gqatIuybn3YWjgxPskHCkm
	 oHUe4UYn1OeGIspAeUPoP/ucqLs3R99oGOkVb+O2AtdJWO5DehJmq31Y6r+9awi6Cxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121456;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S3q26ujqTarhqvysjVlsBONiWVI6FM5d6bxgFgzn0+I=;
	b=2SCJYZLrhXQOJ8Q1ETupjaQx+xK1uDrpJLEC2bRAbdQYvi7thuzONjr3aJB/1bm8V2x9
	 7Iba/Rsc8nv1s6mbNgUn6Zav6uyvNdpQe5eAjAyF98eEhTTQQF0vexliVQnRAOjp3AxnT
	 kq6EgccbSRq9odWxWfFXd7VsxbCMb2rqss5HcJCto/rA46kAE2+JozflPOAPjGFJ3naPZ
	 ZAL13ywf9NxcMkq6ef5/HOYQSnmPfg+KklU+O0tEKLUPsd3OpjKdUCcc89w52kkvJQmu5
	 2RQCK0eYr/3jxAtf7dGbWZAykj2sR/RlUudUsXmULyshI7ETuFyrAixbqPbr5eijndA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fd4Grt50;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07000606A31A
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 14:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fd4Grt50
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798121455;
	b=SFy2I+DVx3AeXSG3/PTHhWKgytmvWxzuLnU/nSeG/DQnQvyVNkMLG15BCOX4N0FpUKTM
	 E4qqKAEbQAOnBE5JwCcgsecHfnjsMwg8aMfm8ruFhaQtpl1tEMCC055y7e0Ohs+SrOPjV
	 5NOOQRyA3L8QGhl7H4ts42kSv1IoxA0tCZwC13UeUjNWnl9vWgQys3fGzyXhNRPeBoNz1
	 BcFyDIr7bxBSKRjGbpqR/gbPINgQeh4spA3fRImeuRLbqXhatTSQXKZZ2V7xwh4m6jmtX
	 m61K8RcQfC4P2lqEa15ZkGPqFrEstcWeFIfrBIA00kMm0jVBRKAuzkVb8WRE3JAJxiA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121455;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S3q26ujqTarhqvysjVlsBONiWVI6FM5d6bxgFgzn0+I=;
	b=pzc0hcvt/fJAvYBqlWCwCGwfEPzlIQlNZkutOYzWCu67HgOWQpUAoKeEJ4UHm1WhIESa
	 z1q3ZiYjn1j+E/BzSo3BXVQNLcYfmz1e6MszWWj/fNGzRdUbW9zR3OY96fMk6yvs45YmZ
	 m9WKuwVwtPUtv3VZOMvIQYLijB3yfgRJUGmHbcT3qbkVoxoWvM6XkZRo+/hxXC6yESI3a
	 9d8mwUJkvfBWe+3V3o0iCUKkkxgHV/WVNwTxQlXAJj+XEdLtw5KmgGx2sSBpshiO/gsAU
	 uFt9Icmjbsm/HWcNGZE6DtkPsunvFreF00uNm7f61Wd+SCixasve9QaznUesBGeWYjw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0CBE01F000D9;
	Thu, 24 Dec 2026 14:10:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798121455;
	bh=S3q26ujqTarhqvysjVlsBONiWVI6FM5d6bxgFgzn0+I=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=fd4Grt503acU+nu2ylWAcj4g/KjbIeV3IQhCPPI20y5mPZ528K+T9QuoGqiLf9/r5
	 gJRxgbjtWKlLukM/VvsSlx6Sis3/n9WfnIrZwKr3zom2NkMBJahRXKkJEhXQyUi4+J
	 A8+lCipgqKn2mJXVn7znoRs67iTObW9v+/UXsIkYrC3ZjjeiBIE6ZHsS+9zgXIT3iu
	 Rz6Yuqc3a2ydVTZQjuifLHFPPIKLzhefMlMppItYFy6BFj/yfmCVcS7BWeN20eSL+C
	 bl750xyEWaC/SIDINQLMS/RjYRiPzTDg/vjQac3c7t73G30ddO6hNmHJTZnHC8Bbdl
	 ViIOSMtI1cWNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9123C5758A;
	Thu, 24 Dec 2026 14:10:54 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Thu, 24 Dec 2026 14:10:53 +0000
Subject: [PATCH v3] vdpa/mlx5: do not use a fixed Toeplitz key for the RX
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
Message-Id: <20261224-b4-vdpa-rss-key-v3-1-b7066af56459@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XNQQ6CMBQE0KuYri2hv4DgynsYFy39SCEC6YcqI
 dzdgluNy0lm3iyM0Fkkdj4szKG3ZPsuBHk8sLJW3R25NSEziCETAJLrhHszKO6IeIszN0UudQZ
 xAaliYTU4rOxrF6+3T6ZJN1iOG7M1aktj7+b90out91v3gguOiZG6FEpmaC6NeiCRes7oorKPp
 pZtLx7+OBCc5FSlujKQ5RK+Oeu6vgExk28YEAEAAA==
X-Change-ID: 20261223-b4-vdpa-rss-key-d983b620925a
To: Dragos Tatulea <dtatulea@nvidia.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Cc: virtualization@lists.linux.dev, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798121454; l=5904;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=bzihVQJFjdjFYIv54Xm9OgCgVNbbu8VYufUeGRFa+Wo=;
 b=+lGy2N6UeSA8pCc1AYdPQe5ljmasoehho/HhCVKXRRQabRUOl2sc8VcgjzG8qylaXKI//0kav
 5lXHzHnEUTwCpum0S6A5INO+XXhCq9XfeSX9B2gPJ4YvOzMExu65+Dl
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

Give each device its own random key, generated when the device is added
and again on every reset that tears down the virtqueues, so the next
user of a /dev/vhost-vdpa-N device does not inherit a key the previous
one could have learned. The key is kept across mlx5_vdpa_change_map().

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

The problem was found with an AI coding assistant (Claude, Anthropic)
while auditing unkeyed hash tables in the kernel. The assistant also
wrote the patch and this changelog. I have reviewed all of it.

Fixes: 1a86b377aa21 ("vdpa/mlx5: Add VDPA driver for supported mlx5 devices")
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
See the patch description.
---
Changes in v3:
- Disclose AI assistance in the changelog.
- Regenerate the key in mlx5_vdpa_compat_reset() when the virtqueues are
  torn down, so the next user of the device does not inherit a key the
  previous one could have learned (Sashiko).
- Add Fixes: tag (Sashiko).
- Link to v2: https://patch.msgid.link/20261223-b4-vdpa-rss-key-v2-1-47f5bfd26832@jamessawyer.co.uk

Changes in v2:
- Use a per-device get_random_bytes() key instead of the shared key from
  netdev_rss_key_fill(), which would expose the host-wide key to guests;
  also, its fixup cancels under the symmetric (OR/XOR) hash
  this TIR uses (both points from Sashiko's review of v1).
- Drop RFC: v1 asked which key to use; the second point settles it.
- Link to v1: https://patch.msgid.link/20261223-b4-vdpa-rss-key-v1-1-e4d3bc1a36ed@jamessawyer.co.uk
---
 drivers/vdpa/mlx5/net/mlx5_vnet.c | 14 ++++++++------
 drivers/vdpa/mlx5/net/mlx5_vnet.h |  2 ++
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/vdpa/mlx5/net/mlx5_vnet.c b/drivers/vdpa/mlx5/net/mlx5_vnet.c
index a175f734517d..89bf2a9a5d21 100644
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
@@ -3313,6 +3310,10 @@ static int mlx5_vdpa_compat_reset(struct vdpa_device *vdev, u32 flags)
 	if (vq_reset) {
 		teardown_vq_resources(ndev);
 		mvqs_set_defaults(ndev);
+		/* The next user of the device must not inherit a key the
+		 * previous one could have learned from its RX virtqueues.
+		 */
+		get_random_bytes(ndev->rss_key, sizeof(ndev->rss_key));
 	}
 
 	if (flags & VDPA_RESET_F_CLEAN_MAP)
@@ -3922,6 +3923,7 @@ static int mlx5_vdpa_dev_add(struct vdpa_mgmt_dev *v_mdev, const char *name,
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


