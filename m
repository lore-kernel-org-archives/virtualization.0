Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024029;
	b=g/YzEjNVbiQPV91XZ61kx9Emzydmgtp8SXxiitIcVr/Ii4XTf2ZEoA7oMxWj41Kwyw6+
	 xYcqupZ63eEv5UYpP6gzg2EnjmIwt3J/x1aRq+LXkM+ZnBfgHkHKMS6q9haIyV9DGZXjC
	 A4g3BRce6NBRMafI9MZBMyXm01O+2EIZBHmF7sVqEgYKAPJ5YKhgS1Q4q5NSZDrcEHSAa
	 +TyKfyQiUTTaNiyx8zP5QWqbSRuiwj0nRVj5p9VxKY8F6GFuMO2xUqj+yUPJ/XBPYW28C
	 2oXpya8n7I3i0+AULHXb5Z9xgy2dyUwf9vsGH6JqYWp3BhpZftB298+n6UUvPDegx8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024029;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=YE+TtW2CbqVLaj+SS5MszBhwfMHDt0ueaoUALFDBMfM=;
	b=oU0Iak5C7f3YOrcyqNPrNwsm+NMBgOjNt/8VJrnQ6h74wvqBvKbf1225pBYWYulE21vD
	 OYewekCg1q1xfJ+m2pvV/3+cQ9y8vSw3q5Nvo4zOu/7MiywjbDz6vimhdUDz8VY6R09RG
	 dLFd9iDNNCXMRVjV6mSMhDK9h+QbbeKnL7RcXVIG+belFlBd+SOqHLcS9lYZAwFENdZyK
	 jljnZgkKJtaVNXYMKZzEoKJTThTVUJ+yJRGz8K4enB++ogKDL3OiLfPUpwctuIyOB9M4H
	 7WH3ZKkmR1WZ0N9lBjyasWRJ+krXh8Wh27RbQiaaUokKHaj/xMl15oMK6meSa1M0+BQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=01c6P4fo;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=ozFZpOqk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.7
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7332606A336
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 21:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7332606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=01c6P4fo;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=ozFZpOqk
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1797024028;
	 b=VKcVMdfL4hoRL5JE9xoiNPdEHJNASeJOWF0+xEC5qks/QffXXJV+tSMg3k8aWlIlsUuBSKi39X
	  KoX46vly1UGwLM0tDl2mxGZ3ZdHlyBGmKc1DxB0oMl2KJrNQP8E1f6Qv+DvZoJ/j9OuZ2jlbL7
	  SjjHPY27R4g5UziSNKkrtoItoN86n6cYR+lgH2xsYWbOixxuM1XM7mCbcWbyR0yUIkKubsqOh2
	  cc2g6+Nd3gptj2ke4mn+lBeLKpEgcuXI8J4cexHvHO0MpZci9+WZwAI3o44H0FA5PV370vAuk2
	  2tKH/eNAm6ZLCRbkH6V7VdimLccJhOpwyw78AQOnzP+VtA==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1797024028;
	bh=WYtPj/xvTFCI8QRyeykTht4QDeSEeJinyXrfOENsDe4=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=QnHqFdKD68BQjVnPGm+1r7vxL4nRkMjA/eLK5d8YyIkpCz+4ntopaECc5JWPLvIAtBeJFJRFrP
	  vmwzaUVNVKkV9oWcX1PJp1l2AW8IyY6pu5FRHItmV5n8K1y0YDHlZOAxUpqKCZ1DaUsQSyQ30l
	  RfvhW29qxxddpyaIqK3NospE7iRFNinPvySs6srtGe78k8XftL1AQ8QC1uIbuJFANRwof4FrMV
	  E2d84qrxl9brOjKoMf+p3oLLdSkUs70vAnR67nVMZWOtK4/6Znen84gguwCSi40HTWbB3U3uwh
	  ICMSveFDr6k4ZMj1iD1amIqeegea2qvtJCBxjoNmRy/zIQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=YE+TtW2CbqVLaj+SS5MszBhwfMHDt0ueaoUALFDBMfM=; b=01c6P4foTr/r/aSuuIyGRefCf+
	z6D6aCPh76f10p+nvIW7NopDGNUFbe7vRgp921uCUvbiwjayvL0/kjTL2cBVRTJC3Dbz1evcwxm5B
	kCiC6vpqXOSerE2yUkoLvVKcL+IFW6nh2LYYLhHC9CSXIabPJg8/WQo4SCZkSEZUkM/I=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-dx93.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82P-0000000553v-3Kyv
	for virtualization@lists.linux.dev;
	Fri, 11 Dec 2026 21:20:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=YE+TtW2CbqVLaj+SS5MszBhwfMHDt0ueaoUALFDBMfM=; b=ozFZpOqkjT+3ENrRXZDi0Tc3Cw
	tXJpTUiAAPpELPzGJVbawoggtcZjEVrQ7fCuvp/B1ddKjM89NXNsoiVlyfunC/kxpa52xJU/yTLVG
	Xnx+WWpST9YrzOHtUozYd0kO4SqrwXjd4kk0cnsas1ByCsIrz7y39gBY8qwpcfX2jtC4=;
