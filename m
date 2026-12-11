Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024027;
	b=BetgmEAE9evj7YO6GMlHva4CfCp5djddrH1UZ2rp8FsnVw//y7TDm87Sxh6iwPS9Ylvn
	 rs3RRQpFEqg3RTJ11XPPEH+evAZVgyRrZsVuv449odJv1jPyw6tTBizGBK/tek5m8CoZx
	 +zbmiG7HA+W+HXnAlB92ezZXcmsaIMKFUGLwzgj3aYF8u+7nZ+2/j6rfBDuRY7WflPKXl
	 co2rSqhZOxREvatbHAcdG8zfk8DCBXGou3p9pXH3C3AFUoHkU3S6YIfSbE5K8FEmJqMAH
	 91g3zq70cmFvO+xKMEPeGoUkIYguRmBzpMX+ckp+itqm60pWIuxq9XFODP6nNkB5Nqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024027;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=rZeezYYc3GWIbdTaoGRjYDOjGleK30T9gQfSmXsNJWQ=;
	b=cRFpXkKaC1H17euD7suelL2ZNpYWRQ0m5ZTQAp4rd8tMoWC74ytc5ls2aYwzrxiSK2nH
	 QopVslC2/AcAG1E0+9GICKpetH9xITMqPxOEk0aUkttSd+NrwWuh3WuOBfEO34NviUa8D
	 +Yz4L0ttwUTsEQAszqUS2SLC0T0OZvVayeyw8DzFOmcSG9z8d4/9yQeB3vcLf7jjyXsxw
	 kgYzuDIFg21jnUKVn3E9qWirxPeHpWjgNcYHE8440dQI6vMR6j7IMMAEriiNfAXrIJ72s
	 UNTm9WCg8aorTDyNXwvIhryj+AD0FX+lGQULfm5mS1HsaQ7TPwJFPg/BJXyEgvHzHOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=0LDheTtl;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=tcLO0t7P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.5
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E84B3606A325
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 21:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E84B3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=0LDheTtl;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=tcLO0t7P
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1797024026;
	 b=Sh8X8ouE38NMWP1iYQd7gKp1t86wM6Hx7tDFmhgvAaQUtNUCMJkgGbYhNU2qUkwFpN6MGcKqyc
	  v5SgTDl1/sKu7B16kLPoL6khKyuNYyLVK1X8WS9KqYgz0wRSPI+lW2RS1HwW+9qDRDR5pECBXR
	  80+OLz8AT4l0f9FwA0EP7Ql6ZzPeBDUzO0mf3AyhxcGBpyI4tIHtdhTGdu6JOaslfijjevgRdw
	  CSr8tqlWt+9pvtcekYKDIMJmhsSe7P2CZJBFWYay64s0fVBKV1AePNnD3VD6HGvs8oh/g3iivx
	  0cdn19Nn0T6IZR8JVtx28f2Qdf5KagkSjBtA0iN5h7L5ng==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1797024026;
	bh=jETedJezRGgFlXXSId4ZHeJ1gPMYWGFTUH1xUWVTvjE=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=D+f+iIMSod3lghiMB0oTQjatj/iBxmRqK2wdQtWlNjSUHIFcIuXViVvrZo5QKFp8fxXYt4Uf6y
	  mQyncsKD7IhBR9NGo87QoxlTHgC7Ju7CRvDGceClrLLWvKy3oTVZEozJpZEgCsp7HI+oOnb7yr
	  zk2IjX1fiCRrBIMFwc/xFUPS7GfX4ZpKC28MG9BnNnUicsiDDuI4VtCaSbUsdcW27R/3iJphYM
	  J2X3Nvu2/LFdaq5Wg30cHFAou2f6brNfOneQxJFoWz8rZjdbiThFEKe742gnYSYV4q/xbiw0HH
	  olADTnc2IExKor/CAa5Dzl5GCwT0WUedD/8Xoa35VQkvuA==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=rZeezYYc3GWIbdTaoGRjYDOjGleK30T9gQfSmXsNJWQ=; b=0LDheTtlnt3ujZmUiuLxKpYurt
	r9dYQxcVYMof2MZkMGrZ9NSfTcpgkeW9FA8HOv4AAF/6YuvZYRCv4PC1uAjsPl8cigC689sKYm6Ox
	4AMKFeY7iStKxj556a25FocCO3DpmGnVINtXm7G7+6C+6ZW8aAD7ClT6cLoojv2eGeOc=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-h034.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82M-0000000DtzR-3ylK
	for virtualization@lists.linux.dev;
	Fri, 11 Dec 2026 21:20:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=rZeezYYc3GWIbdTaoGRjYDOjGleK30T9gQfSmXsNJWQ=; b=tcLO0t7PsO9n30IRHfqAzLcNca
	nHdxRQi0qru79mEdAZT0rZnL8N0h+05CcN/CfrHKTtzTaIqRhuNptCrdFj8B6r3jwCdUgLCH2H++g
	jr83dZ015Ovdl1IQ9BEeWt2uHOZ4cJdW+4JwAmAOyOoF1dz9eel/2D5BrS8lsLEjlqdQ=;
