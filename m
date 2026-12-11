Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024027;
	b=TTYncM8x0l9XZCLETGDXBNZvmSDYA0XHcvq3gFIHUxXO1u1WjlFaaxf4lpbULj5Ol81C
	 DUftT3AXiKONy8JCeqvgLKGzU8XI7rTxqdOn6Onn3jtD27q1pdIMxXYooGYj/r8kmbgY2
	 n695OYQoZyZ1haE5SIVpjhJ7oCGqKtezXcyjBQJPcb/4ECQnOK/sX+EVcmKAi9r+Vm9Er
	 GeJgor5ZsOEpK0W6ARAyNKkbDVZwMnYb4nUreSaLdMUan9JoLx2ER1pSSHBN3bzNmuTLr
	 +T/yDnNsAVXvmg0ZZpInPEvyMUOsmKzLa+cfgkljm0tmuCjptzRtyLn9MknC0IbdyaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024027;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=Tys7J7j+jd3tiinOH/Msr6BeQn2b86XgYJSqGCcYlQI=;
	b=xUj+0fRN+jK3UrdIyph/YSGhfAxokROyi2jMpL30XEXJpo56JFB88UPGtsRFai/t5ROR
	 XSG+TUd5KGSeYE/PB8Evd1IqUDeL8dKtxE4xKucRDXvWWsvge79a5fp3NgP/HcxcClQ0L
	 qwcJ2yHtt5op67feZAWPZwid5KeOqu6CIRsHapZWMsQ8aT++D4zZGYOgb+XRWmq0m9waW
	 opx6cbZcQr8kzQTLwGiXshzZZnTemLDPVJM0xvYzZrg3K3xpyjcVm2DiR44ZxRroNWX2z
	 WOH+E+4Nz9W+xZKRGi3pLfS7PsQddQ0fuzto4PYsujXz5DbKir80KF0D4smHOzYDIbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=DrY3fc9p;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=WWNZ+47d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.7
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECEA3606A327
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 21:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECEA3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=DrY3fc9p;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=WWNZ+47d
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1797024026;
	 b=XsDeshHAks8Fu7lNRzqq9/kl7crvcSNny9IYCREvjKyCPs30tN0d3rQCA81KHXJU3bh+Dih09t
	  G3dPhTHXZBTtyH1911IaX3MgfEEugOCO52haeGrlIUsOCLg9TgkEVq9khcJnuYDadRJ/avrz05
	  BA1XxHU8tFSDAT2eeM/zc1ZvED2ufyHVcBXF8mxapvVay2Xi1XIAFOpQ70Pc+PWwfrrqie9zR/
	  Pj19Y7GBCArQ8hEHj6LEp17Tzw2BGysnf2DeeTnSEkkXgK1OOUoLLZlFrTYK6NE7ENDtipu6PV
	  brNVk0Gv0VyfmVpWODXbuaMwRzmpmVjQFcWCDVaC7i2z8A==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1797024026;
	bh=K/+uXxYf+tTm11+m0CGzKK7GMwSCdzQ3Ab+IWqyeYXM=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=dcclnNocq8CWIrNSt790zEZvcbgKPjix9ZuSgBVQzIIiY6zHKL5H1+bOqa8gU58iK0BmIfhvz4
	  oCucQUVU9+gsQAHWI9Z0GgFv4siCin3IoNWca8KwEcy8HD6elXs3lwR/seLJmKmQiMIpZs9Hrc
	  TJdBxStJbpIaMdGX1DxZymZhoYkStamaIIILQ3UUdumsFCLzDXbDc9CfmuHeK0Wzz9Y6xESGH0
	  lgSY+hq5Av3vPT4E+IRdKL1QOPHvhUOt48mgd2ElR6Oz6klyqSoisb7BS39dNvHR39xcF5WfaZ
	  kvcbXnTZq/v0Zh5Cbg39FSpu+L9/lGBUYvQb/Rcw6gA1EQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=Tys7J7j+jd3tiinOH/Msr6BeQn2b86XgYJSqGCcYlQI=; b=DrY3fc9pDEBbo4nlv0IxcovmXO
	fFlWO2O00+TEAWnA04+J3E21b1Fxj9nXTHzHjVHk4lFqTLJPl6i2jLlkB7cZj7OFYKNvr0zxdZepl
	VBz5SvJHYRvmVZwi5f/Al4FL1GJSLWI5eks2g9PPxRypmJoZJ01sJShsMq/E/aPiS7jI=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-h034.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82N-0000000Dtzo-09hS
	for virtualization@lists.linux.dev;
	Fri, 11 Dec 2026 21:20:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=Tys7J7j+jd3tiinOH/Msr6BeQn2b86XgYJSqGCcYlQI=; b=WWNZ+47d0D+Rv5Te+qpXJJbWl+
	DjjWQwBIO64SK8+nP8RMynUa+b0sko+Q/eS27sm+lCDTPvJ+EBNOveEIZ8nE9M6dJyU4IeY9ko+AB
	sD6+T8PvVk/CEhenPbxEkfPxiL8lCBvdiv8obxYI3n5OW6t0eL0ZIMj0YckyPhobkinU=;
Received: from [79.28.115.6] (port=62438 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82J-00000000AG6-0BS6;
	Fri, 11 Dec 2026 21:20:15 +0000
From: Francesco Valla <francesco@valla.it>
Date: Fri, 11 Dec 2026 22:19:57 +0100
Subject: [PATCH 2/9] spi: virtio: mark virtio_device_id array as const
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
Message-Id: <20261211-b4-spi-virtio-cleanup-v1-2-5b7c0a4d6e0e@valla.it>
References: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
In-Reply-To: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=706; i=francesco@valla.it;
 h=from:subject:message-id; bh=K/+uXxYf+tTm11+m0CGzKK7GMwSCdzQ3Ab+IWqyeYXM=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkymTwHhG+cuFiY+FP9+G/9+juZAQcnafPGzzqb8W2Zm
 pZsfLhdRykLgxgXg6yYIkvIuhv39sw1/5a2gfERzBxWJpAhDFycAjARjpeMDPvCXL4fyTfXTxaW
 EBLp8rU+nyC28SyPr/skRsnWoylLVzEyPF+se8zuqNg2vsl6mtXNPxTkVHpa7MPO6Wy+f0BpqoM
 bKwA=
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
X-SGantispam-id: e4b357514cccf2b0f05cb232c9da00fb
X-AntiAbuse: ID - e4b357514cccf2b0f05cb232c9da00fb
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xc82N-0000000Dtzo-09hS-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The virtio_device_id array for the driver can be const as it is
never modified, mark it as such.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index aba278cf849b..84cca2ef6e73 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -415,7 +415,7 @@ static int virtio_spi_restore(struct virtio_device *vdev)
 	return ret;
 }
 
-static struct virtio_device_id virtio_spi_id_table[] = {
+static const struct virtio_device_id virtio_spi_id_table[] = {
 	{ VIRTIO_ID_SPI, VIRTIO_DEV_ANY_ID },
 	{}
 };

-- 
2.56.1

