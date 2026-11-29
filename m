Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=185.56.87.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1795983793;
	b=wkprx9AgIw9vh59/4GC0K3InMSP8FNGQqwj/wQPChVuKRC6BB2bSRkBn5XN8QWxd8gSK
	 Oser3j4/4hYuZTv+vpLWcUmbBcAK1wbLyXO68pQVXfT6oUFI+WQ4v4Z4mqyn6X8ED3maR
	 OZr2z4DG7Bc38SwXsBc/iGDG1vtPqNsfFLb4iDKybJnCiwLUcJWAS7X1DcA3b2j4eUm9v
	 vafZDzrOk3FyBIhqtotYqH1PKdw8xPTYTZQLSFg5HPlG7tT+JRFwIVHhp4aQ6o+pJY0ve
	 NpwsLyGTWY1l9KBuRiTwC6O+NGUg7Rn92itb7Vfs7V4yZqAqVeLJDvmtbyVtt5IkWlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983793;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=G3df1rhfHkV3jlWSCMHy/xDnAMT1B9m5hvUlstaZG5s=;
	b=ZJExI6GHSxIC4BKBOoGSuB54tj1TUSMKfm7D69yC4iaI8EVrSk9fQCEhiiIhba8kdtku
	 PRNMjXbhOJdHMJDrQMW1H1UtduyvlwT22D/ImvzTzVFg2VArs7rSpe3WmnR3BoHajR/MJ
	 8oOVjl/FEtOljb1Ktha1+wNMF+SiLSf+gRizdq3dRL2aiDD9GWcwjkAxijJ2KMp3vkB7n
	 aaM8nq6VanHsAvFLm1nvSwmFGmQcTutfe+OYVC0cSYaX+3hfOFcDDwh9T+83Ae2awjNL+
	 hMhAX3vK9TCzPQoEJuVDlEkLNnQSfvdBissrAzkSCpMlXUD6A57vAGUABtTYZABvI5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=H1785I8D;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=uOdqfw+h;
	arc=fail smtp.remote-ip=185.56.87.4
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC19606A325
	for <virtualization@lists.linux.dev>; Sun, 29 Nov 2026 20:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC19606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=H1785I8D;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=uOdqfw+h
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1795983792;
	 b=r75IOhZyfCpvKdt2wXY3NMgxUdCT2ilDJY443ZjIReNIUEyKhq2PWe+rh377btlzaNj0gSqxCe
	  ibe1PRDW4Aa4gZ27eLjUAknEu4vdcw8kaLAKAcTQLOlfu/8UysW6vaARk9+3lgxXppC6F4ruSg
	  /YQXSigSU3UrwgV63tdnJd9jooCMQb4RbmebMh136Cef1RHe2ASNxwdlLOO0McDGFNQTls8Oyp
	  Yp61AhCZGzdmliznKYTLhX5tzMfVbB261kYMOsLj9+dSKVlDulmSNp9KtV5kzorKS8K5PTnIzB
	  iotNAouZTQTL56ymeaJ2gj271qHo7mJ/DeNpUPeIESrW7Q==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1795983792;
	bh=TNWyxD/D05PkMYtiZdauOOeufi278+mbQoiDrwSSHA4=;
	h=Cc:To:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:
	  Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=ON+u+25JTP5oxMkidx0HQ1rrOiN33LoH0BN3VnpfrLOP9sy7zJPb71FnztgJ0o7zTFtfhbWlVv
	  jfE1XTXShGDsn1JVbF1hFE6J9KWEhTkN63eEKlA5GTrwf9G2ILunvLnBeCxR7wQX0Qa8vET1cQ
	  qAGi4rT28HMcMMWMxsFiPmUjYiTJ1I0Bna8LX53umPUkuG9JuAwIjjzHfj45mfyLci2Dkn+RQL
	  ORDBSeZ38zuaa9auzZiTY7i+n/yTA58ieddo/9TylB/r9+c5bwaVXpiN1gZ0EVdvHgqqwdfhNC
	  txzbHasmeZv3tMq1wi6Qv0ycBlFbdmw0PW6b4t5oCsk60w==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=G3df1rhfHkV3jlWSCMHy/xDnAMT1B9m5hvUlstaZG5s=; b=H1785I8D7SSXe372TY73pToa4x
	YnUdt8KS3PfzoXZsAM+3lpjgvjPc52OoLDvJCRcJpf2XsnV2Ggg8LeM5/5m2JCuqujuaXVg1i2qA8
	CrbXZbnoJn64oS2WOQ9heno4fQMBChUb09xNZP1XuaF1XwYhyfKhPU9DVdyjtiXbld+w=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-h034.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <francesco@valla.it>)
	id 1xXlQO-0000000FRnB-1P3G
	for virtualization@lists.linux.dev;
	Sun, 29 Nov 2026 20:23:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=G3df1rhfHkV3jlWSCMHy/xDnAMT1B9m5hvUlstaZG5s=; b=uOdqfw+hD/cll1gMilqe2081Tf
	rfW4XFjSnbLs9M4ndxCAsTxG9l347Tozb1uBzkT09raqQv/GA4FblP5nBLR2skzto4TdYCYHvaxK7
	GZb1QgK9H/6+nf3qhyHVEBzYFbPzG21C661bskpeDw+8YaZRoq8K4GFw09If4HJ/QgSo=;
Received: from [79.28.115.6] (port=62122 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <francesco@valla.it>)
	id 1xXlQK-00000000Lgi-0Oc5;
	Sun, 29 Nov 2026 20:23:00 +0000
