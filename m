Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797032070;
	b=yjswRcqoFe78s5Ek00HzoPY5qOjLI0WCYEgvoYhy3/F4Eduvi9e2VlY9VyVLWxTuXMBz
	 LsIzBvQsfohLa2wij70ofTkalpIv7RQXWnZsqO7YEzx0KWHWxED+oOMYqQsQDWQZ1vBN9
	 mx+vNNauBLR8PQbf7DupnojLM4i7KAF1ysVSs3/hdjOXlkw26bHGNGRITrrbxf8sPUkNn
	 lS6TufcyemRgdIPwUTkTDSFU8z3kblCFpaZJ3QDYYGlD1bAMuFvO2/KuZXg6ejE2RAPXI
	 G8tkJhN+V3Kmo3ohSkycUvmkZWjO2VUHI09ue6x7KOpuh1EzLz7+tpuNU5ob8p/x3ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032070;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=yr7Wa9qz3Lo99wGZ97W3aPp3Ub4PGlJ7yh87VcNuf7Y=;
	b=csRghvn3qOskx8fvspcXBoNsn9Cpr6ZE88mOBje6v8XAJ7MVvrak04w5IeFrcO65q2KH
	 4mlkwgfh6jWVhn2MgrNl1bNhiW8eDhLruPep9KBpACRZ9QChlHCDyOG9tqy0sbZqm1tgE
	 R/ptXY64RF0XGNgtqhVU1IZ1d6lZSNbOCKY1SUSMpx3wLtmWSPud+15h6nP/G7KURXplQ
	 tQUZwwjfsmQhg97g2s4lAPmF4Iy8/OZgOQrUWucCJ0JRG0WQlRrmhzCnk2MbQuK+MpxkB
	 3ESjYQ6aesFw2vdrD2uEqI3mfiRzUf3vRyJcX6YSFXPJI7Goqy9GsctfvguNtMq4cEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=dBPWIYc5;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=jL6qRmTk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.3
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55AB606A327
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 23:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B55AB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=dBPWIYc5;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=jL6qRmTk
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1797032069;
	 b=FlZKd6GNT8jazha/mNXGQNSu98VauWUnjs9lJUOHGrgMlKGL6ksMccst9mK5Hjd7DrjGyy6zZJ
	  bHIccMave2m1oDMIM8iVmpTvjOFV3F9B6rpWPOUzHnZNdfsQaDDLxWu8fWBGFSDecGGd7XYPCc
	  0KLJjboloQj4lvjIO+30aP+MefNV2MBwqOV/BMVS8K6zaruEk0wnAj698YXAzRyM9llrwch6gn
	  16fXLjBz5GQQxjxVE2UbOzIEQg9glhNq/YXiDCmb4ZSdcyh/XS7CPhHvZfyJfOl3O9EBIip0CZ
	  qt3JZdPfFYgW+TdRRwwAXhSONEVEklr2naZWPaPuBTwfRA==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com; s=arckey; t=1797032069;
	bh=+OtT5kG4pAzLr0cEQMNC1lSmxbnohpT17mHaE5g8ROo=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=kgvOwkBgvpppqruTglfJqkBXb/PohCB9q5gnNAuLH92ogCMbajzkVCD9y/cbtvQ7dQiRWbDpNS
	  viiLUX5HYRzsYynCMqT5K8z1jL28Lb22O2W+De/U1TrakgTTalTkMnkGdmrprsYE66jvAmeIUG
	  09CjWeclLfk6xiv3e5vTP3tL2N+fTaaUxa8CmuX1CtEPL8fNMpoCTV5ANmBywz3o1fu+18c1Fv
	  sI4OgnxLlsO5ZjXLmkb+5oF4p+2qTcx+dEVWgbw6FVFOTxdYLNxSwIh+WmYWDkHFWemrWRz95a
	  nuG7VOtAcn1HxCDlZp4C2f1vYpwybTzvO343o73/cP0FYw==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=yr7Wa9qz3Lo99wGZ97W3aPp3Ub4PGlJ7yh87VcNuf7Y=; b=dBPWIYc5ZA/p2hU+0eeiQx/kmO
	DrvBm6N1BQ6/9M+5447AK8l/RlnOx56FRIAxvqslwUVRPkSOlrz/v4PVXvXw582PnI5y//nMtz/1h
	nJNrgtnToCOYHcJx/1xoR2fcfM9LxuqdcC6i9hV3ibscwU0ESMYvGffSmYr6ekYsjA7U=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA8B-00000008AA5-2YlT
	for virtualization@lists.linux.dev;
	Fri, 11 Dec 2026 23:34:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=yr7Wa9qz3Lo99wGZ97W3aPp3Ub4PGlJ7yh87VcNuf7Y=; b=jL6qRmTkYuweuF8Jsjhs2ZONzQ
	NwMmQKOUWUe3lKxS1gMoFKPnyr8c912IEATNsB9iDHthXiybIXAu8E0ncsTiQDBIvSMPjnON2SA1G
	RtWGoahy1QQE2FtC/kJHOaEUx5z40HT3MLxgwqvK2/ECmxS2/Sdrmg1gAO2aXkupzIiQ=;
