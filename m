Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024027;
	b=TAH+7XZeGNYEiVX8zuppmLyVvbdlNgbsISy7S2vXH9NwVw7HAMnWjQfNtDKUG81OIUiu
	 WWs9Q1m6skv/OhD3PO1XXIq+zM68CikATxyBe6yA5dF3RKONDOz7E84Rxq9jSWvFcLMKy
	 7puhUbn5RUTPFc4DL4cRrdEVQOESTsQmYCRy4u8p/DJErdYYlmyoxBrlAonZv6nzQM8fh
	 GvzA6MPakXufuLiCMDml5gtw82LA1EQyVoU2eKtp9qK6PPYZCIAV/iJ2jQ4XVrPSEU6UP
	 Ajjio0RZ2t+OhvLm/vAWa1yO9IJ7BDv0RsOWy+/W9yXGIjRuK78Cs/qoAmp134D1eZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024027;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=pBqbnqWckOB5aL55/KnCQHeAtCpBcmmKQPXUKHtZhm0=;
	b=w9Z9NAUDw16vQXsNn77pq0Wfog/V+LPBV/EuQ3P1qwaVfmZFyg+jHDwwN6e9eB9on+n8
	 /3TcrssIkozSXd6DtfJWE1PdlcLtzs/a1zJ+/KueyEjs8Ji0Hv7RAXD/7yOKWQz/2Et7L
	 z+QdJfDEzWRTgPCd2inZ/kc5LngiaH/73NXyyX4CJDrZHlYMC6y3/7a3uCp7xbDa2WZyt
	 7sgM+HbxBkZcgUoN4X08LOqJe9gLq25oPv6DcB2mm6tdVBniB/FKgSScDEYqQgVwV+cyi
	 TYD6xSZ9tyqz8PzaP9v9ylGvTaA7Q0gdt5DMk+3tisLDf9zqtXiwRF0KgWgoRc9yNjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b="X3e/sQhd";
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=JYl76271;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.13
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A21A0606A31A
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 21:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A21A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=X3e/sQhd;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=JYl76271
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797024026;
	 b=YSCTIXSJviIGFcaDkdJ9WTJYsD2qmqU41gH0UvENaK8C/wo2SJ2UNRNKPeY2Sn7Ycb7U34On7X
	  4EONALW2j4wO0UGg+q8rlZOAB9sVBHLAzOqgfvGQ8HuqsLtWnlLlNDUQQJ/HwvpoxhmKKZYYet
	  PfzoeDRi++2VUN1Jak1uVEUiybRtNNbWUWYyX+0m6Zb0heosc9upkeOPVGEeP5GvxoYA+6OIfn
	  AXhDF0uH3Q1JfS3PSkN6nvk2oV6v1Wjf2gu2hioS/JR6sD6GhL4iMbscXtyEzQbdohB6agKjbK
	  efPrwYnBPWS1d70PMdOb4JTtHEx7NRgtWmSUCpxMPpg59Q==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com; s=arckey; t=1797024026;
	bh=7MhImJLUhiRtPr4mDz9bPtOeZZgD5/1+78n51oT3ud4=;
	h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:
	  Subject:From:DKIM-Signature:DKIM-Signature;
	b=OVFWuJg7d8GOVAvr0lySSnk9G6t6KPxeC6sK49uru6cJsmvs36W3XcSS2MzMvCFiVGUwqQgJIl
	  WAngwjPfOHNm3pFPC29gZZ9kvnLE6RPzTYR04RuHw8EsggP8fuwb275DS6duAJ5O8edTha7rG0
	  yDtQqEQy+8yvqLd0C/AGHYBPiow4//kPOgRGhM69rK41vmeORwapn7fKd93dB6vsdWttnu3Ypk
	  t0t9e1bAk9QoB86S0YLLidFMaTRoDbG6/BX5wu8xIa01qlemhKzK4SpCMhKLvRidiQg0O7pdeH
	  b1KjovgPTfylg/v0aaO9CvbhG0mNttum6I89gA6EFNAgnA==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:List-Unsubscribe;
	bh=pBqbnqWckOB5aL55/KnCQHeAtCpBcmmKQPXUKHtZhm0=; b=X3e/sQhduXL66RqxE0ZSawjChN
	20Xp3gmJoeM654JZFfI7C9TjyijhCpSV/JQdwBFu8WCEMHsQjWQe2elO1vZ2nhJnU9bfLfvtOLSJt
	tuPW8XgoA+T83ql+1WJRfcSWeBxGM2Suo2TvnsVVu47jhIGQ/pPaYzCdBF8uZUefuCfY=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82M-00000005qxc-3oc6
	for virtualization@lists.linux.dev;
	Fri, 11 Dec 2026 21:20:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Date:Subject:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=pBqbnqWckOB5aL55/KnCQHeAtCpBcmmKQPXUKHtZhm0=; b=JYl7627165TBNsYAoXIkiQ5Jbw
	HhEJsa7djnB1PmPLvuSuC35bNbl9Cye/7+MZaM1GReoceOJ0rlJW09InSaNqTIA9DisBHK942v6nz
	OTt0Hc7pWYE9cIx/jVIVINSys/OhmZbBQQpf+N3H90Km1WWqtwALxJG9VJdQ263ktKsU=;
