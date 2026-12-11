Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024030;
	b=coy4N6DVeEaJwHEE2ZE0xOsSAQIE0j98SGtf3LFNyCVzE3diHmdU7d6b1dNPESoSH6WW
	 gtrSWcSaq3GmZCOdGqJvzleDNm+QIMTOfYf55IrqDYcXepqff4Jfq43p9hYY+FHvblrQl
	 cVReZEatM590OFVTrYFiJ4SL2D7u1nsNJX2YnNChVWKynq0dn5IhqdhzQNmuzyPe7R5qr
	 6XDG5Bvmkz5mQB8+tf0Pu6MOJ1gbgFzFevMxTmI8MLd1PcwPzzpnB/DXhKU9hwDdThmkF
	 EJcKu9EDROxVJ1XUOcGW/0vbyB2vnhWtcFW3hgkpoEtGqXKevY0mPdEVnCnxL7owJOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024030;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=ObPdMoHTaelC4Uakl0Rf2pm8/YUG1h+eLCfv9PPvimc=;
	b=Av9+OKcTK9iWL5ObSPPqa6qqGSUa25QeqbEjaeFuSNtvDe0r2zrSZwAVA149PVEB6YfQ
	 rVsX22BQ8A9ZA2V2I40UdTiV2HJpXvtm9TPl81XV2dIBlu7MyviOSrZJ5Dws600bRkJTA
	 YxUSxJlpNmrWnt+icarO7bfnCn3VBExBku7bm4/rFrSBYoGgXTderFsLmO6sHSOpzp8OZ
	 2ro9T34KgcIENj8CdkbPgmq3tcO4OEVVqBrseQ143G4Eyj92GqG4rpveoQo5k6C9kPKAS
	 y+S9aLK1xJu//LJ6LKoHLExxEz4Fi9uqmuteqMNQbFvNTHh5QQ0hjzP/8volT2MB5eA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b="Nzo/7gqa";
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=m8CLOjAR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.1
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38E0606A686
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 21:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E38E0606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=Nzo/7gqa;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=m8CLOjAR
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797024028;
	 b=gsscMbRm/IwFOUemUwEsi9GkHNH8Xf3QtAotVd4KS1ZzJMY9DIp+TmjKMHgrFQ8NNTa5vCt2/s
	  hFJyGrEpWsspF2Jvw2zqE7r6uM/TUNW8zMRBQOrT9M6lODp65DHKhGbcsIq/YCUwuA40IsAXGg
	  bsSGshW6pzSyIIbULT3a4tWVua2bD9IvCCOQigaFbCey+k5H7c/aMiei0XstNSTMPOWd0DuBFC
	  831tuvajBRGJJtZewbdWZJ4uS+bcYXBIk/d+ENuqBMLvEASWpp6tB13ABuamqZ//EBROL1DR/W
	  RTggMLM8G8nW+tnRfoyQP0X7knbtJvLlTmQ13tsv5V11ZA==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797024028;
	bh=PyrQCSys8wqQIob3VOGu8OM2xHQrnor0G2TGLYdlJUI=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=MVRjY4qiwAwjL/DGkdqgYshz1U+zZnZSBkJOyApKk4t3TnB8e5Yot33VMs0cCPE22+/wTk307k
	  nSU3iE+wm9VrUmdDrZy8WjwWh/gZN2R54yMYwp9eOmzksEwbwjTg9uZpo+k82WC7DMkR8coc/3
	  sWwzqezrB2v2K3l1wCvL+4LHL73MyCEjzixaUrBxRC1Au4dsy8lBBYho1ZMIZ9KsGhPUuipLao
	  uYbm/N0QLHxkdin6K3bZRwCjqKsxd42Bt06XUMkL+wtYq0TAMPBJ1bG2mUBvrzGs/Q/5UFi17F
	  OwuUaUeoGV3Ufg3GaOyd7IXB6KWUZPbD8uHMyCpvOx26Cg==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=ObPdMoHTaelC4Uakl0Rf2pm8/YUG1h+eLCfv9PPvimc=; b=Nzo/7gqaC5hDCzRsdKGCmcZtJi
	+UDsYy5BagMQaAnAp9u16JB/7GGGfi57OXk0eUCuup/GZVyoUhfaMj5ftEUDjH+XxWFpb0TC79v9n
	/SGPCOPFKCYy1/hMcOiPFjbBCph/NyQLTdfDY87h5vjQCRH5lzSGAczDdxRprFVfeZUo=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82P-00000005qzA-1Ac9
	for virtualization@lists.linux.dev;
	Fri, 11 Dec 2026 21:20:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=ObPdMoHTaelC4Uakl0Rf2pm8/YUG1h+eLCfv9PPvimc=; b=m8CLOjAR9/atrAmbfvX9+oNyWp
	2EfT8MA1trACIttZg95HqazzR7zYwsu1pELcSPCosXxikUQY84VaBPSpDjw1tyA929rD1aaQawou+
	tfiMKurJqWPOz9QMuTQr2Kfr96QFMw1PGc1p/yY0oON0z62Ykbfz74a82jazwk29Ootk=;
