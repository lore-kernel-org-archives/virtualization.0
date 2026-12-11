Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796991846;
	b=j1HYFeIwRxZWj14cxmAYayTXrDQEwHEMqqVzPNghJxRypdH92H8/zHHqGw7V1apC0KCV
	 Y9uaSpYBL6RjnKWbpEu0fB7CxYEw7EfsicC6ORAiDEMSpZSJWDtE08h4VElclLhv+hn4a
	 cDrsGoukIVOjFDv0S+tK3bCbAqSfFNnXiiirvc9cAbf8kavAgdn0jg1n0a0dbUjft42OP
	 hEfwmnEwCe2+cY2ZCIZy6mvAqSsg6uSy8yJarImkO+0S/ulppKN9nEol9dimgxfrtz6Kt
	 SQSbCVkt9FT1jBctIyzbUMPzx3Cmyl0dz0/NYGqLxLqakirk7TPx99Pgq/Cm4UQnf/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991846;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=YEgi0sUF9uwMJngEKOJz/tOCpsniBowmCC8Zhl37ZFQ=;
	b=ge5p+JB61juYHH9Zji8yXYxezp62/J5XJbewLqWEzQGll0Iv0t79pr0fQUVV6gM5HNh5
	 zstJK6/2kt7ckz/8MpbUN6B3cP/JJJOvIBNmzkGL6ur2GV3GYG8sNsdHI2xK2W61c0dSc
	 2l6AJvsseS418lNXLh/L3zXVVmWbmsUFK3DJXgHoC/4kxpHUq91uK6y8PTcRX6dmiAJsG
	 Fp/D9y8m+BWSBo/pDv/PTnSufJ4CQv8kfBajuxWKyvvKuTleYwRlG8jfQTBtltsN9sU7g
	 L/poqQk3DXGNMnzvlDlA87PDNGxW7mnMtMDQ6eJHDkX0gkU9qFGKWKDmaLSRizB1BXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=squ2o1yC;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=eT+o5cIN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.0
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F853606A336
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 12:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F853606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=squ2o1yC;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=eT+o5cIN
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1796991844;
	 b=eLTkqnQAcMBMYcuVMK6gGiLtRh42wq8CzhNMO5GNBAEg+zwpnFSIfciJEq79p//QrOQjKNkPMF
	  GrdnKBP79qvPGeCCJPo01PBzp8lq3rL47GGGP+JzjEY0LIY1RhMfL/hQFkF7kA+5LzlMn7wPgi
	  nNQ9ky/BdLSjpkxGwPDOlRnbPQvNsKPQu9mQGMviUUhkQynHVeiMAma1wHp0j6Xgy7BLVOlJd6
	  FHD/glpN/bbHm18awsjLdHsj6xeedfEGouCHQqLRkR7p+vAmwgyO4eUbF054iMvXtaBGvhYdaj
	  0EsgmjTBbi/Abg414HBuaaWUHeIb8vrzXaGyWfEkU1AImg==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1796991844;
	bh=wmlHwmqshPFJf4JETBxAk3jEnjIqz3ItUFDq0MJeE5c=;
	h=Cc:To:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:
	  Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=j5J3j/XIsNJ8gThBm8OkIqkfQ5ODCBiLiYN4l9Ofb+8MXdBC+cKkOFqVlsKlBWA45ud/dbsNzY
	  tqHLD4hIIU2NG2r4fTDXH1r87kkgQBgsJ4kw8Gm9iKvkb9TLdeEU5tcmHUGSYUxFNMPri7CMM8
	  d+pUoGC47mKV5OSd+nlyj1z7rSPCCvQZlYWDeyJNfV4C8EPmbEf5o8nNBcJH2VngS0KM0wF+0G
	  WoIj7sJmLuwSqJTkFi9mZbwB7SU98wTp1VOQfC21Dt5QZ2bAXA1paqmlntfXthQTtxcSwrAky2
	  h0pYx+dvi7KrLaWBWNtfhFyI/l08Io0VCFCQWFk2YO9UlA==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=YEgi0sUF9uwMJngEKOJz/tOCpsniBowmCC8Zhl37ZFQ=; b=squ2o1yCe58fukJ55gjCjBrTEl
	Lj6WWOEjzgVSR4m/r139wXNa9o6hrFu0sAHkmUb1uP6dxl7lxcicMBtZY83AXLOMyKAtNgiahEe5S
	9+gUxXBtzPPlgSAwFwiYt4YrBT9upA/C+5+zt3OzsJKwN1yZna/nckvSOjReAc3Jy1XE=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xbzfJ-0000000GRgh-2OHZ
	for virtualization@lists.linux.dev;
	Fri, 11 Dec 2026 12:23:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=YEgi0sUF9uwMJngEKOJz/tOCpsniBowmCC8Zhl37ZFQ=; b=eT+o5cINIZn8cOKVnrxNJig+5A
	WJc4Go4cYi74ni80jmZNtBt0t2G5xjNcOVRtjCczITm/lii9R7zMpMaVBbzxPmSVu1s/KfCwSw7S/
	YfbeWLMv+/OgdoMJbP+6AIipiAj2Y6yOTK2wYxmLndTWwmNuPg1Gp5lJQW5XbZ554jG4=;
