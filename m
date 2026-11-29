Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795984359;
	b=2mrCn4/HtptjgnC8Av4JIYgV/74XdmjABlxmzi0E4+5M2PHvDVtF19lvy+27qU/6wpci
	 RbKD9v1h9Az+uvmBl+VER1lHygUnj9P5HJkQtweTmayOV6ukt6LFBGnaFtFXC9Bdy6Qs+
	 /m9icciRI+byRL53fiZBPuu0Wks7Ryn/mm3WG9ueUobfqhq+OtIxzPEbLgrjaIk7dbeo/
	 4Db6dLpwXyClc3nU2sH4W06XIc5fooM1veaY9cukzKOsWEtxMulW+oWa6oNQwHU7GZzB+
	 /1Oy02vEjSivYiZSpxY+OTvXeL4kQ2Wdgj41tO9u/0JslPMYdQB7GJ3x+iiKu/PlqlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984359;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=gE0sc/ZC6oBeqeLcOKSDN3IJsO35Y9Sp7sEVzRZ9XnQ=;
	b=qO5Ok+Ck6W/f6k26ufP+0Bi1UQK4sWzQ5q3iTdtkiycXCjkmETqLtgusYC4nGXYhBNjQ
	 aV2tXdsCRkuXqSiUC3/YdYH6fgGwKukMu2ReUwvbN4ZNNaEej8LpgSNcE5WG7S2Czb3TE
	 rtqcVZTNNNaq7yPYRJuN2ipZTvzz+NDyMi1OwpqkmDt86rNqc1riEQdA2HEHKLyY/mhes
	 yUOMW6pso61hYrdplfDzT+jCrZQdZ6xPkJmNxzCrvWq4KdVpQUomQzYhoIry1tRzHrH3r
	 J/jiFViOM5/vP80aLLOnWNcWRsna6GkN0jiKxx6sSp1vzzGERD7MSqLK36QWMhfDLLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=J8P6LKfO;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=REZRrjkC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.11
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A41606A325
	for <virtualization@lists.linux.dev>; Sun, 29 Nov 2026 20:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68A41606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=J8P6LKfO;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=REZRrjkC
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1795984359;
	 b=EmzHMttybNbfgegk/5ZlflCcyGOcxs50Gu4jaF9R8fGXw+TLIBPXjnYDOBoBSbKYAprGMHz90J
	  OT2HFZvkBs0zz0nBOVRnbjRgBcRoishqXLF+G+75uFCMMOtUcOrCLPYsH58yhi0poX9qfZdzFk
	  dR2RE8aNsBqYuyvQ9phooBbGAGUXMYgh3YM1nYc38dIR2PZKPK6TWsLIlFQM5WNyUPbCmztZJf
	  YabMWxoji3CZWdbwcdVsOFg1qyqTwlXeqgDbgbXKSFnjzdHg65iGHWzZxxzVqM4VGrLOR8s/dg
	  IWbwaoX2K4HPhDKHfmgRJJ7dRpQ3LmUHhyhQjZtNUBIvdQ==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1795984359;
	bh=DtXle6oxISim079hmgTRHz6v96zb4iP6+YFEKPknpWY=;
	h=Cc:To:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:
	  Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=N0IA1na77S18aZXVauTGteEvWEftHTel/8gNF7Db/l2jPEEPp4j/7dM0rPN8o11yvV8NEv/g0T
	  suLT+ro3WpmhkB8GA07K95xkvXe0T0uKUo9vWsLt/LGeSKkvlmqT+WVUHIJb8ykTGpdpXwKxO1
	  WTNcwL6hgikfyXn5diFeIm86O6et4E7foLR/4ZS6wQgmWjRRV62Z46vTdq0Uz4/02OeIQ/nUmV
	  dwoIZr8QADudGg+MtMowNl2uB5bhuiyNZYIf5sVicXo3yL53moVawckj7BRnm6Yi7WkmYxdcGc
	  WlXcHAalpInx52UB3a9ov/sy55Bp8CpIi/s4GpxUWK6KxQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=gE0sc/ZC6oBeqeLcOKSDN3IJsO35Y9Sp7sEVzRZ9XnQ=; b=J8P6LKfO/TN9QaoH+ROTdh35BO
	eO9Q2Ihvage6gzrbwpiS9Bq3NdBqS7jgfYy/07DzT3yGZa/Bxfbu2DYATSIa890DJfLwGHMQSnbKI
	N9U5SAXMY5aCX4Teg8yiOTuGMsYahcgSg7+yGQJo8Sfrjj+JTBGklxMiAqNYipdIsskc=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <francesco@valla.it>)
	id 1xXlZW-0000000Fo6X-42eN
	for virtualization@lists.linux.dev;
	Sun, 29 Nov 2026 20:32:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=gE0sc/ZC6oBeqeLcOKSDN3IJsO35Y9Sp7sEVzRZ9XnQ=; b=REZRrjkCneTVy7s9C38/ggf4hs
	MA1G7apTWRaxDioXHcHUZkb/6tjh9hCtlFn8UV6FX4R4MBO/N7Kdl0UGVUkr4H2rffjCK+xem3K3a
	K6IyvAvRVsReZp6v4rnTSoQxmdw66XqIVs5zA1sEC5A92NNIO2IPxA5vM/GD3YlTw1y8=;
