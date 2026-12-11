Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024029;
	b=2mP+1E0ctuddQVopuNZo8DUDjd7KB9st5BE6+onyaQVCps8X2gJhQ4sgSH14m3hA2tcK
	 CrrfLmBn5Past1Xo3mcNRmvgXUsFX3RKt8FR7KxL0U5rsrtI2OxYZELo/MIOqQ4rqzeNo
	 rFfMl4xdMX6Wdlx9qVr3QuxxovAVNFxdRgdO+3cc7BoEjFy3hERWVGnECsfJLXMj9kDQ9
	 qx3o9bxbQJ8ct1g4vWAtJa7cKYRl629Y4UBAdnZXIrPnLgDccxps84UzMvdL9/rCu/BbZ
	 H8ElK1jRoGfyUlv3h7qyeemgP4eDGX604qJdMWkRrWO6W/elMXQtg4fgh9Hm2blRR1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024029;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=vzvoaa0Svdf01uJloTg9iIwTgcCCrE9TsjfMouIMxxs=;
	b=g6G3W9DDk75jvZ+on7AYFgbeopWfPAEB4UADdxnKZ6ktMMHj/lj+R+pJqkm0TvxlJg16
	 SSWs0WxEWgzUyQPDT1MigeRM+mifTk0iTFUzYvRD93N8wnqnyIpinxr0Jub3a4ltoB5uH
	 TSzqTExssoL8ViOjQA19cV6AJgCU5KfOBMwKQSpkmKPz4bk9Cmmr72W8ZREzJG3YRy/fx
	 Up05hXn4CvjQVSYsFcrkZvXQ3MjIn43FNIou+hSB+wIuJ+mtoBcq8S/ZOalak3GXkT3Em
	 03Zx6neJ8SkMFukmmntKivAGzX/H8j6walVNh/1dzlpXD2o9FY90OWnB4ArrQ10SFVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=dPAMFPoU;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=cAS8r5oV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.11
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF564606A33F
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 21:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF564606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=dPAMFPoU;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=cAS8r5oV
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797024028;
	 b=QNx4Wet6Ff7RyffohFl/k8wGMcD4zrDFPrXCA6Q31MWPnPX/wgHFBDbpHvwyh4Xva/hoayAtob
	  4fMPce9Hh+VpfuS4P8zhAtZbOinNCtcV9K2V/2rmH+Iyxy9X81BR9ZsulKaQm9vw+Y+phVBQMK
	  P0gCtNN0X1HJ0Qz1amxXhaX0UCeo40fOxWRqsFBtVajyzIfZGPSFGzFdgb59+9rGhSuTmNJOuk
	  mOOcVYGKXL5cB8IEWK27TzN4MH7yZl5N1B8pAJXOzSx8vvqEHbyOjK+bkeygPwK1WsjLuInrHB
	  VYSF7SE5i+3c4/PIPiJ8qw+d7dL40NSyzhvED0q+IKdsnQ==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797024028;
	bh=zgBlGruIm786oa53dSflaaBjEvqtOQrb7FJWObm8aqY=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=DC0K4oBcjazfklpRTJnDQx2hEsEK/xw5xUhGKbasvhfnAARcMwbaVHdy3T1xgGYHDm6ap0H2aV
	  FLxgxEBR5Vq1necUD5mxCn/w11MnyRs6g1DWbzSMammFgcIkjqxNAqLXm4yHxaW3LIOv4GXtpV
	  wgb/bkdNRXLE0X/9KkV4f0Pgz3lS5K1SSWNgCecIdpHpATAvYd/SeNSsHl1pTZyXKK3k0GWb0Z
	  SiJ+jlnV4ls2LVchARt00pc2mcoQVOS8ZjA+m8ZSR3BruTZOXPnnr2siktm0feHJ8YnaqFus4A
	  JtSC+gP+08Ed95Vdb/HUJhHkBPiDwa6QTUrnJ3mkqvnaDg==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=vzvoaa0Svdf01uJloTg9iIwTgcCCrE9TsjfMouIMxxs=; b=dPAMFPoUUShkuTWRz47klw2Fr+
	FqyXbvft6x54nN+z/LV9wE0UUW3om9czmtBrWC3976CjfPfpUMxVhyGcpLMtcSLuB0HuV6TRNah7u
	VmtBWvJwQTaZL+egyPh8MX8e+yDicJYDOtr91UtFT+/E4kd6VcR2ktAWfdpWYbJZBKQ8=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82P-00000005qyt-00e9
	for virtualization@lists.linux.dev;
	Fri, 11 Dec 2026 21:20:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=vzvoaa0Svdf01uJloTg9iIwTgcCCrE9TsjfMouIMxxs=; b=cAS8r5oVEhEu4030P3bfAavZai
	ZPF6LtBW5BQc2iCGbnMDqt9FeXeZZR55Vy7SHKHOmXQZ7Tudjy6dVKJ6sYJ6eXypFUAgeShHWqhIT
	lmuFDt32mTRyy8NVi+Ron2dn3QGgiEkq5ywXnNSKHXQE794cbkn/swYHFt6JfpeF2PYg=;
Received: from [79.28.115.6] (port=62438 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82K-00000000AG6-3d7N;
	Fri, 11 Dec 2026 21:20:16 +0000
From: Francesco Valla <francesco@valla.it>
Date: Fri, 11 Dec 2026 22:20:02 +0100
Subject: [PATCH 7/9] spi: virtio: use variable instead of type for sizeof()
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
Message-Id: <20261211-b4-spi-virtio-cleanup-v1-7-5b7c0a4d6e0e@valla.it>
References: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
In-Reply-To: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=830; i=francesco@valla.it;
 h=from:subject:message-id; bh=zgBlGruIm786oa53dSflaaBjEvqtOQrb7FJWObm8aqY=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkymbz2H9/G3eFLPlqy7ononkpxM3tWxuk3rpt3+4dM4
 4zoTtzUUcrCIMbFICumyBKy7sa9PXPNv6VtYHwEM4eVCWQIAxenAEzkbADD/4grItLiJ37N5pqg
 t7XN2utOgihHV84CrdyP56u0nsQ9C2BkaHb7XJB31uWMyTw79z3LsxbZL1XsXR9ht++oR5P9rKu
 lnAA=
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
X-SGantispam-id: 80415a42070ba404b12db0990012c4c9
X-AntiAbuse: ID - 80415a42070ba404b12db0990012c4c9
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xc82P-00000005qyt-00e9-feedback@antispam.mailspamprotection.com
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
index de27f62c9027..b5b8ac3fa6bd 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -230,8 +230,7 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 		incnt++;
 	}
 
-	sg_init_one(&sg_in_result, &spi_req->result,
-		    sizeof(struct spi_transfer_result));
+	sg_init_one(&sg_in_result, &spi_req->result, sizeof(spi_req->result));
 	sgs[outcnt + incnt] = &sg_in_result;
 	incnt++;
 

-- 
2.56.1

