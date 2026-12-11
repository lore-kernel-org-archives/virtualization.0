Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797032069;
	b=B5WkW4qcRDi8t3GNZWvF1n/mirAdWxPFtBRIlCR4wbBYY7/z8qraPkL/rwPK65yH++M+
	 1hhtP4ZNy+7OJFkSE0vh/oW04hvhVolzVv4ovTW/23xqjhKNJZZWX0t6ZBfZKhPy1Qf3/
	 3+0enOB8NNun8unLO0i2rHPefD+Bl+lMZrR0Q/dFEGvHhL+Qul00xtd1yvZgIlhvWefFq
	 vvdvd/RDenZnF62JYpKeGaR/0+OkgO8m1KgcuElbTzpP+DJJSrDL6As15FN22mTELMm9c
	 DjUph0eA+vhFVF3wmhpAy3DvbDhvJeUjTg/nAL6lm+6lbilbIMJJbg/KowtBvGi/24A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032069;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=7AbzrZVrOWqmLohq9RjoVn18NZCOGg9maQ3AzT2NkQY=;
	b=xo219VR4M/zdrSkRCrfhWaDOb2bDWBtOYX9gwuwbiO7HJpZtfORVfVJX3ladeMbFszW7
	 5ZsBHtnTghDcNGCRubU6Ln0s5rrJ643USipqmWIObpVChYZ0INgoDjo1qK1FX6BndMiV7
	 rkN/DE8D6RFGMzK/UI9+9uarqEevgnqburKQvZrHKITQyvFpGesJGC2WG8dSVpueUxhUg
	 P7mRxOcnTO/r1tYWblCD/YL1gs/1tr6hvtuDsAYnco28t5YcXYZmM+5XHLp5Nk0lC/qP7
	 6oDOrU4s4HwpYFEdXJM7wj6Me4RiT0O0Fbczgj9KOnaEoJoxPP/+APyNVVeDtpy74CQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=n444cDDx;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=X8TRzFwU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.3
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E214606A32E
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 23:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E214606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=n444cDDx;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=X8TRzFwU
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1797032068;
	 b=t6cRIZWAS5QnPJ6rKTlKOo8FNRELKXFD5nI+WuM13ZjwHkQrvjPkdFeuftizbq/ok+m8fM1lNk
	  z29jgfS17d45s+odRhk/CT66lOQ3CpCo/JZg0APy8gDTRzevYzOF1LDaJ8UFG27CcCnIdbWzzl
	  Ivy20CZ6DeFpSyRVHVqAmnQA+8//YduzI7RkaRTw3StYlQkfp0WKzXp4OlvscCLaGaI2nJAraf
	  QITBW13eAbN5eLtIIrbcIqXpZH20a5IM0h17hIIoBRuA79uXInDuM5arLGWcVaMhL9tMU8yx+U
	  LC/WyppCVFnpzj0++3v0TrY5V1w31cP2V3wxHfWrkiWWaw==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1797032068;
	bh=+4rQ4/Zwq4C8NUsz4bq3ZmI6OV53fwM4dw+ER7fXkRs=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=ecJP2Stf+dLpcQJTsGg7L2w+8foSpiK0Hib6rHCSzKH/Mm6we6Xqe2LqTxmzsnsFNvGIJUAtOX
	  Eral8op14kPXgqcbgDw7Ow5GVkxVjal8LyI987xpG1LG77Lv34YJdeg7mXwhgwZER/U5kHRq2W
	  EHxkoOxWem9PFojRB5ytXpC0MqktsygbvSY5ViCzNLB4AGbbxFUgwQatcZq5MwDR/GKkRAbRzB
	  SiWxfPnBbXr74CqwIvhZ/s1ZZjy8BNNtxBqP9gLUn8MpIbZT8p6AFLBPqMj5ht5qwMtSW3SPGU
	  VCYfhEC+ruThHr/UdfOLy1UDZUlpw65i25Gl8e35ANU1HQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=7AbzrZVrOWqmLohq9RjoVn18NZCOGg9maQ3AzT2NkQY=; b=n444cDDxhaacl5KjyllIRXSeIh
	RU+0dl4IxsfP4qrz8P3euqqMTjp6FPL8JjChAHLG/Ys6+BepZ0R1/8qJ7JN6T7WXmdJIYu7mVVyw0
	FJ28ogFWy9v1Je5nwmtP8Q6Spm52ADDO08nOvjapUsiicoqICtsTR+fZ2qpqFdOo6UKQ=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-h034.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA8A-0000000FJyc-3bqH
	for virtualization@lists.linux.dev;
	Fri, 11 Dec 2026 23:34:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=7AbzrZVrOWqmLohq9RjoVn18NZCOGg9maQ3AzT2NkQY=; b=X8TRzFwUU9TTSP4PJ1x1dx9xS6
	U/jyZRQw8ROGAkIMq9bcz0geTOLdov69IGnZphAeOxjh6hZFHKctJNOQxDsDqPeTX9ju3Q0bGh7GN
	/m8f3W4EIY4KlJjRkeQI2cablPk7KgNUSqLWDy6R0ysQIHKzflx4s/V4XOKM7ehe7yIU=;
