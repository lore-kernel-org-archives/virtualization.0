Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797039929;
	b=3w0GZ0PnxCzA7cHBLhwDB70TMm8nbt9DYQRc3nUUnDFboMWjQxkTl0TVTOxotwYMwGPr
	 mJgKl/qCh2H72SzQiKmW+TKlxHBMYDFlyq9ebfSjtn7DoZWqOaLCVrrZO+BSWvCNO2D/k
	 XmHFV9DPy/dYh35f6ND+3hpK5qUwE5hCu8sCVChM5H/Fl7H5fxBgxsM59ZR5gU/0l6IDd
	 lquo4fVVC6hn0LP10SzDH6ZdWaI+MgGEcd3hrOV+Td0yfB4nQLpVtkYGZBi3BdxBczSGj
	 7Q3dNi+4pcFjyw8grKUtFpRt1IB3ZdGfmEpMJgVcjAyBPii+4oglE0ewBM20eYIfS6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039929;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=9pnkG5JdMCFbcLt1xp+GCJX0JKWokg5zr+Oe2CZAyTM=;
	b=U6Vjy+OQKLwRrS+2WtI3zQmLB6kIDoPGbBOViA4+txc0DhmjfZbYEAGDiMyf2xJCG3L6
	 WTBXntfxhvu9NDGwYWUub3Ej/WJ6obWi11kjfNMe9KRjJkqtpbmC3Vdo9rP9olFHRkjsY
	 uj5SHWcQiucorNVogwCbpzib57g0Z2gqEs84rBCeBR+3p6neSivQJ2mrTfPPL4AuIwiwQ
	 ANj3Q7SABa92AfX3ReHbfIwCs1oVOLrg50y1M41nMTJhH6AnW18zcFF1VewS3kc8RMBAq
	 Cfz5diHMhovfXg/nUF0EXQIm/f+uyCkfXLbcI3mBMWSxignW6YYbaEMMDO6CZK7RGFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8ITOuKx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39BCB606A31A;
	Sat, 12 Dec 2026 01:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8ITOuKx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797039928;
	b=UrdJcW2Bs2dkKwnClQTcghNt/JaIfFuMJ9bXugcEoVU0/lkI2Y+pEhtYmBOVJXgmisEx
	 MLzrXJb2P9tULqDWmd8LSxdllvmFlA1YPcuL1grUtIsxGocLnHPjJJnDzHqxHRMzE4Kc8
	 xFbqU9wEw+wUHnp57kDIVgMc3X5tTchJLuOhbQupmm45aQEuzfR6vMWHX7lJTru9hyhhM
	 HW1NHMsLmZ5BRJ0fcmNnOWHK9GUyAotIHMe3SjaoHyInpKGkywBfPUx1vxjLHxzZf2eey
	 uAzuQ6ZfQXr0+yLmpErW/YPtt7q2HCuqZ+V7uqCJYx6+1HqjhMj0SxijtwQjjhvdaaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797039928;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9pnkG5JdMCFbcLt1xp+GCJX0JKWokg5zr+Oe2CZAyTM=;
	b=YCaIqDluvAqsznlUY0j+PAYbiTSukryQp0jOXC4EbMaD/2whiu2x90QDqSAl6IWiMemY
	 yCP/OJvdb0ehf7+yot1uC1xFkSRjdqafC0CX1eXTA58TUjUFV5mgcdOjhUW4b3ptWOhBk
	 KdwGTb5KNCPgt+xAaKNHYEILxIIUFqGOhq5jgc8pUrZ6VkM+R7HdHBmkYVdmFbVhQtX7V
	 CyGFSiVvppODRimPK9iaqVLIEbjfrqIwoypA1uedH1oS0ECqidIdY4xwS/5wXuS1TPBDQ
	 cBezVbo7wyMTuDzhALJ1iwIUNcaT8vMmTO3+N5Om+gGXfBMDcex2FFGYRmhG8/PUR8w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6FDCC1F01562;
	Sat, 12 Dec 2026 01:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039928;
	bh=9pnkG5JdMCFbcLt1xp+GCJX0JKWokg5zr+Oe2CZAyTM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=f8ITOuKxFV4rPejLeLwwK6vIH8NiFuEv/eTyyJzx/1XiCn8+P1jQM8u0Z33UOhs2c
	 n8R29QXYv7lAJ4fUZqsYYONpExBmpKWtMGuQB/VT77uqrUTjceEqAK/VgTDVUdAvxf
	 TXHv9XlNb/ESN6E+dE8xFsq7YRgctg2x0IdvpS3SELOdqmgliyA9j8NLWx3JThhQlS
	 Umui2qx3V0Naeww5s5076K1iMCvmeT4/Huji2pYSWqEB9lMCNOHhRVAlxjt6DFCrFi
	 SWiyPTnpOHZ9PIlegV1znlO6qnVUBOA0sNppq7EGaCyriyQ9+O8cmHsT85Bs1EZZe5
	 LoKKmxlakNwqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F347152BB9;
	Sat, 12 Dec 2026 01:45:27 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 01:32:56 +0000