Received: from [79.28.115.6] (port=62438 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xc82I-00000000AG6-1OaG;
	Fri, 11 Dec 2026 21:20:14 +0000
From: Francesco Valla <francesco@valla.it>
Subject: [PATCH 0/9] spi: virtio: cleanup and small reworks
Date: Fri, 11 Dec 2026 22:19:55 +0100
Message-Id: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQqDMBAF0KuEv3ZAU1MlVykuYjq2U0oMGZWCe
 PfSunybt0O5CCu82VF4E5U5wZumMojPkB5Mcoc3sLW9NrbuaWxJs9AmZZGZ4ptDWjM557q2sy7
 24YLKIBee5PN/b8NpXccXx+WX4Ti+hSHyYnkAAAA=
X-Change-ID: 20261208-b4-spi-virtio-cleanup-55574725c8a3
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1957; i=francesco@valla.it;
 h=from:subject:message-id; bh=7MhImJLUhiRtPr4mDz9bPtOeZZgD5/1+78n51oT3ud4=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkymWwvft61sYkKMfn1N7Hr1JuA+9aG6Q7lR24kXZzNu
 VfnsMejjlIWBjEuBlkxRZaQdTfu7Zlr/i1tA+MjmDmsTCBDGLg4BWAiNX2MDPOdL/U8XcDwMeGq
 U98TP77317NqepmEC7asL2yXujy37iTD/1yekmh1Q8tna1VrbFT+tLo5LFBQ++oRn7FUqDRWbvU
 SZgA=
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
X-SGantispam-id: b19f0f4bb6716d91aad3ada8dca0a08c
X-AntiAbuse: ID - b19f0f4bb6716d91aad3ada8dca0a08c
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xc82M-00000005qxc-3oc6-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-4zq2.prod.antispam.mailspamprotection.com;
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

Note that this does not apply cleanly on top of [1], which I sent
earlier today; in case that one gets applied first I'll rebase this one.

Thank you!

Regards,
Francesco

[1] https://lore.kernel.org/linux-spi/20261211-spi-virtio-dma-fix-v1-1-37aa264e6a1c@valla.it/

Signed-off-by: Francesco Valla <francesco@valla.it>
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

 drivers/spi/spi-virtio.c | 166 +++++++++++++++++++++++------------------------
 1 file changed, 82 insertions(+), 84 deletions(-)
---
base-commit: 10eb184050eeae1661a69eb59b8094633d1a9e94
change-id: 20261208-b4-spi-virtio-cleanup-55574725c8a3

Best regards,
-- 
Francesco Valla <francesco@valla.it>

