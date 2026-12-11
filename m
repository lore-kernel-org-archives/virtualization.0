Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797032068;
	b=PGlyWQ452zKvwjtvBCcMuCaDWG/y8/kPlZPe12JcM9RefMKpc7/ZCW2GcMcqKzTxVEzA
	 /BBQkIWhmLCH+TpyR+5VgVb1Hy8ALPMvRGsaDXOLk8zh5llnopD6xmTY3mScfOw/a3IS4
	 zdp+EWy7evpYoFMdlKYR1JQOtt1oqyfLkzlRpRvDRe+OSpxzEhMHPVxZwKvMAgg//7JHZ
	 CtcQYioh70s8z9uAetmaG+JkdoJNczpXxGFNSLVlSG6UijQqSgIOdUkm1vw5I0qNtAxWr
	 BOLvfu16KVxEYZW2kGgz5aCYamBZ+QACkTEckxSwX+cfWu8ejB4PzgNrdPlLIu5SBeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032068;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=2BBELYhCMddswVp+I1i1GaEY1rmh7Oq9SINSVGx+T58=;
	b=YgdUmy7co3FetORH5i8QKQ3ReMuIDGgxNjwrCH1FU9L/wu+IqFliCwqrhCo4v9CYUegP
	 tNstBjLjvNtAZtdI6EFpOHzrLbu9D+ZFh5JFkQ2hHo8YFxBIYxHKB6fYIBy0Rd1hDJNko
	 o3ohpidQYOC1P7MxsakNn5MaAioFVv4EDLqYpFYLHRshcs8L2J9G63Ywg9GxkPmS7k/ET
	 RZsboo1VWcCL/DAkeaPBzAplW7xMCy41E4gw6pkOCwD+fSneyukMr9guSBI4aufxwXG67
	 hIg5V/yRvWnlebtEKePyJy209levBHyih9eA2kShUFwHQ9pLpj0rGI0QgIVyj9zDDBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b="JJQcN/Xo";
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=bZ35DBy9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.2
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A068606A32E
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 23:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A068606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=JJQcN/Xo;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=bZ35DBy9
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797032067;
	 b=Maau/YEu7NF7vMDSE9OlaPkpzk4AWMV59om7IigVs9qcGtF0BGDqNGMB8/BbgTeImKc4cWnq75
	  s+DGlAIoGN2mSMI0/SuNNHI+FzkRhcxVukVcg4LokXFzhU394kWe5GMe7xEk4nhfCxb9VwBN4T
	  5omEOn+2OZhIfT9Y4f/S2yF5Cu2CO4HZa3jvMyox8nQQ0OlCAja65m62A7ioBqlnpNm3BM2Twf
	  lK//tHTlEzPMgigat9yJow+iyJustqBhFgQtfyA4EjjOBPIvrtCnNwRO+Dff+++qP3t6VjZ7vn
	  mNyXftsRNUvrRk216L2wLEZGZeZUjdKHepGpg1R85aKw4w==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797032067;
	bh=tcFg4McYJY05s8112UP1QqH4YtaxnjznSR6qwTUB2/Y=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=CArKFs4syOd3q9C2xTolnH3YSeyGmejRs11v9F+WVDHsbrKIyGIkpLnrIdeIfXjOBdCyJY+HQT
	  Cisix8WPd1KWiRImoshHw3SjJCnrzIdXIO2q/k3o8Ke4/mqYI+lW/C/LcMYxc/L/cBzlawb33B
	  J9kCaThgL+zCTrhOWFexOUl1aHo9cA3A+q2OOJs5kEZKTdZl1dfOIQeTkgADRERkaTXDFZBNs1
	  Htce7I9K0laiaWdaumVY43pKTnK293w+wbXu+p4Kk1h0XoTe5TGQC/lP7Qf/YNiJfc2YmLt7bJ
	  L5nn3EU0TLMD+0JdbV7xVkndQF6wJCuP4YUMx9VM7pMGng==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=2BBELYhCMddswVp+I1i1GaEY1rmh7Oq9SINSVGx+T58=; b=JJQcN/XouEczwznaUMs4bwyKT6
	ZHsdzqQXUcfyHNe7vwVgOO9RA80VWmO0mrBXPEIfav4z69vh+PF9ECCmyX5JN6C3nQ80lnUft69Tl
	gYK11OYcAvIMUxvYQBqdRLUkHNw/4BZMJhoKuANWehVr2QlDFMyHzCVw850TzWR7FEck=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA89-00000007I01-3Lhf
	for virtualization@lists.linux.dev;
	Fri, 11 Dec 2026 23:34:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=2BBELYhCMddswVp+I1i1GaEY1rmh7Oq9SINSVGx+T58=; b=bZ35DBy9g4soG2UIOxddnzTFnA
	ZdIKmlUuwRXlnmijnLhMl2XU3bUdos89CHYo126BkqLFffFnXLEytdb2plG3gB6K1ElSTgB0zUfFE
	/KJ6Dq0DGvSj+McQahIKf/dkmfdDOKoBYw91uXUlnkt6G8TbNi3KamfRDQZ7GTEVdBEA=;
Received: from [79.28.115.6] (port=65129 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA85-000000001nt-3hZH;
	Fri, 11 Dec 2026 23:34:22 +0000
From: Francesco Valla <francesco@valla.it>
Date: Sat, 12 Dec 2026 00:34:00 +0100
Subject: [PATCH v2 2/9] spi: virtio: mark virtio_device_id array as const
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
Message-Id: <20261212-b4-spi-virtio-cleanup-v2-2-4c0cf8ad5a94@valla.it>
References: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
In-Reply-To: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=706; i=francesco@valla.it;
 h=from:subject:message-id; bh=tcFg4McYJY05s8112UP1QqH4YtaxnjznSR6qwTUB2/Y=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkyHZUMjCz3Fu45eLp9jahGpW/nx5mCrLWxH6xOKM8K3
 K/Bxzevo5SFQYyLQVZMkSVk3Y17e+aaf0vbwPgIZg4rE9gQLk4BmIjWQUaGO8qbfUSdjt66bnpK
 YL9LYVfa7onrpE4U/wiILHS2zLmTxsgwI7jeP3vfGtubT/ddbL7E91d0bdm2jFeCbo8LZth+SLX
 gBgA=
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
X-SGantispam-id: 01dcdbe0cef59044224c57aa877bd49d
X-AntiAbuse: ID - 01dcdbe0cef59044224c57aa877bd49d
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xcA89-00000007I01-3Lhf-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com;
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
index f70b59add224..00862ba3b447 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -419,7 +419,7 @@ static int virtio_spi_restore(struct virtio_device *vdev)
 	return ret;
 }
 
-static struct virtio_device_id virtio_spi_id_table[] = {
+static const struct virtio_device_id virtio_spi_id_table[] = {
 	{ VIRTIO_ID_SPI, VIRTIO_DEV_ANY_ID },
 	{}
 };

-- 
2.56.1

