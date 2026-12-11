Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024028;
	b=Oyym2oTWALbALc8OGI89jIYJ3cFAcNd56WVEqWGF39wednZNLi+/vxYwp5lLuSgDcgdR
	 PHbQMfouvWKV4nrXIJGoaD+LBqfN7JR/YNWHwYq2opEzQuXVswxovtVbFywqRtv1tyR7y
	 RCX0/jawyTwNPPR3GIZJAtHkNMzt4tWFaaCwTKGyfR4AQDqL2Z5W1vtQqwMk08bJZOlTu
	 lky3AcPfVhn62XWtJZUhWI0qrDJTXO5/migEM6Yu6SyNNkqFTDZpwYju+1C02Oq30j3/n
	 1OSns3CFHr3FJTCT1TPocKO6FSq8NiE0pIGssUCW9xN58Rmfx7u3dsEcG8RUL/5h1yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024028;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=dwFtbts6sT6UXhFXG2QvOZ+FBZ7/0F7tNRQ7CpSe1Z8=;
	b=X24I7wODNxZHmVlptwS56eOozqIxj1g4IaQHB/vDFr/ZlU/EbbrpNV4uVQ5cqnk2Icaz
	 j9Rsi6g6+Fwij9DETVYHHVClgs9wrJTG7vG4XGXbGSU7MZtTnHAdLygtkHa/YkHl4fF2x
	 qcriPF1LFJ8JBQ4toHKZhrJPHg1Ar3mNPhj/ZtnfDjZHW0JTybgM0ZJQRD+upungqRaAP
	 R7E3Fzuzd8tKeiQb8s2opeggb08eAortuayCGcTX7+94EHcwL/B9It7/nMHSqonwS43pS
	 AF9hi6AFohUQdqndFgb73ZfFPkXvqnTieee6NJYTKIfMGtgeoP0QbQ6CZh0IKLDrNqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=hOzfsGfA;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=owNXOFn5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.5
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 121FC606A338
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 21:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 121FC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=hOzfsGfA;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=owNXOFn5
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797024027;
	 b=V/DdobpN88pSzg2tbKPmEseBrLDYTw7o68tgX8lCribI5w9a514VHy3bQbokC1ZgzKXRvhPss/
	  dEV5yBUm+bI97NLUsxBFaZL4H3AJWbzTb12dfSpp95aSa/2MIBsPZ4X4djk1MB/pozZgNY/2Ka
	  ktOYTD2XUxoxUkwcPJ6WlEyEV0+3itTas9w/6D84DOosQA6USp1Vekg11ZJtNGc99gQ3se/ruV
	  GcTfGabdyYVjL4k6cfD1jUGEwL6gxbIs1I59S7nD00eobVJ/8LtZdYnMPhtwgBTqys1PnGumHo
	  cgV98SJHpZanG+r8gmF6sPVAiVRQbiArAkZJKKO9TboAqQ==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797024027;
	bh=esS2/EqCKaxWHgZlNfNCOVmqTmg4FGbNwqDTwYKCrYY=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=rhgH570lUJ9oQpUvyYoQD+BA+Nkolfc5OyfHuzUM20UUC5RcTj+/nGxB87WVyz+qWrPVt2soMk
	  O1qv4c5gppSZeJu2Ae0zlLPfGapccJUrIpJy5t7wzDo7CXcFTo1SRzHekffYsPel86qonpIjAa
	  YlNXK+FY4dWHyI4VEvLMz9NWJvhqSBClCK8egHKUX88Y8X1d7AUO7lwBWjiiirWBsbH+Au7aJu
	  dHyFu72TsDZkr7ZZUt0UNEbbKI6QQ3FQw0P/C2CvGz3+MYdOPTql0S12lf+uL4twfo/KQPhXOP
	  cqb3LyU6ttTOqGe3SM/OtLtiEieeeSlpLGerqisMT8pb0Q==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=dwFtbts6sT6UXhFXG2QvOZ+FBZ7/0F7tNRQ7CpSe1Z8=; b=hOzfsGfAlGNO4iar7eT9/gOVlu
	6vldAq51dmQ7ddNBzVvZ9RINZeF+smdRhuyvkojeQS6uK4DONl7jINQlbsgMbDvBDVGRRX27e59Gd
	0OZuT71vz+GzyinZbrSbXOkK5zemfS4a/C6GrEssJWEypRFdmMWqhzagBUKUkgvVnduE=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82O-00000005qye-1WJo
	for virtualization@lists.linux.dev;
	Fri, 11 Dec 2026 21:20:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=dwFtbts6sT6UXhFXG2QvOZ+FBZ7/0F7tNRQ7CpSe1Z8=; b=owNXOFn5GpMPcZs+MZtsuy0ZdF
	QVzvFZy/5AGp7XaLr8PVCviOx0l/TC953DkyLDL6bUD4umIFlJfZ6qBkffHkJ2GkmTsSxgwcYJq3N
	3g6VBg27bshbr5ZCWFnwyXz1gkeRT/1HRRL1WieYSOlPY7fhHyIi6LaKM54f3s669INI=;