Subject: [PATCH 6.1.y] vduse: validate virtqueue alignment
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-vduse-61-v1-1-7512e82ca665@certik.com>
X-B4-Tracking: v=1; b=H4sIAEekHGsC/zWMQQrCMBAAv1L27NYmSAx+RTxkk9VGJJFsW5TSv
 5soHmcYZgXhElng1K1QeIkSc6qgdh340aUbYwyVQQ/aKK00LmEWRqNwsEey2lgKdICaPwtf4+u
 7OoPpVf+Gy0/LTHf2U9u0kFwdUHHJj00JpzDl/MDm9/89bNsHuxTeP5wAAAA=
X-Change-ID: 20261212-vduse-61-087b8268bdb4
To: stable@vger.kernel.org
Cc: Jia Jia <physicalmtea@gmail.com>, mst@redhat.com, 
 Jason Wang <jasowang@redhat.com>, virtualization@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797039176; l=2966;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=BBmLPLRae+V+Mf2EyKsjnm+i5jAhj0uvgd+GJpk3GtY=;
 b=wYvsymw3l1k8pkx7HfMdi0dr9W9RmmHrCJyw9+u/jUTPvEXTgv/PUhmwAnPcG7xOpcOFkEr7G
 sO2m6rO67paDPTklDaUQRBVyE+R16gn5jNsiEuGOIfWaBdaLoFpexGj
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Jia Jia <physicalmtea@gmail.com>

commit fa2c25b4add57888acfa89e398389e267bff3dcf upstream.

vduse_validate_config() only checks the upper bound of vq_align. Invalid
values can therefore reach vring_create_virtqueue_map(). The split-ring
helpers use align - 1 as a bit mask, so the alignment must be a non-zero
power of two. A zero value makes vring_size() drop the descriptor and
available-ring part and vring_init() leave the used ring pointer NULL.

The VIRTIO spec requires the used ring to start at an address
aligned to at least 4 bytes. Reject values below VRING_USED_ALIGN_SIZE as
well as non-power-of-two values before they reach the virtio ring helpers.

Opening a virtio-net device created with vq_align=0 triggered:

BUG: KASAN: null-ptr-deref in virtqueue_kick_prepare_split+0xe3/0x100
Read of size 2 at addr 0000000000000000 by task systemd-network/1062

Call Trace (relevant frames):
 dump_stack_lvl
 print_report
 kasan_report
 __asan_load2
 virtqueue_kick_prepare_split+0xe3/0x100
 virtqueue_kick_prepare+0x40/0x60
 try_fill_recv+0x857/0x1250
 virtnet_open+0x189/0x460
 __dev_open+0x225/0x390
 __dev_change_flags+0x368/0x3b0
 netif_change_flags+0x56/0xc0
 do_setlink.isra.0+0x68c/0x1e30

Validate the value before it reaches the virtio ring helpers.

Fixes: c8a6153b6c59 ("vduse: Introduce VDUSE - vDPA Device in Userspace")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20260830023354.115333-1-physicalmtea@gmail.com>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.1.y has the older vduse_validate_config(); the added checks are
upstream's.

Tested on v6.1.194: x86_64 allmodconfig W=1 build of
drivers/vdpa/vdpa_user/vduse_dev.o, base vs patched, no new warnings.
Under QEMU/KVM, VDUSE_CREATE_DEV with vq_align 0, 2 and 6 succeeds on
the base kernel and fails with EINVAL on the patched one; 4 and 4096
work on both, and 8192 is rejected on both.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 drivers/vdpa/vdpa_user/vduse_dev.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/vdpa/vdpa_user/vduse_dev.c b/drivers/vdpa/vdpa_user/vduse_dev.c
index 6f8b3fa69b7f4..565ba59e5f007 100644
--- a/drivers/vdpa/vdpa_user/vduse_dev.c
+++ b/drivers/vdpa/vdpa_user/vduse_dev.c
@@ -1462,7 +1462,9 @@ static bool vduse_validate_config(struct vduse_dev_config *config)
 			 sizeof(config->reserved)))
 		return false;
 
-	if (config->vq_align > PAGE_SIZE)
+	if (config->vq_align < VRING_USED_ALIGN_SIZE ||
+	    !is_power_of_2(config->vq_align) ||
+	    config->vq_align > PAGE_SIZE)
 		return false;
 
 	if (config->config_size > PAGE_SIZE)

---
base-commit: 4560fa720c48d7341a248bbd0d722db71ba6b421
change-id: 20261212-vduse-61-087b8268bdb4

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


