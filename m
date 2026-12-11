Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797032072;
	b=cDKsqHRaPVgLcB+7XSGfhoOtE/ZDmNgz3ixfk9kArjTYUEQdiBksGHBATYAOWaANIWlw
	 TT0gvRg2eqXqlvSCS/19bWCzdfPicHLajp0DZrluQUAuSXIQX7dkTAsxfkRrOmJ+tJvq1
	 caKQWtiDuqdQWG0dMixNvjJCV8kPNqqG87ZMXF3dERJLEKQLkP7NIrNbUbq/jSxFmpvnR
	 DUufNc/e4sDLl57d5Q2rMLiV9Lv7KhA4Ff+XgXA/+OD+fRphdsuqOWSe29kdGLVyDKUlj
	 c98YW4BlQooeySeTE1N9V13ykTe0sImB7UVbZ95AYIndAmAUONWfV4Ysl8xelKImEfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032072;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=P6zGrNbUIRM0y9pjfJ7AyuCOmwp+4wZttTfQ2Qh8ovQ=;
	b=R7sI543kYXxnfp2/tiFkiKioXIzPyCqgChIATmgKi9M6itXrfEZX9vGttwSuHC0EQ0vv
	 xfhPlfHooKnnggIuJRicJKm+33gybyf88S2BLon+yuGA+Bsfu4PNlYYCLOWO+x/jHFVpA
	 IS69rpmUvc53GNmWhVsYBjEYmPxl99e3Bkn+5A8hLFtrvLuWF/Kgc2vBARltwe+IPE72R
	 xyLEblQbFX2yZINaeRMla6emENqZ0XIVHJxm8riGxpPjqoNDPzZ41J51Bsw8vXSfA45Tn
	 7y/uz9Is6kH20JKdAGs3RMnC4Vd2Ptr7nfxTTrO4/WP6rDwRTanhjq4ahhL/eetj2kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=TwAHlqWn;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b="oZOGQ/IA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.4
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81C6606A32D
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 23:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E81C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=TwAHlqWn;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=oZOGQ/IA
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797032071;
	 b=b/PqqWOVmS0GYQsqe3URslsKlhrVegw/Hn3NJ0WhlC+EPj9rrAYZCjuQZ1vjXPl5BlnjAs3Uop
	  FnK5qiYa3hmcB24r3YKX0n4ZBZEfGvPe+Bb/mhifnERax5qhh3cAfqufRF0tKlHjgJKjxYjQpL
	  u4Gto1qLILU3JWzdA7TRfE7FVAQMr2IGP+ByfKpdI80QAUnDpC8NsVmFkgl0UX8105bpVvbFUT
	  EMF9tN2xKzw6NoHcv0gAgRnqes+Wf3hwshKEEs3C8CEMLBxKz7anR4aDv+DChARTB6fslNrmgr
	  xlXmoFbDFVbplyJsE8WF43wLh1ec/UvJJ8117+1fJ+Qesg==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797032071;
	bh=8IfReJhKwiu1Dz0BMrqLUkiYdZkSsU0DwCSXyOlj9J0=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=Rg+w3Pzo0ZNJyrLVrEwiZI10oduolJopaQLPT/BHqRcHzKtV60hyWuijKwpn30HbsnOKDXN7n6
	  QBwMIeHcPX2DspM0RAKNWes657cIBt0Xicx+qPNA8TVQbcgDd4V/2hACQSrDzOAZil0+mqWVzJ
	  G/fMBfb7hX1I4nUJcoXNH3GqG4VbVg3Ny2DiR8TioigGUYfYvB7K6a4/DrikPcZMfsEVLLcI2L
	  pUVo/26A0p8Dcadwd6CatNzz80k1W9sCwwCtb14TFt8cA9hrbGCmr/esZybh0CxdMnIAunBcbK
	  Z/jIm5h6exT2TarqzNMZ+DdSKNiQ/mF0n8b3cVsujAMitA==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=P6zGrNbUIRM0y9pjfJ7AyuCOmwp+4wZttTfQ2Qh8ovQ=; b=TwAHlqWnCf+PWPJuHcUAkVJVAl
	dOhh5Ngo1YaUr2Nb2uwZwvTGiZNjTiOQuQEl6xlJm9TJ4OD9aOgYzmPU4T5Z8t8B3IAZQEfGbqnoU
	JTGOYNmbJhjDcUmbbjSN4FHLsvHwk/Qu80QTqbW1MJpaF+RGXiaMpVI8of6UmAEh7Rzo=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA8E-00000007I2a-00Y1
	for virtualization@lists.linux.dev;
	Fri, 11 Dec 2026 23:34:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=P6zGrNbUIRM0y9pjfJ7AyuCOmwp+4wZttTfQ2Qh8ovQ=; b=oZOGQ/IAipuUl2nk4hAFp2dEFv
	4WnwvMnLg+FLa37ry7S+SgfRzNBxe+ddTIVepGQoDPrtV3vC0frYgYV9xAgefalL3P3xf2yAY4dx0
	zDUTzQyOwytkgomjGwU59DQ9Obe+mdZuRe8eHCEYg5REm3abObaYnXobkmsHeKO83B2U=;
