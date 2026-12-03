Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311535;
	b=s0GWXY4sYJCNFuPMTzfsmZb1aKZn0ia6tH/ze0/jlAmh4I13EUEfn/U1tO6WFpka9JWp
	 pOKSl2dZVR8H+giy5OpQP5Pgoiy3PM7WMJNshmJ48bMaG8QE1G+9rwVnFywnap+jiNE9X
	 XtHDqd3KGXC8XN70pnqGqI0WmvG4wSUHEjQSmjJ7YC+VPzNdifzzihY8jAeAOcA3QQgK/
	 j+5f752tyZ3an/7DLeBBHjBY+cmk/41bmflos5o4hYcvGHJhOt9H5ku3k1MHcmJWVtwGm
	 oIijbehDRx4RA1k/YElUT8N1LD6lFPYNOip/yvY6zkQnvmm0D3FaXxfnI8Z9Qa9qZNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UCO2w/e+kW4HLJgh4BbvU633QYW1AM3qtIQwUcWzs2c=;
	b=3CfbmgxSyZqYCi6KbOV16tdjqt18pYjI+SYuqLtLd2+TDve0w61OPSE7T2Kvb+oyabwK
	 aArXfg9mTinAPqh5jpCC4eRI1GLZ6PoBBrWq2tSqFVBozDzWRRof4c/L4HMAajoKio28J
	 LhrRoM+rU+Hl8/8pQ7r/QOA1K6488qcS9pdCDBCJLIuVlGKOvxP577axUENdvmriWtsYd
	 APTnm9812pT1qBCB3Elsx/fBHpH4WocCRs1nYkb/3y7eOgSIZePKG4O/0AcQ6Kn1dxXf6
	 9bLgUQk1aRI2RRP6h5918bl/6rU6wdr4AY+OABkX/8hQvVpctytLX6be+N293dbGztA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2UrMV14;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41C4606A32C
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 15:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F41C4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2UrMV14
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-57e47de950fso5439929b6e.0
        for <virtualization@lists.linux.dev>; Thu, 03 Dec 2026 07:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796311534; x=1796916334; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UCO2w/e+kW4HLJgh4BbvU633QYW1AM3qtIQwUcWzs2c=;
        b=X2UrMV14F5ByjO5g7SUQ7nouZzIk7yuNpcQH5t9Ygo5CeaPr2tR9Yz1Mym91Gphebm
         GoSyze4ez8sOx61EsdRUPmVI2y/vmRB7l5+H+7AWuNIVuu7eApJwMlydG5/6mhsbeO0W
         /i0O5IZTHbYRD4oBjZedeUdrXxoRNLV6bKwyfF5K5e7pAVdfWBC2lorwvXJbJPuZ/Xh1
         MQ5DZN5ACfbgJ4/3SWxQP6pcdiBJfLb+empOyMKAOG+phIgM1GRELbtiteD083atkFYV
         nnPkyUpt0qLvhq6UBiYaebnNl/6ZHjtszdvPZ26ZFn+iwcucPjeWr62kdRVnc3f5qUYF
         xlJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311534; x=1796916334;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UCO2w/e+kW4HLJgh4BbvU633QYW1AM3qtIQwUcWzs2c=;
        b=ufpnwxMYmqUJJp8UhOPdfryJ8QlC8KxGmbvS8rWKq82chZlWQQ8pgIRC2zJGf7OUft
         ZEiBLDfrmi4t9QIB6DcM2i7b7K9Zxe75UOjOIwTqP+J1MRW2muapriwD6meuYWqejxE2
         uXjh3cJj/HX/Lhp8h19PnlBhPIz/hyVOK+HOYHHUEaH+G7+xErmG+NXm4bytyx1juR8g
         gcgmjU89Y9hS1WjnOLfsAuipAKz6H4VKE6ydOwV5twEZdnhcZCb9avi5cf3bGnkhmT0q
         d538x9TJqWZ9Im+FawMUzLFun4bew1dzrcFvluHRSxN4czqBif9YoHbt2D6PTYSkHaM0
         2elA==
X-Forwarded-Encrypted: i=1; AL+hErFnJtRIm34zV7YNWEOy06axiW0t0zzratpODdI0L9E/z2LeZWNI5FlrnJs2JQRocfNEg5sGe4VFvoJjbx057w==@lists.linux.dev
X-Gm-Message-State: APuU4Z8is1wdSFE+JsDh4PhfRz1g/7eht6XZ7ZbHLFgMDnBbHXv2TW6t
	0nxFccWgZFeKQlWS2TsiqeYNHvpuGLzuqm4O3zZ6xAkAOlv9MJsIdLTb