Received: from [79.28.115.6] (port=62438 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82L-00000000AG6-2FiB;
	Fri, 11 Dec 2026 21:20:17 +0000
From: Francesco Valla <francesco@valla.it>
Date: Fri, 11 Dec 2026 22:20:04 +0100
Subject: [PATCH 9/9] spi: virtio: rework private data management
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
Message-Id: <20261211-b4-spi-virtio-cleanup-v1-9-5b7c0a4d6e0e@valla.it>
References: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
In-Reply-To: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3303; i=francesco@valla.it;
 h=from:subject:message-id; bh=WYtPj/xvTFCI8QRyeykTht4QDeSEeJinyXrfOENsDe4=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkymbwClf/lzk04ebXAanfxV97kA/Mdz/9x/x7L/krLJ
 6en9SZXRykLgxgXg6yYIkvIuhv39sw1/5a2gfERzBxWJpAhDFycAjCRCcoM/2tveRrEPoxgnp3b
 d0J/q+67sPiaY/LBv7fnX8158VHijwsjw9YWQQnfM0lzbMzfrnA5+EzW97dYu+e+LJ0j/+7e+Gm
 gygkA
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
X-SGantispam-id: 2beb00d8d1b3f649071c21957473327a
X-AntiAbuse: ID - 2beb00d8d1b3f649071c21957473327a
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xc82P-0000000553v-3Kyv-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The private data for the driver (i.e., struct virtio_spi_priv) is
allocated along with the SPI controller, but then it's accessed both
through spi_controller_get_devdata() and vdev->priv. Moreover, it
contains a vdev pointer that has a single user.

Restrict the access path to priv to spi_controller_get_devdata() and
remove its vdev member. The only user of the latter is
virtio_spi_find_vqs(), which is called only in contexts where vdev is
directly accessible.

While at it, rename virtio_spi_find_vqs() to virtio_spi_find_vq(), since
it searches for a single queue and already has a virtio_spi_del_vq()
counterpart.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 32 ++++++++++++--------------------
 1 file changed, 12 insertions(+), 20 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index cfcbea8373d2..6e9a0e857889 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -33,8 +33,6 @@ struct virtio_spi_req {
 };
 
 struct virtio_spi_priv {
-	/* The virtio device we're associated with */
-	struct virtio_device *vdev;
 	/* Pointer to the virtqueue */
 	struct virtqueue *vq;
 };
@@ -310,18 +308,12 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
 			&ctrl->max_speed_hz);
 }
 
-static int virtio_spi_find_vqs(struct virtio_spi_priv *priv)
+static struct virtqueue *virtio_spi_find_vq(struct virtio_device *vdev)
 {
-	struct virtqueue *vq;
-
-	vq = virtio_find_single_vq(priv->vdev, virtio_spi_msg_done, "spi-rq");
-	if (IS_ERR(vq))
-		return PTR_ERR(vq);
-	priv->vq = vq;
-	return 0;
+	return virtio_find_single_vq(vdev, virtio_spi_msg_done, "spi-rq");
 }
 
-/* Function must not be called before virtio_spi_find_vqs() has been run */
+/* Function must not be called before virtio_spi_find_vq() has been run */
 static void virtio_spi_del_vq(struct virtio_device *vdev)
 {
 	virtio_reset_device(vdev);
@@ -339,8 +331,6 @@ static int virtio_spi_probe(struct virtio_device *vdev)
 		return -ENOMEM;
 
 	priv = spi_controller_get_devdata(ctrl);
-	priv->vdev = vdev;
-	vdev->priv = priv;
 
 	dev_set_drvdata(&vdev->dev, ctrl);
 
@@ -348,9 +338,10 @@ static int virtio_spi_probe(struct virtio_device *vdev)
 
 	ctrl->transfer_one = virtio_spi_transfer_one;
 
-	ret = virtio_spi_find_vqs(priv);
-	if (ret)
-		return dev_err_probe(&vdev->dev, ret, "Cannot setup virtqueues\n");
+	priv->vq = virtio_spi_find_vq(vdev);
+	if (IS_ERR(priv->vq))
+		return dev_err_probe(&vdev->dev, PTR_ERR(priv->vq),
+				     "Cannot setup virtqueue\n");
 
 	virtio_device_ready(vdev);
 
@@ -391,12 +382,13 @@ static int virtio_spi_freeze(struct virtio_device *vdev)
 static int virtio_spi_restore(struct virtio_device *vdev)
 {
 	struct spi_controller *ctrl = dev_get_drvdata(&vdev->dev);
+	struct virtio_spi_priv *priv = spi_controller_get_devdata(ctrl);
 	int ret;
 
-	ret = virtio_spi_find_vqs(vdev->priv);
-	if (ret) {
-		dev_err(&vdev->dev, "Cannot setup virtqueues: %pe\n", ERR_PTR(ret));
-		return ret;
+	priv->vq = virtio_spi_find_vq(vdev);
+	if (IS_ERR(priv->vq)) {
+		dev_err(&vdev->dev, "Cannot setup virtqueue: %pe\n", priv->vq);
+		return PTR_ERR(priv->vq);
 	}
 
 	virtio_device_ready(vdev);

-- 
2.56.1

