Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797032068;
	b=x0oKNdABLQgF/EtyUze8fsoF+9Fq83WZAVJvldN0zBB9K12crrG1xJ5GWcgwImNde05O
	 WAXWzJBpkUq4a/gMNtaT4A9jUJuMBUvS1dnqelG2pqrE3HVWQ1jI5P9QrY4LKo+027Gdd
	 XrGg4lFU6rxKaWNd3/5/cOdwCb8xpF/aThUGysN0A7QqRsHZ6/Drr5vGoIXHFXTt6kKa0
	 /wCjGb+EPL49DpA+JvFlmqJhCSwFftin23dEh8JNu+1BCgB/UWklyV6SvAgFPqJjZ+ET9
	 AcQh5r6VDGAnZhtz8uRoTBlWaHEQJAT/aZO3eJT7PtY1Uiepm6NJEf1kIfKTxjwWc7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032068;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=UUwcdYV8NXbAtts2d8AvYDR0gQKj/9vN/NPXfEw7MWo=;
	b=wt01EJc+Fzfi+vuiWmbsQsYeuMGGYCIgTQk3Y9BKjG5hiTFBxW+n1PPlyrKSavf/bx+W
	 yCyuYYtl0/rIukQrIA7zaWBDqPUJ7Jw+Mf/DkZuiOWh+Y4NsvZJcN1ePIjK3IuJdaZnnC
	 i6zUtgLnJYrhPunW51TDP+JrMdqxv/obdmOcpfWd+Br/u5vuVackgGZaowKUvH2W1dQOI
	 mM+xT2b4+pbLRGJOiSPFlyUybrInQdUMKbV1/AuSbET970f8uHq/ufgYkIGhiftW896Iw
	 wM5StBxWpqUr3q2Oh1HVxbobAEzTKtZUOK2ma+EIQGCFuxDb03K+aR6XXWoxTq3UQsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=ol5EpgSF;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=bkdrYVDA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.5
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98080606A327
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 23:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98080606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=ol5EpgSF;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=bkdrYVDA
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1797032067;
	 b=ly07QInNSe0Ay0sxOgMPQVnbx5xLd/5RIi0F2GtS0CPMV9SqwG0loRJgQLZTRd9+fuzXrX7ZnZ
	  PRkCvX56ZeqYdcqY/Yn/5FgB3qUWQEqrPEhCE50bmf4GYyQC8iSfFiXB5kmXCQrURbdsGDuEFB
	  bFGJ0zuvscoru2G598RKDEGqRe6OUloYgwpBbw4KHi6S1FFG1TEtHV4Q1byT70Qpwgv0yfTyfS
	  iM8c4rpFeNlCVueq3DRYAu6tmE7nexX5JeWYi6DTtDGD7m2xim+H16JaIh6iBztXDEXbsA0jcy
	  3wrAGYP3UuxAWBcveKlCazYQKQ8u2UMTCCRfFdu2iK/W1g==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1797032067;
	bh=l49quS6VWglkra0Dza9LrwIfPTq+FkYpuH8zT7mQWe0=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=JETzNu5T8kNmD113baijps2Cs+p0bTnux+Kt/FQOW8chbZhY8sxiXCZH43O0tWRWzFf14a8Eji
	  zMsX+Y3XB21P0GuFTrSgGIelIg6V0ApvQ/owDAeprwyr7vAO2cNoHZMKHSAb52SjIcGdx8wxRi
	  8PLq6AlIreIx9oU4vEGq4VuwY9haQ8hd1twb+MyTpFuU7giDJTBvxMNwLvEOrOia9fVxryz3nq
	  DGrNxGz9lh6CQB7vplK24UtrGCCxHghcfc7KTgEXJnDTvb5HUCeFkZFoA2TrwJPZTS9LSDsGkM
	  hBi8FZABc2K9uJ+ZH39lhmAhE7XWxRrKWcilwDWsRYITEA==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=UUwcdYV8NXbAtts2d8AvYDR0gQKj/9vN/NPXfEw7MWo=; b=ol5EpgSFRWxQiS1QCoNDCb06Jd
	nkiDYJmAnfom5gVbJjxLLG7S2Qp9MMSFJwL0HxlQis9IrWw7J4Fjdb7B8xk0LlkoGyVuA90cVqnhF
	IYqn5vEe8cRijqNyN2LcYjkPceIRuGSq1wdVbvZvsN06aLoUCcZgMB8FlC3+06JQb46k=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA89-00000008A91-1fqa
	for virtualization@lists.linux.dev;
	Fri, 11 Dec 2026 23:34:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=UUwcdYV8NXbAtts2d8AvYDR0gQKj/9vN/NPXfEw7MWo=; b=bkdrYVDAUhjNHw7gHQvpim2z46
	CgAzwNzJZkRapw+p7AqrGQZIdcDZY710ovMaAYI1Ov0BeIqZ2+Cg6shcL6GmnQYKWVDlfQbIsqGdu
	iOrvJN2rTIffSENehP86Wf4ykYMx3lwc+lkkIlUItlLk2mqHvAOdZTCXU6cjFFrfVMuw=;
Received: from [79.28.115.6] (port=65129 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA84-000000001nt-47gF;
	Fri, 11 Dec 2026 23:34:21 +0000
From: Francesco Valla <francesco@valla.it>
Date: Sat, 12 Dec 2026 00:33:59 +0100
Subject: [PATCH v2 1/9] spi: virtio: rework transfer setup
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
Message-Id: <20261212-b4-spi-virtio-cleanup-v2-1-4c0cf8ad5a94@valla.it>
References: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
In-Reply-To: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3519; i=francesco@valla.it;
 h=from:subject:message-id; bh=l49quS6VWglkra0Dza9LrwIfPTq+FkYpuH8zT7mQWe0=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkyHZXLnr6ZVjthxkH/19eXi2l/qtaY4u0bbbRkbesho
 ckexxbM6yhlYRDjYpAVU2QJWXfj3p655t/SNjA+gpnDygQyhIGLUwAmsimR4X+Ql7b0AzMmZ4FT
 VUzSa2fON/bqfcX5T4PvwHkR84fr34Yx/OH0kmSc8s177s/Q7fmv9y5cIp34fN229RFBLVUK9gm
 PdVgB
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
X-SGantispam-id: 318ddf723994e78c9b0fbec6a5e22d1b
X-AntiAbuse: ID - 318ddf723994e78c9b0fbec6a5e22d1b
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xcA89-00000008A91-1fqa-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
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
index f6be97f62eff..f70b59add224 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -16,9 +16,6 @@
 #include <linux/virtio_ring.h>
 #include <linux/virtio_spi.h>
 
-#define VIRTIO_SPI_MODE_MASK \
-	(SPI_MODE_X_MASK | SPI_CS_HIGH | SPI_LSB_FIRST)
-
 struct virtio_spi_req {
 	struct completion completion;
 	const u8 *tx_buf;
@@ -145,6 +142,22 @@ static int virtio_spi_set_delays(struct spi_transfer_head *th,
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
@@ -156,6 +169,7 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 	struct scatterlist *sgs[4];
 	unsigned int outcnt = 0;
 	unsigned int incnt = 0;
+	u32 mode = 0;
 	int ret;
 
 	struct virtio_spi_req *spi_req __free(kfree) = kzalloc_obj(*spi_req);
@@ -168,24 +182,23 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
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

