Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797032071;
	b=qitkWZOUh+ibU1e4GaLrXHj2kWiCLGgvMrIoeKTg7Lm2BCusZYMA66YJpICBf698NLqn
	 tf8pCiumfX8B3bZIP9fVzoQ1GbSgE4Lf54jwANyMZWkOf6+DXbee8Wm9gj1a8CSAx1Ncm
	 63o1JWw3xrkdkZVZ/B/dvEEhDZSBjSVJ0sry2wfMyQSdBmMZizJ3v1l1Mf6XZzP8n5wqM
	 N6jOJY3WEpXDDBv7OZ/8sB0wTq3W0Zn47gIxErQ1Pn1AWOwdPHn1X1U8Xna17DeA4TGgB
	 K1Asd5TLc5XZEi6mQN5RdAYxFydG8/8WdkTtjfAsV3Ry/fWffrtHC0SwwhDk08TqwgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032071;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=9GB5mrQvOlJtT4REAaIAvjRW1saX4r4dB1iJKKe9vbg=;
	b=fv9msXtAh7KR/doiWJ4oxybeRkmPBXjocQ1Ylp50aMqr0TfAhI0bjRtqHfKnkOSpuPgR
	 facgCTRlr0mWU2fwJNocQDwZLrEAZyAGEhB9zxq2DDaLLyFwjVpA2e1noJRRhKUZ0TZaP
	 dsjTWJkXcgdZTEfnEjOVZm7ewNu6nCyvr3ZFNHpufzM8HxiyrGqFNBPLUiEJ1yZl8B5rK
	 LArdSZRCrUCb6p96m7gp0Zh8OUny5Ws1bQJOqW4c7caCIBn3xeFBwfIRMwL29TRDmaDiL
	 oOIx7V2Lmia1apudV6nAig4Iu77hMLyfUJYstkf7PKCn2jS/NiTvLB874Sm/c7MPxxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b="l/5g/4NH";
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=TKSAG0Wd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.13
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A930606A32E
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 23:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A930606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=l/5g/4NH;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=TKSAG0Wd
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797032071;
	 b=NqrKHp0CbjL4OqD2yKI4Xq3kxo7spVf6l946Uq/08rmVW37fSTW1lTf6Tfog+Qq4m3WsJSLPxJ
	  nejQMU37Za9iHxaxRxdFc64MDiDfWg9hv5pR+IK4G33EgoDMFnDICikUT0iIcWyCotQS2RRdd/
	  BBfJbJBJSpooApeDolYuZqPJTKrvEEbGI18mOdqlU1WFrmS/GEMoKm9Iw0WeSrcbTFh8Eimdm2
	  WiIg+bg/byVVy6Y6CtYwX37JJb38plK7Fq3aadS+f9igT4yCQ2aJDc5z/DUFrVq+DZrXwbbEVT
	  JBFdWt1+qqg4offwxFMGByvwZlOpjcvkC6/8tDaJvqNMFg==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797032071;
	bh=u3i1nC7qyMji1HtqgQJklCTJE1Whe994Kf2s5lr/Jx8=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=c7yOB+QD0zX2CgEVWTWUxrEcIz/D34bEicyAkWUlrrCgaPYgaPdvom9tDzaDkDGF0i1xIHvmpl
	  BFTHY+jQmAsad9Gef2VvrSGjLnI6k6Llcoox6Hk5ZdnWUQe1RM7EbqQTK31SjjqFlR9GW0RNIM
	  FM09eA/iw/KsanfefYXvMumTwlVKgJc+cYdV/WIfl0lNWHY8PiGD8OcJlVsbhQB1Bfo1L4i91K
	  /9h15KF27t3Rcdk/dwSrzFyhWyvum7OLJHQnCVsuit8h63wUyccJcSXdCeAiq4YlGdZuO2c3CO
	  tIfTPeBSpY4sZ8p2bQr8gF22UwJ46E68DPq96461Uxn0JQ==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=9GB5mrQvOlJtT4REAaIAvjRW1saX4r4dB1iJKKe9vbg=; b=l/5g/4NHxpR5h8rjJon37BHrmV
	8QbJVr0wv1FC/tpJVNUzAk/GOzvoEeXdAa/KT83wDcLHTATsKvSCF8VIJEHEnB2Mi13/lVyCcF5fG
	2ksQwTvANbwIgs+0oX/trNBnYKk0rLe1H8YvMw+u3Y5TJodKYd8tglaRfxkzB/Rb/2nk=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA8D-00000007I2I-0hBP
	for virtualization@lists.linux.dev;
	Fri, 11 Dec 2026 23:34:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=9GB5mrQvOlJtT4REAaIAvjRW1saX4r4dB1iJKKe9vbg=; b=TKSAG0Wd5BY6BpKPLbd/Eq6yKo
	mT4EdxOU+TwxIIL3+1wIcrGUdtnrxua8vh9rIElG20f7nIe2f5rD2i8UjvON0ftKCzGL/sQ++dEyy
	RUpdz3mRWAkJDrkxWcCLWTtf75A2RjbKqqzLmvw0cMvS9MBizj3+VCABniKracIUvdQ8=;
Received: from [79.28.115.6] (port=65129 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA89-000000001nt-1LtN;
	Fri, 11 Dec 2026 23:34:25 +0000
From: Francesco Valla <francesco@valla.it>
Date: Sat, 12 Dec 2026 00:34:05 +0100
Subject: [PATCH v2 7/9] spi: virtio: use variable instead of type for
 sizeof()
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
Message-Id: <20261212-b4-spi-virtio-cleanup-v2-7-4c0cf8ad5a94@valla.it>
References: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
In-Reply-To: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=830; i=francesco@valla.it;
 h=from:subject:message-id; bh=u3i1nC7qyMji1HtqgQJklCTJE1Whe994Kf2s5lr/Jx8=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkyHdXiOasilHfymtb63e81k9p9XoHfbkaemvmLar0fm
 zS5enw7SlkYxLgYZMUUWULW3bi3Z675t7QNjI9g5rAygQxh4OIUgIkEXGVkmNKrXMbY8bjAdJPR
 tNUV399UtzeqcbfOdchZufW5opT7Cob/mdJ9i9ien9u87NAtj5CzEYx76/IClRdtjNpgXb/i49I
 5jAA=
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
X-SGantispam-id: 1c5415fdf7e83c1acfffa404a06293d9
X-AntiAbuse: ID - 1c5415fdf7e83c1acfffa404a06293d9
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xcA8D-00000007I2I-0hBP-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

Use the variable itself instead of its type as argument of sizeof(),
just like it's done for the only other sg_init_one() invocation that
uses a sizeof() as argument.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index a41ba66cdd4a..d2d8681a61a0 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -233,8 +233,7 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 		incnt++;
 	}
 
-	sg_init_one(&sg_in_result, &spi_req->result,
-		    sizeof(struct spi_transfer_result));
+	sg_init_one(&sg_in_result, &spi_req->result, sizeof(spi_req->result));
 	sgs[outcnt + incnt] = &sg_in_result;
 	incnt++;
 

-- 
2.56.1