X-Gm-Gg: AZFdTZdY9mNJ+DkfDXkm9qewyZnJYX5Ihblvik8is3UPw28t+H5NWO+k5iutGYe1jOT
	VEU/hWdahdERdHWGz5GbZ7E7kIcyx+30DOAvOJ6TDe8FPF3jspEmHvNiXx36C/0iw0lVw+XK8UZ
	LV7HYorwFCmW5dxs+N9yap4l6KOWXxeYStPGNjHS1amwVpskbRyvMbK/k5fQNUcQQbsaVCZ3YDo
	7KY3Y8eyAUgMhLq3Ok7VSCJ01yBYyOx5n7k0tU32qeHuUqwb+XX/3Pd23rt/vyNXQxe1pZEd3kK
	iWxwjh+gdIfPnZ7hOhUwMqqyhOjzX9vPvnZlqmUVYK02i8bIlOun34u7IgtDhvx5tCj0ooY+9Ph
	l59wu0GMRonkPrUTfgLuM7LpCn+A3U2Hmez8inrBVhqeh1TRX1JP9NvaGVCtRd2ivSGNHw7WrAN
	ByUdvtHkdKyTld0dGNVCV121+BPHOJuBSvb7XGch54RGAkl2Kq5ElAjZkDoqXYoqM/XFLrb1eAt
	uwOzRgIjack3Grde0BF7spyuS1K/AIkyoDsMxzoUoAZ+eLJAjB7LymrEawbSh23b9ybgjSlruca
	i1LnhLwmkd53DxGXRaFCC+PVgV08Oa07uXEU2IyoTiOoiDSWbB2NlmHKkfQMvMwipvIihNy491q
	empTriuXM/ehl3HAUHOriu5AG9t0Hzq2PGtPDhY61RgiM8BsR7FMRQ04Qyy/Y4exVdh4=
X-Received: by 2002:a05:6808:1307:b0:573:b907:d555 with SMTP id 5614622812f47-57a07715062mr50440285b6e.9.1796311533833;
        Thu, 03 Dec 2026 07:25:33 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm36989287fac.8.2026.12.03.07.25.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:25:33 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v3] vdpa/vp_vdpa: Wait for device reset to complete
Date: Thu,  3 Dec 2026 15:24:50 +0000
Message-ID: <20261203152530.1953781-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

vp_vdpa_reset() writes 0 to device_status and returns at once, but the
virtio spec requires the driver to wait until device_status reads back
0. With a device that takes time to reset, the vDPA bus driver can set
the device up again before the reset is done, and the late reset then
wipes that setup; the device may also still use the old rings. Wait for
the read-back, as vp_reset() does.

Fixes: 64b9f64f80a6 ("vdpa: introduce virtio pci driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
I used an LLM to write and run the test below.

v3:
- Tested in QEMU/KVM, including a QEMU that completes the reset 1 to
  100 ms late, which shows the bug (see below).
- Shorter changelog that describes what the test shows. No code change.

v2: https://lore.kernel.org/r/20261116030152.1704527-2-oss.patchbox@gmail.com
v1: https://lore.kernel.org/r/20260926211507.1330179-1-oss.patchbox@gmail.com

Tested on d06ce6f1eb5e with KASAN guests in QEMU/KVM (q35, intel-iommu)
and a modern-only virtio-net-pci device bound to vp_vdpa, using it
through virtio_vdpa (vdpa dev add, traffic, vdpa dev del) and through
vhost_vdpa (VHOST_VDPA_SET_STATUS 0, then read the status back):

1. Stock QEMU 6.2 completes a reset at once, so device_status reads 0 at
   the first poll. Both kernels pass 20 cycles of each.

2. A QEMU v11.2.0-rc1 with a test-only change completes the reset 1, 2,
   5, 10, 20 or 100 ms after the write of 0, as a slower device might.
   Without this patch every boot failed, 3 of 3 at each delay: the late
   reset wipes the setup that follows it. Depending on the delay, the
   virtio_net probe fails with -95, no packets are received, vdpa dev
   del never returns, or vhost_vdpa reads the old status right after
   SET_STATUS 0 or fails its next setup with -EINVAL. At 100 ms:
     WARNING: drivers/pci/msi/msi.c:816 at __pci_enable_msix_range+0xb3d/0xdc0
     WARNING: drivers/vdpa/virtio_pci/vp_vdpa.c:224 at vp_vdpa_set_status+0x412/0x630
     WARNING: drivers/virtio/virtio.c:380 at virtio_dev_remove+0x182/0x1e0
   With this patch: 10 of 10 cycles of each at every delay, no warnings,
   3 of 3 boots each.

Like vp_reset(), the loop has no bound, so a surprise-removed device
that reads back all ones keeps it spinning (pointed out on v1). I kept
it the same as vp_reset().

 drivers/vdpa/virtio_pci/vp_vdpa.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/vdpa/virtio_pci/vp_vdpa.c b/drivers/vdpa/virtio_pci/vp_vdpa.c
index 646efd9384fb..eba82ff253ea 100644
--- a/drivers/vdpa/virtio_pci/vp_vdpa.c
+++ b/drivers/vdpa/virtio_pci/vp_vdpa.c
@@ -8,6 +8,7 @@
  * Based on virtio_pci_modern.c.
  */
 
+#include <linux/delay.h>
 #include <linux/interrupt.h>
 #include <linux/module.h>
 #include <linux/pci.h>
@@ -236,6 +237,9 @@ static int vp_vdpa_reset(struct vdpa_device *vdpa)
 	u8 s = vp_vdpa_get_status(vdpa);
 
 	vp_modern_set_status(mdev, 0);
+	/* Wait for the reset to complete */
+	while (vp_modern_get_status(mdev))
+		fsleep(1000);
 
 	if (s & VIRTIO_CONFIG_S_DRIVER_OK)
 		vp_vdpa_free_irq(vp_vdpa);

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.56.1

