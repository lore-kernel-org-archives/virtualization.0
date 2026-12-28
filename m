Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452635;
	b=Xvv12zB36Eefz91K4fo/7YuE+1DeP11liXY8LbSQXOOFIDQpMgjjbXvTQtdVNG8blKX5
	 j6c/gDT5zbSL4SQ9KaYPtPN+DmUvjlpcOzLHOER6XFJBx/mzjVJnH2rdSkuBFPR+DAePd
	 rH7mJT2rS1jCTaBUBHigNttZ60I+GCjgMwTEGbsPIQqs640mLyykfJgRKhxDhaXXoF82Y
	 aagDczaw+jF3fvu5S37R/74AskQ60OPTOi8rkWb22biPrwy8Rgr5Y4EZwUXP1nOU0mOKO
	 ZLvRladCr9G3Gv9y2C/WDrQQj4PiMiJeZ3lxWu6n4/fhJUsHw7H2TnOABtqYEz0WwaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452635;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=F5YiuAEPylJyy70jTmTklwq0J8fven0Lk7xTQi5eQEo=;
	b=Hc+so/CfMmLWILr4SrdBWQ0k+BhyKN27EaWJBHANvY6JVlS3k+mPQuIQWBkLdkWnSIVw
	 kGxL9HxV8pFlWZF7fqfSJfQMiogwijvWTBgwUTyMaclK3T3872VbC0kDeKNLLx0JlB5aY
	 eOfxoX35MWlr3MGHZ7u6Dy9v5hMhNebNViba8oDyTpEI7OFLURst8GqqYoMfHuvaM9PZI
	 rYOY5rYg0DUr/lOxh8HDBTgN5ZCfLGcVoa8KW/XhfCPCJsXl7OSJYSUfxFcyrTppJ+Zj/
	 yfQ3mU3FbmZ8GS2koNtcW1ye8YFeuj6M5zkHXCwVLi0LP/PzwdXnXuV536vNW9aRaHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="flO/Q+BR";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4164606A683
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 10:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4164606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=flO/Q+BR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798452633;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=F5YiuAEPylJyy70jTmTklwq0J8fven0Lk7xTQi5eQEo=;
	b=flO/Q+BRC3Av4MqMyRLcckXncrX/wjPINYn4Z4g9izF+4waaEnZUmLQBOFw40SO+nXp0Uc
	i9p2nDXpGrkKMOiKc5Ietr/8VIHoBKDIm344l6QFSiegfYoXFwsi4WavkryorB61qUBJJF
	Ph5vLZPRZoYzAp1k6vaXIuAKUI/4V9k=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-244-5Bv6ZwAFOhKRaZiT1jNSjg-1; Mon, 28 Dec 2026 10:10:31 +0000
X-MC-Unique: 5Bv6ZwAFOhKRaZiT1jNSjg-1
X-Mimecast-MFC-AGG-ID: 5Bv6ZwAFOhKRaZiT1jNSjg_1798452630
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4eff4679169so2528369f8f.1
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 02:10:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798452630; x=1799057430;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F5YiuAEPylJyy70jTmTklwq0J8fven0Lk7xTQi5eQEo=;
        b=KQOkM39s/3j/oDpnbyIIztXJ02T8KdS1BXAsVkzlaIr7nBBJOVC5iGU9mXP0WXKkk1
         l5vcRLRfOGgU59Gn9HBYuVfsarRbhIVjsrjyDbG6Br1MADkCAmcP9Urc+P4b8ftjh/nj
         v34UxgtDEHe0KflF9AWFQQQCVSa7kYjbOGPbYz6aXNCSZnrmM7Qc+Kh1ZssrV4kWFiD/
         pdhIHB7cmAPD9NpPUz32hC/ScDQmpdbWOPXICBmmbI6CrLrhHt8xAx90fyvH2MpVQgoM
         ECiFh/xaEXQjmKHLB6jC6mNO3eqkMbYqWoV6ZHGiyDtMLID8YmttVV90KPrq5sg8VVHb
         b9KA==