Received: from [79.28.115.6] (port=61044 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xbzfF-00000000BUr-1c8Q;
	Fri, 11 Dec 2026 12:23:53 +0000
From: Francesco Valla <francesco@valla.it>
Date: Fri, 11 Dec 2026 13:23:37 +0100
Subject: [PATCH] spi: virtio: fix DMA alignment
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
Message-Id: <20261211-spi-virtio-dma-fix-v1-1-37aa264e6a1c@valla.it>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDQAwF0KuEvzZgUlCYq5QuBifWv6jKTBFBv
 Huh7wDvQovKaEhyocbBxm1FEusE05LXdygLksB7H8zNtO3Ug/XLTcsn68xTLRcfpkeOsXd0gr3
 GzPOfPl/3/QO7wL5pZAAAAA==
X-Change-ID: 20261211-spi-virtio-dma-fix-1ad26c3ae702
To: Mark Brown <broonie@kernel.org>, Haixu Cui <quic_haixcui@quicinc.com>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1608; i=francesco@valla.it;
 h=from:subject:message-id; bh=wmlHwmqshPFJf4JETBxAk3jEnjIqz3ItUFDq0MJeE5c=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNnSr4M83y4UeToxv8CU168/5ou6yssXztfvLMr6xfyaL
 frMO4kdHaUsDGJcDLJiiiwh627c2zPX/FvaBsZHMHNYmUCGMHBxCsBEEs0ZGTofFAea+Rqt+HNw
 zd0PQhkBd7q+Z6/nWxbQyReSY776SRojw0ZR18z3Ug4K333fii7eevDr1zVyeVZSulN/3DbUZTj
 2hR8A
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
X-SGantispam-id: 62d0fba8c2d5a4f1a29454ab8624245f
X-AntiAbuse: ID - 62d0fba8c2d5a4f1a29454ab8624245f
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xbzfJ-0000000GRgh-2OHZ-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The 'result' field is used for DMA_FROM_DEVICE operations but can share
a cacheline with its neighbors, which are instead written by the CPU.
On non-cache-coherent platforms where ARCH_DMA_MINALIGN is larger than
L1_CACHE_BYTES (e.g.: arm64, where they respectively are 128 and 64),
this can lead to data corruption on 'completion'.

Ensure 'result' is placed in his own cacheline. The ____cacheline_aligned
marker on 'transfer_head', which is only used for DMA_TO_DEVICE
operations, can now safely be dropped.

Fixes: f98cabe3f6cf ("SPI: Add virtio SPI driver")
Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index af2038a1498a..f6be97f62eff 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/completion.h>
+#include <linux/dma-mapping.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
 #include <linux/module.h>
@@ -22,8 +23,11 @@ struct virtio_spi_req {
 	struct completion completion;
 	const u8 *tx_buf;
 	u8 *rx_buf;
-	struct spi_transfer_head transfer_head	____cacheline_aligned;
+	struct spi_transfer_head transfer_head;
+
+	__dma_from_device_group_begin();
 	struct spi_transfer_result result;
+	__dma_from_device_group_end();
 };
 
 struct virtio_spi_priv {

---
base-commit: 10eb184050eeae1661a69eb59b8094633d1a9e94
change-id: 20261211-spi-virtio-dma-fix-1ad26c3ae702

Best regards,
-- 
Francesco Valla <francesco@valla.it>