Received: from [79.28.115.6] (port=65129 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA86-000000001nt-2mva;
	Fri, 11 Dec 2026 23:34:22 +0000
From: Francesco Valla <francesco@valla.it>
Date: Sat, 12 Dec 2026 00:34:01 +0100
Subject: [PATCH v2 3/9] spi: virtio: cleanup includes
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
Message-Id: <20261212-b4-spi-virtio-cleanup-v2-3-4c0cf8ad5a94@valla.it>
References: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
In-Reply-To: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1303; i=francesco@valla.it;
 h=from:subject:message-id; bh=+4rQ4/Zwq4C8NUsz4bq3ZmI6OV53fwM4dw+ER7fXkRs=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkyHVW1qYePXFzqE7it9txUBtcckZz7q+5EmATpNihbN
 ui3yDV0lLIwiHExyIopsoSsu3Fvz1zzb2kbGB/BzGFlAhnCwMUpABNZ4sfI8P7q8RbrTY3CqubL
 YkPPKcgfeDvR4JzOjK7z9j93ps2Pb2FkOOz8NePxP53vJ5/OWrnm5/PaPdZGHY8P2yW+rGZljHZ
 2YAEA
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
X-SGantispam-id: 73d4d1d4639ebd366e4cc8d22ba79daf
X-AntiAbuse: ID - 73d4d1d4639ebd366e4cc8d22ba79daf
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xcA8A-0000000FJyc-3bqH-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

Remove unused headers and add the ones that were previously included
indirectly.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index 00862ba3b447..360ec67a5c55 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -5,17 +5,28 @@
  * Copyright (C) 2025 Qualcomm Innovation Center, Inc. All rights reserved.
  */
 
+#include <linux/cleanup.h>
 #include <linux/completion.h>
+#include <linux/device-id/virtio.h>
+#include <linux/device.h>
 #include <linux/dma-mapping.h>
-#include <linux/interrupt.h>
-#include <linux/io.h>
+#include <linux/err.h>
+#include <linux/errno.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
+#include <linux/pm.h>
+#include <linux/scatterlist.h>
+#include <linux/slab.h>
 #include <linux/spi/spi.h>
 #include <linux/stddef.h>
+#include <linux/types.h>
 #include <linux/virtio.h>
-#include <linux/virtio_ring.h>
+#include <linux/virtio_config.h>
+#include <linux/virtio_ids.h>
 #include <linux/virtio_spi.h>
 
+#include <asm/byteorder.h>
+
 struct virtio_spi_req {
 	struct completion completion;
 	const u8 *tx_buf;

-- 
2.56.1