Received: from [79.28.115.6] (port=65129 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA89-000000001nt-2zI3;
	Fri, 11 Dec 2026 23:34:25 +0000
From: Francesco Valla <francesco@valla.it>
Date: Sat, 12 Dec 2026 00:34:06 +0100
Subject: [PATCH v2 8/9] spi: virtio: harmonize freeze/restore error
 messages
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
Message-Id: <20261212-b4-spi-virtio-cleanup-v2-8-4c0cf8ad5a94@valla.it>
References: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
In-Reply-To: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1475; i=francesco@valla.it;
 h=from:subject:message-id; bh=8IfReJhKwiu1Dz0BMrqLUkiYdZkSsU0DwCSXyOlj9J0=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkyHdU+y/zmyXP/m3hk5ivHpBxD1wKXSSIPa7ap6r9dp
 VuqOLeno5SFQYyLQVZMkSVk3Y17e+aaf0vbwPgIZg4rE8gQBi5OAZjI09cM/6NtHTveRzvZLc57
 ru/VuISH/fjFZa+OB7EVCxV5rtQ6Wc7wP7hRuGUW46nAW7PmLbQN+PXZ1kTiltHvKJNpyreLZI7
 dZgAA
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
X-SGantispam-id: c2121bb55ec0229c983c90ff9f19fcac
X-AntiAbuse: ID - c2121bb55ec0229c983c90ff9f19fcac
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xcA8E-00000007I2a-00Y1-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The error messages in the freeze() and restore() callbacks are different
from the other ones in style and capitalization, harmonize them to the
rest. Raise the warn in freeze() to an error, as the originating
condition is indeed a failure.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index d2d8681a61a0..f5c3ad802b0c 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -382,7 +382,7 @@ static int virtio_spi_freeze(struct virtio_device *vdev)
 
 	ret = spi_controller_suspend(ctrl);
 	if (ret) {
-		dev_warn(&vdev->dev, "cannot suspend controller (%d)\n", ret);
+		dev_err(&vdev->dev, "Cannot suspend controller: %pe\n", ERR_PTR(ret));
 		return ret;
 	}
 
@@ -398,7 +398,7 @@ static int virtio_spi_restore(struct virtio_device *vdev)
 
 	ret = virtio_spi_find_vqs(vdev->priv);
 	if (ret) {
-		dev_err(&vdev->dev, "problem starting vqueue (%d)\n", ret);
+		dev_err(&vdev->dev, "Cannot setup virtqueues: %pe\n", ERR_PTR(ret));
 		return ret;
 	}
 
@@ -406,7 +406,7 @@ static int virtio_spi_restore(struct virtio_device *vdev)
 
 	ret = spi_controller_resume(ctrl);
 	if (ret)
-		dev_err(&vdev->dev, "problem resuming controller (%d)\n", ret);
+		dev_err(&vdev->dev, "Cannot resume controller: %pe\n", ERR_PTR(ret));
 
 	return ret;
 }

-- 
2.56.1