From: Francesco Valla <francesco@valla.it>
Date: Sun, 29 Nov 2026 21:22:06 +0100
Subject: [PATCH] spi: virtio: move freeze/restore callbacks to
 virtio_driver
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
Message-Id: <20261129-spi-virtio-restore-fix-v1-1-97e99be95d24@valla.it>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrB0wURv0KtKF0WkdF0ZmUhHEu
 xvt8nvw/gOUhEmhzQ4Q2lg5LAkmz2CY+uVLyGMy2MK+jLEN6sq4sUQOKKQxCOGHd6zHqnbONd6
 XBaTzKpTmJ9y9/9afn2mIdw3O8wJmoDizegAAAA==
X-Change-ID: 20261129-spi-virtio-restore-fix-5d457779bb30
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 stable@vger.kernel.org, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3543; i=francesco@valla.it;
 h=from:subject:message-id; bh=TNWyxD/D05PkMYtiZdauOOeufi278+mbQoiDrwSSHA4=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNk8nfPkuspkXR62yur/mF8/ZcoBtkdFE0038j5RY848n
 31jvtjmjlIWBjEuBlkxRZaQdTfu7Zlr/i1tA+MjmDmsTCBDGLg4BWAiytMZ/imnXD+fVcBUv9Al
 p/XXm4Ssa1fU7J6u2MS76L9iRLetZAsjw6vFMmtO9BtxSQe77bwmU8FkPHtNzzafWvni7VHX9PY
 cYwQA
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - lists.linux.dev
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: 6e8ad6f4737a0c35af59b68646c689f8
X-AntiAbuse: ID - 6e8ad6f4737a0c35af59b68646c689f8
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xXlQO-0000000FRnB-1P3G-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

A virtio driver needs to route its freeze and restore callbacks through
the virtio framework rather than generic pm, or the restore callbacks
from its parent (that runs before the driver's) will mark the driver
ready before it can re-create its virtqueues, leading to a dead
communication and violating the virtio specification. At driver side,
this also leads to a hang at first SPI transaction after resume.

Move the freeze/restore operations to the corresponding virtio_driver
callbacks, so that the virtio core takes care of them. This aligns
the SPI driver to what other virtio drivers are doing.

In the restore callback, call virtio_device_ready() before resuming the
SPI controller; in this way, the device is correctly notified of the
readiness before any request can arrive from the driver.

Behavior reproduced and fix tested on QEMU.

Fixes: f98cabe3f6cf ("SPI: Add virtio SPI driver")
Cc: stable@vger.kernel.org
Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 27 ++++++++++++---------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index 2eeb79ff5aa2..c163cfb74910 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -365,37 +365,38 @@ static void virtio_spi_remove(struct virtio_device *vdev)
 	virtio_spi_del_vq(vdev);
 }
 
-static int virtio_spi_freeze(struct device *dev)
+static int virtio_spi_freeze(struct virtio_device *vdev)
 {
-	struct spi_controller *ctrl = dev_get_drvdata(dev);
-	struct virtio_device *vdev = dev_to_virtio(dev);
+	struct spi_controller *ctrl = dev_get_drvdata(&vdev->dev);
 	int ret;
 
 	ret = spi_controller_suspend(ctrl);
 	if (ret) {
-		dev_warn(dev, "cannot suspend controller (%d)\n", ret);
+		dev_warn(&vdev->dev, "cannot suspend controller (%d)\n", ret);
 		return ret;
 	}
 
 	virtio_spi_del_vq(vdev);
+
 	return 0;
 }
 
-static int virtio_spi_restore(struct device *dev)
+static int virtio_spi_restore(struct virtio_device *vdev)
 {
-	struct spi_controller *ctrl = dev_get_drvdata(dev);
-	struct virtio_device *vdev = dev_to_virtio(dev);
+	struct spi_controller *ctrl = dev_get_drvdata(&vdev->dev);
 	int ret;
 
 	ret = virtio_spi_find_vqs(vdev->priv);
 	if (ret) {
-		dev_err(dev, "problem starting vqueue (%d)\n", ret);
+		dev_err(&vdev->dev, "problem starting vqueue (%d)\n", ret);
 		return ret;
 	}
 
+	virtio_device_ready(vdev);
+
 	ret = spi_controller_resume(ctrl);
 	if (ret)
-		dev_err(dev, "problem resuming controller (%d)\n", ret);
+		dev_err(&vdev->dev, "problem resuming controller (%d)\n", ret);
 
 	return ret;
 }
@@ -406,19 +407,15 @@ static struct virtio_device_id virtio_spi_id_table[] = {
 };
 MODULE_DEVICE_TABLE(virtio, virtio_spi_id_table);
 
-static const struct dev_pm_ops virtio_spi_pm_ops = {
-	.freeze = pm_sleep_ptr(virtio_spi_freeze),
-	.restore = pm_sleep_ptr(virtio_spi_restore),
-};
-
 static struct virtio_driver virtio_spi_driver = {
 	.driver = {
 		.name = KBUILD_MODNAME,
-		.pm = &virtio_spi_pm_ops,
 	},
 	.id_table = virtio_spi_id_table,
 	.probe = virtio_spi_probe,
 	.remove = virtio_spi_remove,
+	.freeze = pm_sleep_ptr(virtio_spi_freeze),
+	.restore = pm_sleep_ptr(virtio_spi_restore),
 };
 module_virtio_driver(virtio_spi_driver);
 

---
base-commit: ca20d5a011d35fc25e328fe31ac47f7aae557c5a
change-id: 20261129-spi-virtio-restore-fix-5d457779bb30

Best regards,
--  
Francesco Valla <francesco@valla.it>

