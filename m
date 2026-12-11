Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797032067;
	b=f8mE5NgcOUl4L5qAWORTJ8drxaaOWQNr9O6hLzvcdqvCi/UvsY3OjbOatnNgKa53xWq5
	 hQr72hnBEz0MZ2wuJToghZhG4BKWcMsP3zpg/g8FJLwJp18YjPxtj8ovvUz5DOj0JYhGS
	 zTEpt9hs94V/rDXQ0Ndts4/YNHpKuxaosSUdPFnNqyflUjjsNpUE+eev00brqCBkYs3h/
	 HwBP0E7FxX8FTUZ/taKbP26n2FbkxfRbBxjDfmInYxth6zKaj3vgQBiwYnAxsbWdhWykm
	 7+d37EYENMMANqg6lYnLEuhHpj54wAU3Ipoi6dVwdrsNESIBa39tLJdVVqUScvLgjdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032067;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=f3bX2Zt4pcTNSx+s2o/WWaZ6ddvfjYfwuA5k61iWfuQ=;
	b=S0Rhl/RxY6dGlRzSOzFZ1PDDJtu/88oyVw+iEp0s78OIGRAJ8LWrpGiIIbM6g1lUerrU
	 cPUFti5eJ30ltsDDMVBIQDDAh5ViPzKcMZ+ZZZWLra8I+adZ2G6KEca7ijMzHh2BgFM5Q
	 uvFyHczqIISAVO05IpzY85PcRD2qNqRMzBmFagEFvc2DBgnJfdD8pZHLevGkIaFc3z2/Y
	 REAeYHB18A4Upjn31WpRX+k+Cn6tiRqI+7Cp507bTu1yMvYmv62UeLOxV00cvwiZjY6A1
	 F4VHNpgiqux/pRswucB/l3mVdkG8NzKfLvriADvX7ospYdoI8yNEGkgwfX63xMMFIUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=LTv7cMQ+;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=HxDTyAhx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.0
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8F5606A31A
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 23:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD8F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=LTv7cMQ+;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=HxDTyAhx
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1797032066;
	 b=K3yobSeJyavRmdww0qJfudWXzCXj3ajTQVLOmg2x7ldk5h645LIPeRaavKFdAPzqgU+U6uWTDQ
	  Q/xXDOiUL3resaXRt21EV75RUvsmEd3i6eBTgjS8FL4fprlJmiNbJBQ4c7tBWZFU5TBoSuHjiv
	  D1mhHn+a9csWms/WhmvMK08+AXPAYRzm5fAmp7zoEMe1A7obanUsBPh5GeJ4WPKIXAUdpF9kaQ
	  OOxaVEvAIFBpLFs5a6zBt7cwfbPreTR47TEp9byI/bYv8ZGAWgu8XNVBUFPocdGgcUoBawNJCa
	  PZr3lalgteEHvj0kDidK1KaEjz0pLoFwmpp1hmKwGKVf/w==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1797032066;
	bh=MfUtDtKqSuSenEI1qSv6MmgiGSFQBZbxn4y8fLL202g=;
	h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:
	  Subject:From:DKIM-Signature:DKIM-Signature;
	b=LWZasy1wf2Aonv+25r+EdPtUSlo7WIcrtnmqB4lfCDHwXa4+jx3Mrcjdkrznje0WCkJJO01OO3
	  dQ4bbUCVnG4M7OZDM4iFm0ERjz9Ht8ZpaGYHjRzg6MXCv6kOSJKX5L9M3I7qnqNqYVQuXR77x/
	  kQtkFa/+HFZoeg7ALOA0unbzKYZPuiDLfMzB4xbVVkFJuOH/xkzJPWsH+fSr1Hk2r0vfnL7SO7
	  3cw91DHmsWedQNy6Z0WTJLA2+njnWscxjQCS+83AZUWZ77RTwmFnMZ9rCpZrcahWbo4Mwijt9g
	  e67asxNX8/HE0Xv2YoFga4U/j1SYf7VWPpX/tpLf+hBO4w==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:List-Unsubscribe;
	bh=f3bX2Zt4pcTNSx+s2o/WWaZ6ddvfjYfwuA5k61iWfuQ=; b=LTv7cMQ+xGOlPrJiTlvxTn+/DY
	15acl+TMwXuEdZOwU/gLyR4ks3j/wieFyuiJkD2aK3Gq927SgYge5RSyittYJuJgjpqzJMbMJE3lJ
	Og4T5Kcu/WFjnJrSpFZJQH4Um2h9ewHHHsMJGdOFpYXtKPWR7MURSxeWFrHsgSIX+Xmk=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-h034.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA88-0000000FJwv-1qM0
	for virtualization@lists.linux.dev;
	Fri, 11 Dec 2026 23:34:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Date:Subject:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=f3bX2Zt4pcTNSx+s2o/WWaZ6ddvfjYfwuA5k61iWfuQ=; b=HxDTyAhxAjNxB+WAWssuzJ8jZd
	ghw+Nj9chuTtLU1SqX4IjDNY2fhj6Fn85BfRddsfwkI9jaD0IkNl1LBJhYFTJIEvghi6UkYATq4ry
	3qGKjuaqLZSY4Qff5PLEQ/iA1OnH3X/MeNn5tFUv/ls2JWkMeEEwssH2lTIEV61LnU5w=;
