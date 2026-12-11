Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797032070;
	b=CkK1VIskmHE7VlEizaDjF3elpsHd/oxUvGs3s0h39WhNExvlO5n0kF29efRwQIUzJlkb
	 6ETLiUoq8zmZJcaJVsuGxRD2Etv+HqMhBpOs85aSX2tSk/4QOkJ1Ryng0joFmsWp4hxpk
	 KCeDtTIfbBdtv8vrE/dq2wisTDSUXjK3J+JIjiZTmuSv1VPCGZ2rtYtCQMCd8mb57kp8D
	 XbbzLouD6mlUVreWdtJ3jvsUAu8zaI8msPV7x9irHy1UOkBqBoG3aewggymcWZyXebv5H
	 LHjqKw1hPcXCSeTrvKWJSAJpVGAZCN31mkaY+AxN9OHLBO0zFt9S9+7L/C/GcFconyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032070;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=00FxzjgyYewsH0dHrar1yLbxnpxf8mWfhJr0nUu1T8U=;
	b=mBLMmFvkIFW7Vb8i/qgGvb1QtFzDX16EcKbLyBp2M/mATMMcskRAKP2RABIXQsCMN/na
	 4oji7lSYQ+B8HDW/1hVRLRirT/5T8cBQdSlGMnADFGG8iEo3/csDTeoajWqnVNZp6Ra+a
	 hj9bX22hoQVNLdQpHi1qJcS4wafp+FPnu8BMLkDB0HpWUSkVLdwjWO0s/1oSDxr2l4IxG
	 FAoAaHdZkNnH1LABjbYchiXWpygZBwFpPSDsANxW8KL45yPTvtH7Fcr+u/BfQzReS7uIy
	 snAvX6vemrevNJDXMJ3SLL0IvhtbHYE5xKcTJW86KrJ1hBYMMAtIrnv51ZexV+3zYOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=Kfu0d4I6;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=nmSsZaN8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.0
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD1F606A32E
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 23:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DD1F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=Kfu0d4I6;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=nmSsZaN8
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797032070;
	 b=oFAjSwFYkmysiE2xYL7upjeLzRd05VgKnc6UVAsaCejzxE4o7R9zBsYNzgDjpVYX0CTgLp82eN
	  0gZBjvmbUuAr0k8XDIloEyjKGHo1NpvpmBLJLriUAkiGZpzEqjAaSq44miLqPZMX04M6+8Utq7
	  j3rcfpaYGnNe+9nGFIBB5usqzsa/lIlnXOfJAXka/UGZ877fxQPkJA1YAchULkMGBYnQTE1PVm
	  HyLY0U8kwkEX+Ud46wVuqMJiQ0D5peW5axaM8DjTPNds3s8r6n3/gEPqCB/2rOGBIXaxjpCRpd
	  5ISCqU2vHbZJhic9nFKSo8zYGY8BqWLrq94ui+YGB2O4kg==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797032070;
	bh=AM5sz0pHJY/zTxEzhn+LX0abOG9ZxkviHBWqnh1wOek=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=vVYgS5tTwNTGoj2/26pJOzfD2W4ybdrJ/86rm4q7CdH8EbDy/cbFwbeRT+Tj0mjwPteV/h7BgY
	  uGnD66VBJgY73StDHYKi1JSfHKjmmQVtnHCy/YLhpmKmFjF9/dWbF16yCtUd39I66v8JUrIGGJ
	  aCAZa1tLnNYWqkKEXrujsetpbk4AGnCAytpjshAcijY0yjc4PeDH+2CiS33NPjUiqmYyADXZ5k
	  FoWNlNVRXxmPFuQ46SHkF286JORLtKc6Z8BGS8PvJG6RMTbswv3/DbD0dW7TxZjILFFZ9SrcDk
	  Jj6Av3nly6gvg3hFl3NW7Ol6AGKNNEz9iZK8rlS387Da1A==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=00FxzjgyYewsH0dHrar1yLbxnpxf8mWfhJr0nUu1T8U=; b=Kfu0d4I6UT+linqP2KT9C6XBLm
	wYmWIDU0dTY6MHvcVoe+4Vu9JSIUSWVYlzDXyPN5aopqRuhpuqhink6fSHm8kzCiQocQkx0FF9y2b
	nbBDi/vNl62gD3NuujVBa70yX60G0QqgwqSkr1FS3QSd12qCwtmo5EvhzcXrIxoaJM9Y=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA8C-00000007I1O-0n9i
	for virtualization@lists.linux.dev;
	Fri, 11 Dec 2026 23:34:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=00FxzjgyYewsH0dHrar1yLbxnpxf8mWfhJr0nUu1T8U=; b=nmSsZaN85zT8ywoYBOjOcXDNsF
	b8x1QoLVP9AZID6q2I4KbXdW3joW/kMswUBpbJW16Ag5kmDdKezzYXCWAViQ0xpOP41QIcaawO9hd
	mnBWYSesQ0h1B2IVqRYlH1dcSYByhZlVuXlX6oCnmEdUmog04hgAky1j16tysHVThjHM=;
Received: from [79.28.115.6] (port=65129 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA88-000000001nt-0S20;
	Fri, 11 Dec 2026 23:34:24 +0000
From: Francesco Valla <francesco@valla.it>
Date: Sat, 12 Dec 2026 00:34:03 +0100
Subject: [PATCH v2 5/9] spi: virtio: convert to cread_le accessors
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
Message-Id: <20261212-b4-spi-virtio-cleanup-v2-5-4c0cf8ad5a94@valla.it>
References: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
In-Reply-To: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3309; i=francesco@valla.it;
 h=from:subject:message-id; bh=AM5sz0pHJY/zTxEzhn+LX0abOG9ZxkviHBWqnh1wOek=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkyHVVnhZtfqKsetFz3Wc4z8HvL51cTSryb9oQ4H1i05
 9S1NzxmHaUsDGJcDLJiiiwh627c2zPX/FvaBsZHMHNYmUCGMHBxCsBEHixi+O9s2eHk59Oouo57
 aa2JZsvDa8ekCv+klxiFLtf4xvH+RDjDX7GFGudi3VP/+51szpR0Wmty94P3zRezf63I6ej4rmq
 /lw8A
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
X-SGantispam-id: add15d5187626f784da7cafd6c12669b
X-AntiAbuse: ID - add15d5187626f784da7cafd6c12669b
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xcA8C-00000007I1O-0n9i-feedback@antispam.mailspamprotection.com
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
index 6c2315205c85..8a2e5192b3ca 100644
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
@@ -279,14 +278,13 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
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
@@ -298,18 +296,18 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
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
@@ -317,13 +315,11 @@ static void virtio_spi_read_config(struct virtio_device *vdev)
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