Received: from [79.28.115.6] (port=62438 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82I-00000000AG6-2wOI;
	Fri, 11 Dec 2026 21:20:14 +0000
From: Francesco Valla <francesco@valla.it>
Date: Fri, 11 Dec 2026 22:19:56 +0100
Subject: [PATCH 1/9] spi: virtio: rework transfer setup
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
Message-Id: <20261211-b4-spi-virtio-cleanup-v1-1-5b7c0a4d6e0e@valla.it>
References: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
In-Reply-To: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3519; i=francesco@valla.it;
 h=from:subject:message-id; bh=jETedJezRGgFlXXSId4ZHeJ1gPMYWGFTUH1xUWVTvjE=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkymTw7+l7rFkzaum7CAj+5pvim6NnRPD/fTYpvqyz+u
 evjDgfXjlIWBjEuBlkxRZaQdTfu7Zlr/i1tA+MjmDmsTCBDGLg4BWAissWMDB+bfMSM/ktdu/jr
 jbvFvkONs17nv1uy73XR6TWs7IU9MUsZGe59bd+WbfC/Task6Ah3SsCrLJZg+74rm7n9iles7Lo
 /nx8A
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
X-SGantispam-id: c90d7ce4480cc52c4638e39ed3275450
X-AntiAbuse: ID - c90d7ce4480cc52c4638e39ed3275450
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xc82M-0000000DtzR-3ylK-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The driver assumes that certain parameters coming from the SPI subsystem
match the ones from the virtio specification; while that is currently
the case, there is no hard requirement on it in the specification.
Moreover, not all parameters fall under this assumption, leading to a
mixture of direct assignments and translations.

Rework the transfer setup function by:
  - translating the mode bits one-by-one, dropping the (now useless)
    static asserts;
  - adding a simple helper function for nbits conversion.

This leads to a much more readable implementation, with a clear
separation between the spi and virtio sides.

No functional change intended.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 45 +++++++++++++++++++++++++++++----------------
 1 file changed, 29 insertions(+), 16 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index af2038a1498a..aba278cf849b 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -15,9 +15,6 @@
 #include <linux/virtio_ring.h>
 #include <linux/virtio_spi.h>
 
-#define VIRTIO_SPI_MODE_MASK \
-	(SPI_MODE_X_MASK | SPI_CS_HIGH | SPI_LSB_FIRST)
-
 struct virtio_spi_req {
 	struct completion completion;
 	const u8 *tx_buf;
@@ -141,6 +138,22 @@ static int virtio_spi_set_delays(struct spi_transfer_head *th,
 	return 0;
 }
 
+static u8 virtio_spi_translate_nbits(u8 spi_nbits)
+{
+	switch (spi_nbits) {
+	case SPI_NBITS_SINGLE:
+		return 1;
+	case SPI_NBITS_DUAL:
+		return 2;
+	case SPI_NBITS_QUAD:
+		return 4;
+	case SPI_NBITS_OCTAL:
+		return 8;
+	default:
+		return 0;
+	}
+}
+
 static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 				   struct spi_device *spi,
 				   struct spi_transfer *xfer)
@@ -152,6 +165,7 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 	struct scatterlist *sgs[4];
 	unsigned int outcnt = 0;
 	unsigned int incnt = 0;
+	u32 mode = 0;
 	int ret;
 
 	struct virtio_spi_req *spi_req __free(kfree) = kzalloc_obj(*spi_req);
@@ -164,24 +178,23 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 	th->chip_select_id = spi_get_chipselect(spi, 0);
 	th->bits_per_word = xfer->bits_per_word;
 	th->cs_change = xfer->cs_change;
-	th->tx_nbits = xfer->tx_nbits;
-	th->rx_nbits = xfer->rx_nbits;
+	th->tx_nbits = virtio_spi_translate_nbits(xfer->tx_nbits);
+	th->rx_nbits = virtio_spi_translate_nbits(xfer->rx_nbits);
 	th->reserved[0] = 0;
 	th->reserved[1] = 0;
 	th->reserved[2] = 0;
 
-	static_assert(VIRTIO_SPI_CPHA == SPI_CPHA,
-		      "VIRTIO_SPI_CPHA must match SPI_CPHA");
-	static_assert(VIRTIO_SPI_CPOL == SPI_CPOL,
-		      "VIRTIO_SPI_CPOL must match SPI_CPOL");
-	static_assert(VIRTIO_SPI_CS_HIGH == SPI_CS_HIGH,
-		      "VIRTIO_SPI_CS_HIGH must match SPI_CS_HIGH");
-	static_assert(VIRTIO_SPI_MODE_LSB_FIRST == SPI_LSB_FIRST,
-		      "VIRTIO_SPI_MODE_LSB_FIRST must match SPI_LSB_FIRST");
-
-	th->mode = cpu_to_le32(spi->mode & VIRTIO_SPI_MODE_MASK);
+	if (spi->mode & SPI_CPHA)
+		mode |= VIRTIO_SPI_CPHA;
+	if (spi->mode & SPI_CPOL)
+		mode |= VIRTIO_SPI_CPOL;
+	if (spi->mode & SPI_CS_HIGH)
+		mode |= VIRTIO_SPI_CS_HIGH;
+	if (spi->mode & SPI_LSB_FIRST)
+		mode |= VIRTIO_SPI_MODE_LSB_FIRST;
 	if (spi->mode & SPI_LOOP)
-		th->mode |= cpu_to_le32(VIRTIO_SPI_MODE_LOOP);
+		mode |= VIRTIO_SPI_MODE_LOOP;
+	th->mode = cpu_to_le32(mode);
 
 	th->freq = cpu_to_le32(xfer->speed_hz);
 

-- 
2.56.1