Received: from [79.28.115.6] (port=62438 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82K-00000000AG6-0JXZ;
	Fri, 11 Dec 2026 21:20:16 +0000
From: Francesco Valla <francesco@valla.it>
Date: Fri, 11 Dec 2026 22:20:00 +0100
Subject: [PATCH 5/9] spi: virtio: convert to cread_le accessors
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
Message-Id: <20261211-b4-spi-virtio-cleanup-v1-5-5b7c0a4d6e0e@valla.it>
References: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
In-Reply-To: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3309; i=francesco@valla.it;
 h=from:subject:message-id; bh=esS2/EqCKaxWHgZlNfNCOVmqTmg4FGbNwqDTwYKCrYY=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkymbyJNTpNCX9Y1WrnWCzKVnNyv7/Kkm/v1+PNnvEF/
 zZxbWjrKGVhEONikBVTZAlZd+Penrnm39I2MD6CmcPKBDKEgYtTACYyYw8jw8u8017u2Zk/OeMY
 rsSkvHM6unN9ZPqD6YL7jzVca9mdv43hv9O6oFlTn//QsWfJvC2QL73yyUXnGVscfXcLznHt8du
 swA8A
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
X-SGantispam-id: 4b90da67e78d08ba317b9450fff9bf2d
X-AntiAbuse: ID - 4b90da67e78d08ba317b9450fff9bf2d
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xc82O-00000005qye-1WJo-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

All members of the spi-virtio config space are defined as little endian
only in the virtio specification, use the virtio_cread_le accessor for
them.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 32 ++++++++++++++------------------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index bd41a7d23976..18c01f51cf43 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -18,7 +18,6 @@
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
 #include <linux/spi/spi.h>
-#include <linux/stddef.h>
 #include <linux/types.h>
 #include <linux/virtio.h>
 #include <linux/virtio_config.h>
@@ -276,14 +275,13 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
 	u8 tx_nbits_supported;
 	u8 rx_nbits_supported;
 
-	cs_max_number = virtio_cread8(vdev, offsetof(struct virtio_spi_config,
-						     cs_max_number));
+	virtio_cread_le(vdev, struct virtio_spi_config, cs_max_number,
+			&cs_max_number);
 	ctrl->num_chipselect = cs_max_number;
 
 	/* Set the mode bits which are understood by this driver */
-	mode_func_supported =
-		virtio_cread32(vdev, offsetof(struct virtio_spi_config,
-					      mode_func_supported));
+	virtio_cread_le(vdev, struct virtio_spi_config, mode_func_supported,
+			&mode_func_supported);
 	ctrl->mode_bits = 0;
 	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_CS_HIGH)
 		ctrl->mode_bits |= SPI_CS_HIGH;
@@ -295,18 +293,18 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
 		ctrl->mode_bits |= SPI_LSB_FIRST;
 	if (mode_func_supported & VIRTIO_SPI_MF_SUPPORT_LOOPBACK)
 		ctrl->mode_bits |= SPI_LOOP;
-	tx_nbits_supported =
-		virtio_cread8(vdev, offsetof(struct virtio_spi_config,
-					     tx_nbits_supported));
+
+	virtio_cread_le(vdev, struct virtio_spi_config, tx_nbits_supported,
+			&tx_nbits_supported);
 	if (tx_nbits_supported & VIRTIO_SPI_RX_TX_SUPPORT_DUAL)
 		ctrl->mode_bits |= SPI_TX_DUAL;
 	if (tx_nbits_supported & VIRTIO_SPI_RX_TX_SUPPORT_QUAD)
 		ctrl->mode_bits |= SPI_TX_QUAD;
 	if (tx_nbits_supported & VIRTIO_SPI_RX_TX_SUPPORT_OCTAL)
 		ctrl->mode_bits |= SPI_TX_OCTAL;
-	rx_nbits_supported =
-		virtio_cread8(vdev, offsetof(struct virtio_spi_config,
-					     rx_nbits_supported));
+
+	virtio_cread_le(vdev, struct virtio_spi_config, rx_nbits_supported,
+			&rx_nbits_supported);
 	if (rx_nbits_supported & VIRTIO_SPI_RX_TX_SUPPORT_DUAL)
 		ctrl->mode_bits |= SPI_RX_DUAL;
 	if (rx_nbits_supported & VIRTIO_SPI_RX_TX_SUPPORT_QUAD)
@@ -314,13 +312,11 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
 	if (rx_nbits_supported & VIRTIO_SPI_RX_TX_SUPPORT_OCTAL)
 		ctrl->mode_bits |= SPI_RX_OCTAL;
 
-	ctrl->bits_per_word_mask =
-		virtio_cread32(vdev, offsetof(struct virtio_spi_config,
-					      bits_per_word_mask));
+	virtio_cread_le(vdev, struct virtio_spi_config, bits_per_word_mask,
+			&ctrl->bits_per_word_mask);
 
-	ctrl->max_speed_hz =
-		virtio_cread32(vdev, offsetof(struct virtio_spi_config,
-					      max_freq_hz));
+	virtio_cread_le(vdev, struct virtio_spi_config, max_freq_hz,
+			&ctrl->max_speed_hz);
 }
 
 static int virtio_spi_find_vqs(struct virtio_spi_priv *priv)

-- 
2.56.1

