Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796466471;
	b=sZ3NhVdrjn+ZcYaKDTO/0/xFsuAOkL6lhXbmx26zFgzc7lKGRGmImX4BBzZA/+PFjBiw
	 1vSU8hHD2EbFif2vWDkfI308pBmLDummgoyTvQrqjasfzsipYpbdsN+APT2+IsIygZoxj
	 nmLiUhpo6+Beuu9vLUk6Bk5j8zHe92wfIwbSEE8LZnlsZM6TB31BkOkAPSk6NQ0d4yU2p
	 wcLmxf7cdzGbCwJxuVRRvW637WqSsC3FfRCeQfsVm/5OpNDMdKa+qTtUw+GjL0jUydGFY
	 uMcRFmyTIrzOhE8fkifi17h4DbP3HtzHZDS31FuAZf54Mzj8ya+upVBrKL86UgMWTHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796466471;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=PL7OwdGgPGc6BIQ7z/bQnsP6CIIVBi5V8HRpB/r9Zeo=;
	b=4fS1xsbdN7gz1sycfrQstORoOF4EfwqbAS9eTdkfST5mT5Qo+AmQ0EzGRcd4/HrWUcpu
	 C9x/mLpZDUqjbUl/gQR+nGPFFXNHfbJxu2waL9k3vjTBgTeHxQ26QGC0kVi2E9jOH/xSg
	 NUQOE9fANjIzHaw4m3PCf6Mp1KaggVeWVC9oogOqZxPNgn3NfkpK0+Hmx6ywq4aWX7aki
	 EidFYP2rMIO15EaNN13sxr5gtcj02v8y70Gua0rmu36MkNAQMv1BqC0lwLLpIoSCJ3YvE
	 xeJ3XQ3EPiXSeuXy6MxgVbeHGo6+w+aTmIYVMYkcY4Xbk9+oN9Td3gmiyZx32pw5ysg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="LF9Rr4/1";
	arc=none smtp.remote-ip=91.218.175.229
Received: from mta0.migadu.com (out-229.mta0.migadu.com [91.218.175.229])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF512606A322
	for <virtualization@lists.linux.dev>; Sat,  5 Dec 2026 10:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF512606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LF9Rr4/1
X-Envelope-To: virtualization@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=QjAb5Uvx9/+a4vzSQsRuMhNIZxXKh2oLKcnTnGSPfio=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796466467; v=1; x=1797071267;
 b=LF9Rr4/1gZQZmJdWPzEOj7baSyBnrVRJpTlXMAPmcFvIR7zmh1DkVG6jb1/UIQ5CBeAOc7oT
 8cVR4mTWHbbteu7GYOKdtOYyHkmcQgtCXlyduwNXfc6iCVzTGYFkocDakfJf8NJZyrc4hnbPEmN
 Oy/Vglp+QZfX76ND1NxQth/A=
X-Envelope-To: virtualization@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 748146cd559c95a5;
	Sat, 05 Dec 2026 10:27:47 +0000
X-Mizu-Trace-ID: 748146cd559c95a5
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Sat, 05 Dec 2026 18:27:26 +0800
Subject: [PATCH] virtio: reset the device when probe fails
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
Message-Id: <20261205-virtio-reset-v1-1-c2203390b005@nxp.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqAIBBA0avIrBN0IBddJVpIjjUbjVEkEO+et
 HyL/zsUEqYCm+og1LhwThN2UXDePl2kOUwDGnQWzaobS+WshQpVjeYMPkTnvIswk0co8vvv9mO
 MD+FmKrheAAAA
X-Change-ID: 20261205-virtio-reset-20cdadf66a6f
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Cc: virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.14.3

From: Peng Fan <peng.fan@nxp.com>

A driver probe can fail after the transport has already enabled the
virtqueues. virtio-pci only clears queue_enable on a device reset, and the
modern delete path does not clear it, so a failed probe leaves the queues
enabled. Because register_virtio_device()'s reset is not repeated on a
later sysfs bind, setup_vq() then rejects the still-enabled queue and the
device can never be bound again.