Received: from [79.28.115.6] (port=65129 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA84-000000001nt-0wrg;
	Fri, 11 Dec 2026 23:34:20 +0000
From: Francesco Valla <francesco@valla.it>
Subject: [PATCH v2 0/9] spi: virtio: cleanup and small reworks
Date: Sat, 12 Dec 2026 00:33:58 +0100
Message-Id: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3WNQQqDMBAAvxL27JYkNSqe/EfxEOO2bhGVJIYW8
 e9F22uPA8PMBoE8U4BabOApceB5glroTIAb7PQg5B5qAVrqQmlZYZdjWBgT+8gzupHstC5ojCn
 zUhtX2StkAhZPd36d3Vv75bB2T3LxiB3GwCHO/n2Okzq830OpP4+kUKLpSidt3hckqUl2HO2FI
 7T7vn8AczwKqssAAAA=
X-Change-ID: 20261208-b4-spi-virtio-cleanup-55574725c8a3
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2067; i=francesco@valla.it;
 h=from:subject:message-id; bh=MfUtDtKqSuSenEI1qSv6MmgiGSFQBZbxn4y8fLL202g=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkyHXnR3j7n3Y1cnuh2vdSZpJ6iF/sk4ea8zmvFXkcfK
 D53ep/YUcrCIMbFICumyBKy7sa9PXPNv6VtYHwEM4eVCWQIAxenAExkhjvD/8TM69M+dFw4fiXt
 lpWz0tsb85NNuzOk36REvzmoP22CWR3DP1vX//Knihd/qX75etHydzsSlliqs5yz7w2V43FWrma
 ewQIA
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
X-SGantispam-id: 6bf23d0f8467176be994f1f1ce9d47ec
X-AntiAbuse: ID - 6bf23d0f8467176be994f1f1ce9d47ec
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xcA88-0000000FJwv-1qM0-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

Hello,

the series contains scattered cleanups and small reworks for the
spi-virtio driver. Except for the error messages harmonization,
there should be no visible functional change from the outside, as it
focuses on removal of unnecessary or redundant parts, simple rework
and reordering.

The only thing that may seem off / strange is the addition of the
virtio_spi_translate_nbits() helper in patch 1, that replaces a simple
direct assignment with a switch case in a function; while it slightly
increases the execution time (we're talking mere instructions, not
seconds), I strongly believe in clear separation of namespaces and thus
decided to add it.

A couple of issues / open points emerged while working on this cleanup
(delay management and cs_change behavior), but they will be addressed
later.

Thank you!

Regards,
Francesco

[1] https://lore.kernel.org/linux-spi/20261211-spi-virtio-dma-fix-v1-1-37aa264e6a1c@valla.it/

Signed-off-by: Francesco Valla <francesco@valla.it>
---
Changes in v2:
- Rebased on spi/for-next (20261212) with conflicts fixed. 
- Added missing note on warn->err promotion in message for commit 8.
- Link to v1: https://lore.kernel.org/r/20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it

---
Francesco Valla (9):
      spi: virtio: rework transfer setup
      spi: virtio: mark virtio_device_id array as const
      spi: virtio: cleanup includes
      spi: virtio: drop redundant buffer pointers
      spi: virtio: convert to cread_le accessors
      spi: virtio: simplify transfer_one return path
      spi: virtio: use variable instead of type for sizeof()
      spi: virtio: harmonize freeze/restore error messages
      spi: virtio: rework private data management

 drivers/spi/spi-virtio.c | 165 +++++++++++++++++++++++------------------------
 1 file changed, 81 insertions(+), 84 deletions(-)
---
base-commit: 60ad7538b06b12d9deba6de8cd3b64e74d09f573
change-id: 20261208-b4-spi-virtio-cleanup-55574725c8a3

Best regards,
-- 
Francesco Valla <francesco@valla.it>