Received: from [79.28.115.6] (port=62438 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82L-00000000AG6-0p8R;
	Fri, 11 Dec 2026 21:20:17 +0000
From: Francesco Valla <francesco@valla.it>
Date: Fri, 11 Dec 2026 22:20:03 +0100
Subject: [PATCH 8/9] spi: virtio: harmonize freeze/restore error messages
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
Message-Id: <20261211-b4-spi-virtio-cleanup-v1-8-5b7c0a4d6e0e@valla.it>
References: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
In-Reply-To: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1384; i=francesco@valla.it;
 h=from:subject:message-id; bh=PyrQCSys8wqQIob3VOGu8OM2xHQrnor0G2TGLYdlJUI=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkymbyGD1b8f3Y3zcM+Kfpd5u6Nr/ceNT+1rq9M4SYLO
 +cb/c5THaUsDGJcDLJiiiwh627c2zPX/FvaBsZHMHNYmUCGMHBxCsBE8twZGaYYeNlPnqyWavRy
 vkq6pdu04/KSPvu+H9zvfvCTuvB/p22MDHPWH7urt7FrjsIz3bhmS56IA23WEhwx/nZ8e+bXrgz
 RYgAA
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
X-SGantispam-id: e854387634eab9a5c0b40ce8954211fa
X-AntiAbuse: ID - e854387634eab9a5c0b40ce8954211fa
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xc82P-00000005qzA-1Ac9-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The error messages in the freeze() and restore() callbacks are different
from the other ones in style and capitalization, harmonize them to the
rest.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index b5b8ac3fa6bd..cfcbea8373d2 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -379,7 +379,7 @@ static int virtio_spi_freeze(struct virtio_device *vdev)
 
 	ret = spi_controller_suspend(ctrl);
 	if (ret) {
-		dev_warn(&vdev->dev, "cannot suspend controller (%d)\n", ret);
+		dev_err(&vdev->dev, "Cannot suspend controller: %pe\n", ERR_PTR(ret));
 		return ret;
 	}
 
@@ -395,7 +395,7 @@ static int virtio_spi_restore(struct virtio_device *vdev)
 
 	ret = virtio_spi_find_vqs(vdev->priv);
 	if (ret) {
-		dev_err(&vdev->dev, "problem starting vqueue (%d)\n", ret);
+		dev_err(&vdev->dev, "Cannot setup virtqueues: %pe\n", ERR_PTR(ret));
 		return ret;
 	}
 
@@ -403,7 +403,7 @@ static int virtio_spi_restore(struct virtio_device *vdev)
 
 	ret = spi_controller_resume(ctrl);
 	if (ret)
-		dev_err(&vdev->dev, "problem resuming controller (%d)\n", ret);
+		dev_err(&vdev->dev, "Cannot resume controller: %pe\n", ERR_PTR(ret));
 
 	return ret;
 }

-- 
2.56.1

