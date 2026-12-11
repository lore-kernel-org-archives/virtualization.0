Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024028;
	b=payIMrnmZwfgKk71+PNqsnqCGwclNYdLdXLgKfDwGFtZSD33EZaGKJ8YdzIwQIE6zori
	 8O5r25HNjHGKoH1ixrzBWyVURFl2qppODvrmuE1DzbR9clvs3NpEepQPgDFvIpSAlYVlX
	 h8LPq0yHGCmqI5aTGQd25qDdvG1YDQkDgkM4eYpFmci7T0Va/EofJ9jzGk8Yk5FQ9eoFn
	 yUNI/PUlQhbn3p9cYAkdMo7N61ghbQa5fSclPiso82uL32pMtlTec1kWa0ytsIK5QZbZV
	 Eip2qAjQpqIPy/jLNjOBR7R/syXFZKBluFHxC1bA7C5AXaYCc282IgTKEpQbgqnmpNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024028;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=a5jAIPMMZK1Krs0SiqrFg9uyvaTCNGIQcSZWL3WtBVk=;
	b=n8CHo9mDkIxO3BbyBnaJUO09sVAB/nhDfY7DuJaWwqJ8plWYkZ2qfsNO2QwB6IF32fC2
	 dfIPMBIFK1a6x/uft5SYeqeJsN66KVQKlhLI/wM1R2mszv+Xmdh2jqXeikjBVk/rYBBjj
	 en/O7507hcQC0jagEABcp/NtYqkU1GzjDliBSXoQpmg1q1xP4xnBV8BHH6Q03cNC0dJRO
	 jv9LcBDlAS6Sd/JNrfsElPVLr6ymKQ88PJAzStSxVaKmRoWf1wwDB8f++08p50U1lNMkf
	 B9ISugL2JR3+Yn7pL9pTmhIVfUIQH8gC2dHNBuSR1PPHsafO4Gq1JiQXZOvRCkv4aQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=e7l0glT2;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=VFoC7TAX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.7
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C55606A681
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 21:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46C55606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=e7l0glT2;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=VFoC7TAX
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797024027;
	 b=oUwhWjXIfU9zp0l6MTX600DbBeCPqzEaeNpDOipPaTU0GrHcSQQ3BQq7JCV/syh7pxHzHy9VuI
	  vpM//e3vA21P0izHf9dfURcafLkF7yGdaUKDJRSVOfny8TI4ggJEEoSvWB13eugbwplSKQI8Me
	  +Pul4aq/h42ArBFoIe3JcQc0Kaq860NFPOYWErC3Uamljm7flcHKqVCeHfInB3Iahtja+4nPk/
	  K8gpqHTXL7OeCW7BPBRgtdL2mg96dS09Ytzt2UGthiwKKX7c1hufk6v4WuEvOxAINmKSxav9en
	  RwSm9H4P9kS42cIMebJXyR1AuwMjmWYvGonirG+JFmOi1A==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797024027;
	bh=KwgxAgXGr6zeuNVYw3W6SuQHMFjtI0LOX+i9W5FNh/A=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=snpZFJgU/IWlB+MQpOuy4kiBhMvkncRm6IgdO2LtutP7xNy76nx+ajyH0T0YCGuPcXUGxt9+QY
	  FGZQZz46LyvFO5cCwIaoIqVjxJNbM5KUzTKrjy9ZCfVAES0C668jcHF38XEIgh1HijhC2P9EPu
	  bW+pcFGtBJb7a+c7zOBYqSOG/9D3/sjhGAjbF9FkmMixHoFb6mn5Fp06f0Ig2LvWYezCUvTteL
	  3ygF6dVTg+/VPtPqwZ09uc9GggCIDI5KCVFuhtooobJqbnzwVNbpJzD9dE3DQdnOD8iwMR1bWu
	  RT9UMfat00mGcqxMp/j/n//UyqzUkLDNN5F96ZTt9H6fSA==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=a5jAIPMMZK1Krs0SiqrFg9uyvaTCNGIQcSZWL3WtBVk=; b=e7l0glT2ey3/s/IackWtNzXkKE
	6ECv+/zdwkhKXThoVwysyf1LJez1EWbIwlZGM7m7X8PVRwgYC7ctuTUgpndXmCHfHksIX7g9C5Dtp
	ZO6UFv322n46gB43Rx2x83tGiijqeacUNYaAW1jVCEqVn5OvCaWQLZzwdElm1sFD67BA=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82N-00000005qyG-3toi
	for virtualization@lists.linux.dev;
	Fri, 11 Dec 2026 21:20:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=a5jAIPMMZK1Krs0SiqrFg9uyvaTCNGIQcSZWL3WtBVk=; b=VFoC7TAX8FzMZSahmQPrlEvKrS
	Wt2ERyXJvQl4G27WfLwC7GeAgKUHq8z/260utU5VhOrE2ApamIn1Gpyb8H1JwpEYf/o1Ng+uVJaqS
	IRrff3mFlUvWKMgY64uKB4BlqgccpT30kBnCABazUnTv8gRgFOYm3wmp25SwHEt5UyqQ=;
Received: from [79.28.115.6] (port=62438 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82J-00000000AG6-1f2P;
	Fri, 11 Dec 2026 21:20:15 +0000
From: Francesco Valla <francesco@valla.it>
Date: Fri, 11 Dec 2026 22:19:58 +0100
Subject: [PATCH 3/9] spi: virtio: cleanup includes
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
Message-Id: <20261211-b4-spi-virtio-cleanup-v1-3-5b7c0a4d6e0e@valla.it>
References: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
In-Reply-To: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1298; i=francesco@valla.it;
 h=from:subject:message-id; bh=KwgxAgXGr6zeuNVYw3W6SuQHMFjtI0LOX+i9W5FNh/A=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkymTzlMxxF7Znq5nLZSx9+17fjOSuL7FODKtM5Fs4HX
 BkiPDQ7SlkYxLgYZMUUWULW3bi3Z675t7QNjI9g5rAygQxh4OIUgIncKGNkWLVahG+ZMOPDit3u
 /rxPBf7Uy3PK8LP/iMxL2bD9axnLd0aGSzeDsm61/fVflL31hfz8/vszVa/skSq5fl1vQvqhHQ5
 xjAA=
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
X-SGantispam-id: 74a67bd74b9388464715de8388919956
X-AntiAbuse: ID - 74a67bd74b9388464715de8388919956
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xc82N-00000005qyG-3toi-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

Remove unused headers and add the ones that were previously included
indirectly.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index 84cca2ef6e73..2f0ff750ea65 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -5,16 +5,28 @@
  * Copyright (C) 2025 Qualcomm Innovation Center, Inc. All rights reserved.
  */
 
+#include <linux/cache.h>
+#include <linux/cleanup.h>
 #include <linux/completion.h>
-#include <linux/interrupt.h>
-#include <linux/io.h>
+#include <linux/device-id/virtio.h>
+#include <linux/device.h>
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