Received: from [79.28.115.6] (port=61315 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <francesco@valla.it>)
	id 1xXlZS-000000002q8-3I4C;
	Sun, 29 Nov 2026 20:32:26 +0000
From: Francesco Valla <francesco@valla.it>
Date: Sun, 29 Nov 2026 21:32:16 +0100
Subject: [PATCH] spi: virtio: fix mode bits propagation from device to
 driver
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
Message-Id: <20261129-spi-virtio-modebits-fix-v1-1-0a406aff25f7@valla.it>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QqCQBCF4VeRuW7AWVOpV4kucp30BLmys0kgv
 nurXX4Hzr+SaYQaXYuVoi4whClDTgX58TENyuizyZWuEXEXthm8ICYEfodeOyTjJ74spW+rc13
 V0rSU33PUPB/l2/1v+3Qv9WnP0bb9AOuG1Ct7AAAA
X-Change-ID: 20261129-spi-virtio-modebits-fix-10c734535167
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 stable@vger.kernel.org, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2187; i=francesco@valla.it;
 h=from:subject:message-id; bh=DtXle6oxISim079hmgTRHz6v96zb4iP6+YFEKPknpWY=;
 b=kA0DAAoW4q9sUlxIuQAByyZiAGsMi9qiJvvTNLq/fFfas5wIALR08olCZd7Ovt1S4eaNnuhbz
 Ih1BAAWCgAdFiEEVK7Y3rydN/ZmsAHi4q9sUlxIuQAFAmsMi9oACgkQ4q9sUlxIuQCF9AEAy3mI
 8B3zWhvrvPskJ3HSCEmOMC9iRqLidTr/HQXLSvwA+wXEj12T6XgTHetLYNiqmk+MtYVXY7lcqo5
 3cfuZv+sO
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
X-SGantispam-id: 806df226e360d9dde7d1ee937a2fa663
X-AntiAbuse: ID - 806df226e360d9dde7d1ee937a2fa663
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xXlZW-0000000Fo6X-42eN-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The initial value of the device's mode_bits is set with an incorrect
mask, because VIRTIO_SPI_CS_HIGH and VIRTIO_SPI_MODE_LSB_FIRST are not
meant for the propagation of device capabilities but for transfers.
This has the effect of:

  - setting SPI_CS_HIGH when the device advertises support for CPOL=0;
  - setting SPI_LSB_FIRST when the device advertises support for CPOL=1;
  - completely ignoring the CS_HIGH support advertised by the device.

Use the correct VIRTIO_SPI_MF_ macros instead.

While at it, use the correct macros also for the mode_bits assignments
that follow, selecting the ones from the spi namespace (no functional
change there, since their value is the same as the corresponding ones
from the virtio namespace).

Fixes: f98cabe3f6cf ("SPI: Add virtio SPI driver")
Cc: stable@vger.kernel.org
Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index 2eeb79ff5aa2..66edc4dae02a 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -265,12 +265,13 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
 	mode_func_supported =
 		virtio_cread32(vdev, offsetof(struct virtio_spi_config,
 					      mode_func_supported));
-	ctrl->mode_bits = mode_func_supported &
-			  (VIRTIO_SPI_CS_HIGH | VIRTIO_SPI_MODE_LSB_FIRST);
+	ctrl->mode_bits = 0;
+	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CS_HIGH)
+		ctrl->mode_bits |= SPI_CS_HIGH;
 	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CPHA_1)
-		ctrl->mode_bits |= VIRTIO_SPI_CPHA;
+		ctrl->mode_bits |= SPI_CPHA;
 	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CPOL_1)
-		ctrl->mode_bits |= VIRTIO_SPI_CPOL;
+		ctrl->mode_bits |= SPI_CPOL;
 	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_LSB_FIRST)
 		ctrl->mode_bits |= SPI_LSB_FIRST;
 	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_LOOPBACK)

---
base-commit: ca20d5a011d35fc25e328fe31ac47f7aae557c5a
change-id: 20261129-spi-virtio-modebits-fix-10c734535167

Best regards,
--  
Francesco Valla <francesco@valla.it>