Reset the device in virtio_dev_probe()'s error path before marking it
FAILED, so a failed probe leaves the device in a clean state for rebind.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
A driver probe can fail after the transport has already enabled the
virtqueues. virtio-pci only clears queue_enable on a device reset, and the
modern delete path does not clear it, so a failed probe leaves the queues
enabled. Because register_virtio_device()'s reset is not repeated on a
later sysfs bind, setup_vq() then rejects the still-enabled queue and the
device can never be bound again.

Reset the device in virtio_dev_probe()'s error path before marking it
FAILED, so a failed probe leaves the device in a clean state for rebind.

My test code as below, two parts: a test ko, and a userspace program.

---------------Driver-------------------------
// SPDX-License-Identifier: GPL-2.0

static bool fail_first = true;

static int vpt_probe(struct virtio_device *vdev)
{
	struct virtqueue_info info = {
		.name = "vptest",
		.callback = NULL,
	};
	struct virtqueue *vq;
	int ret;

	ret = virtio_find_vqs(vdev, 1, &vq, &info, NULL);
	if (ret) {
		pr_err("VTTEST find_vqs failed: %d\n", ret);
		return ret;
	}

	virtio_device_ready(vdev);

	if (fail_first) {
		fail_first = false;
		pr_info("VTTEST injected probe failure after device_ready\n");
		vdev->config->del_vqs(vdev);
		return -EIO;
	}

	pr_info("VTTEST probe succeeded\n");
	return 0;
}

static void vpt_remove(struct virtio_device *vdev)
{
	vdev->config->del_vqs(vdev);
}

static const struct virtio_device_id vpt_id_table[] = {
	{ VIRTIO_ID_INPUT, VIRTIO_DEV_ANY_ID },
	{ 0 },
};
MODULE_DEVICE_TABLE(virtio, vpt_id_table);

static struct virtio_driver vpt_driver = {
	.driver.name = "virtio_probe_test",
	.id_table = vpt_id_table,
	.probe = vpt_probe,
	.remove = vpt_remove,
};
module_virtio_driver(vpt_driver);

MODULE_DESCRIPTION("virtio probe-failure rebind test");
MODULE_LICENSE("GPL");

-----------------Userspace code snippet------------------------
static int scenario_probe_rebind(void)
{
	char dev[128];
	int ret;

	if (find_virtio("virtio_input", dev, sizeof(dev))) {
		vlog("VTTEST probe_rebind SKIP: no bound virtio_input\n");
		return 0;
	}
	vlog("VTTEST probe_rebind device=%s\n", dev);

	ret = writef("/sys/bus/virtio/drivers/virtio_input/unbind", "%s\n", dev);
	vlog("VTTEST probe_rebind unbind rc=%d\n", ret);
	usleep(200000);

	ret = insmod_file("/test/virtio_probe_test.ko");
	vlog("VTTEST probe_rebind insmod rc=%d\n", ret);
	usleep(500000);

	if (has_driver(dev, "virtio_probe_test")) {
		vlog("VTTEST probe_rebind FAIL: first probe unexpectedly bound\n");
		return 0;
	}

	ret = writef("/sys/bus/virtio/drivers/virtio_probe_test/bind",
		     "%s\n", dev);
	vlog("VTTEST probe_rebind rebind rc=%d\n", ret);
	usleep(500000);

	if (has_driver(dev, "virtio_probe_test"))
		vlog("VTTEST probe_rebind PASS\n");
	else
		vlog("VTTEST probe_rebind FAIL: rebind did not bind\n");

	return 0;
}
---
 drivers/virtio/virtio.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/virtio/virtio.c b/drivers/virtio/virtio.c
index c8be1a3f479d..bf3ae7210456 100644
--- a/drivers/virtio/virtio.c
+++ b/drivers/virtio/virtio.c
@@ -362,6 +362,12 @@ static int virtio_dev_probe(struct device *_d)
 	return 0;
 
 err:
+	/*
+	 * Reset the device so a failed probe does not leave enabled queues
+	 * behind (virtio-pci queue_enable can only be cleared by reset), which
+	 * would otherwise make a later rebind fail in setup_vq().
+	 */
+	virtio_reset_device(dev);
 	virtio_add_status(dev, VIRTIO_CONFIG_S_FAILED);
 	return err;
 

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261205-virtio-reset-20cdadf66a6f

Best regards,
-- 
Peng Fan <peng.fan@nxp.com>