X-Forwarded-Encrypted: i=1; AL+hErEKLn2aW8sO6bzECQ+Xv002tdkzeaG7NR+Zjzk3ChvLISq1+FgAIqy/ajNAUX/ZFd1JoCn0VE9vqifOZpDsUQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEh2LtnJBfptSSxvg2Z6Jt/pbIGotBu1+PWBriL/NfK8E+qk2D/
	gMr/pUmxK+1ZVihvQiKbpxAukalH+bkVQQt692uri0LqAa1Jedjd8F1G2uOCK7Q84bIUSibkbdp
	P2iebEKJxYQLdQSC71Srp7J5M5J1KUgoMPeI8vzyMDUkbmBi5mwsp+2imwJtXGuzdFNZa
X-Gm-Gg: AZFdTZe43C/fYr0ugB8uKxBjujvfZhVsSYHS8uqYHGKDH3FH88QNZf78pIElQ/KURKX
	LKLIN2vK5Fy5S9GvbEEoAAncjZGHERSc0x15F56Prc1DTN/Fr8UJ/aL1M/7kQ9e4wSsoH+x1Ky2
	VVkj1ONRaTCgtWC3lLLVYzcKemgRt+jJzPPUIdtATEocHET8MhyuGFn2qxIXIawc+YM3lJhAo6u
	YO/BLLCsdEu0KV7Tcvg8l96yymWto8tG8FyR4ls74GlH2KAYx8yS9yndm0mPnAs+Z28MJ5b6/hg
	X+P1kSBDZsejVrBY/m6SeTaczI9EDHTMjYj5KLB9jgaTfbcTBpQ7/AqvU1uv3REhT/qPZ89z1pj
	kttjDZ19JF6sgIOLR5m3sJOEcue6zjASqGZdRlkVUQyzv3XCFPE0+uQ==
X-Received: by 2002:a5d:5e81:0:b0:4f1:6d25:71c8 with SMTP id ffacd0b85a97d-4f16d2572femr2470002f8f.34.1798452630166;
        Mon, 28 Dec 2026 02:10:30 -0800 (PST)
X-Received: by 2002:a5d:5e81:0:b0:4f1:6d25:71c8 with SMTP id ffacd0b85a97d-4f16d2572femr2469958f8f.34.1798452629717;
        Mon, 28 Dec 2026 02:10:29 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm52161122f8f.27.2026.12.28.02.10.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:10:28 -0800 (PST)
Date: Mon, 28 Dec 2026 05:10:26 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Cc: jpb@kernel.org, joro@8bytes.org, will@kernel.org, robin.murphy@arm.com,
	eric.auger@redhat.com, virtualization@lists.linux.dev,
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH] iommu/virtio: bound the probe-property walk to the probe
 buffer
Message-ID: <20261228050958-mutt-send-email-mst@kernel.org>
References: <sashiko-outbox-163970@kernel.org>
 <20261008102653.1084996-1-yhlee@isslab.korea.ac.kr>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261008102653.1084996-1-yhlee@isslab.korea.ac.kr>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: QVyGSvMc19ZscWJZ7cf40fCkcQx7crhsdImzap66sIo_1798452630
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Oct 08, 2026 at 07:26:53PM +0900, Yehyeong Lee wrote:
> Thanks for the review.  Both points are the same concern: an unaligned property
> making mem->start and mem->end unaligned.
> 
> This is pre-existing.  viommu_add_resv_mem() already performed the le64_to_cpu()
> reads of mem->start and mem->end before this patch; the patch only adds the
> bounds check in the walk and moves the existing length check ahead of those
> reads, so it neither introduces nor widens the unaligned access.
> 
> And it does not fault on the architectures that build this driver.  VIRTIO_IOMMU
> depends on (ARM64 || X86) (drivers/iommu/Kconfig), and both select
> HAVE_EFFICIENT_UNALIGNED_ACCESS and read unaligned normal memory without
> trapping.  I tested this on x86-64: with the RESV_MEM property forced to an odd
> offset so mem->start and mem->end are misaligned, the values are read back
> correctly with no alignment fault, both with and without this patch (I have not
> run the same on arm64).  The 8-byte property alignment is a device-side
> requirement; the driver does not need to rely on it, since an unaligned property
> is still read correctly here.
> 
> If you would prefer the parser to be alignment-safe regardless, for instance for
> a UBSAN_ALIGNMENT build, I can convert the device-provided reads to
> get_unaligned_le64() as a follow-up.
> 
> Thanks,
> Yehyeong

Sure, pls go ahead.

-- 
MST