Received: from [79.28.115.6] (port=65129 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA87-000000001nt-1MUJ;
	Fri, 11 Dec 2026 23:34:23 +0000
From: Francesco Valla <francesco@valla.it>
Date: Sat, 12 Dec 2026 00:34:02 +0100
Subject: [PATCH v2 4/9] spi: virtio: drop redundant buffer pointers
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
Message-Id: <20261212-b4-spi-virtio-cleanup-v2-4-4c0cf8ad5a94@valla.it>
References: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
In-Reply-To: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1633; i=francesco@valla.it;
 h=from:subject:message-id; bh=+OtT5kG4pAzLr0cEQMNC1lSmxbnohpT17mHaE5g8ROo=;
 b=kA0DAAoW4q9sUlxIuQAByyZiAGsciHqjNsoRFtMUEje/fSSOperrN3ToXm/8aFWspEbNmBnTV
 4h1BAAWCgAdFiEEVK7Y3rydN/ZmsAHi4q9sUlxIuQAFAmsciHoACgkQ4q9sUlxIuQCU8wEAjo+X
 gR2NaypYK7eRPu9NGL4OcKJO1W8z6qS6wM8XC0IBALVkb5jU7ZfU3LFyIwLecOZaSmGk9V0tTnL
 nRd6OWE4J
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
X-SGantispam-id: 607fb5473cc3ffb2e7cfb15713a1cdf6
X-AntiAbuse: ID - 607fb5473cc3ffb2e7cfb15713a1cdf6
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xcA8B-00000008AA5-2YlT-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-c9nw.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The tx_buf and rx_buf pointers are not necessary, as they are not used in
functions other than the one they are assigned in. Drop them and
directly use the pointers that come with the transfer instead.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index 360ec67a5c55..6c2315205c85 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -29,8 +29,6 @@
 
 struct virtio_spi_req {
 	struct completion completion;
-	const u8 *tx_buf;
-	u8 *rx_buf;
 	struct spi_transfer_head transfer_head;
 
 	__dma_from_device_group_begin();
@@ -217,10 +215,6 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 	if (ret)
 		goto msg_done;
 
-	/* Set buffers */
-	spi_req->tx_buf = xfer->tx_buf;
-	spi_req->rx_buf = xfer->rx_buf;
-
 	/* Prepare sending of virtio message */
 	init_completion(&spi_req->completion);
 
@@ -228,14 +222,14 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 	sgs[outcnt] = &sg_out_head;
 	outcnt++;
 
-	if (spi_req->tx_buf) {
-		sg_init_one(&sg_out_payload, spi_req->tx_buf, xfer->len);
+	if (xfer->tx_buf) {
+		sg_init_one(&sg_out_payload, xfer->tx_buf, xfer->len);
 		sgs[outcnt] = &sg_out_payload;
 		outcnt++;
 	}
 
-	if (spi_req->rx_buf) {
-		sg_init_one(&sg_in_payload, spi_req->rx_buf, xfer->len);
+	if (xfer->rx_buf) {
+		sg_init_one(&sg_in_payload, xfer->rx_buf, xfer->len);
 		sgs[outcnt] = &sg_in_payload;
 		incnt++;
 	}

-- 
2.56.1

