Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553589;
	b=ulW6raIS3dizUVuZxK4JkW6IIZYWsdENwoAaiQn4wk5UxOzTHZ6mBZt01tmEFPMuMtke
	 NPoHVBs9wHYwCy4us8vm+zkElxnIDsR5Rq+tKQiqauwVmFNPHHohvGKK4pbno+4NoWXHo
	 pJLKgRjlBWZvf1pf6oaQ+R/M2QIvHIksZL1nSl2ING8oWNvD5LzBEz74GOTwCelyzJRML
	 ZKwwbubz8yiDeJbEWpLlOCSk1vPn7sgyyW28o4d6C0qqczvraKnZqd1/NGRAkmjJnJcri
	 RScLT1Gg4sm+8D51KtLOH7w/7/xJC9UGOdU+S3dVKypU1/HcfRHnaZcmGNE5Jp3Y2ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zYWyiSvCHcqE5FLcZJmCfaplNM+vTXIU3r1YBst8t3w=;
	b=O9MSNuwzqWMzLCKqsXxeGNuhhtTLQw/lprgIq9cHDPa7dNaofMrYccW8oOUPslJF5Sxa
	 RC2rsM5vHbKP2irtd5cl844VfyxoVPP7dJfQdT4lgNMbwVBlTB2gP3E+UQLzimsDhB+jN
	 yHvQJguPwoNaDmFmU9Z6IFh9tvjhu0vLPYHKdspSRXEBz6dBa7j9nl/C/v2Vxitr+Rgau
	 iRFQ9RE0PSbYkEl6Ps9tbqk503eoonYsKDwREZoIwVqfs7ytiwiufkIZ2wP4PuV6XmIY2
	 a2uZyWIjPEXirKfmpxbIQ/r3naX3R6iV5hvDhHJygq5CpUuZOZvfuuCTNXLj7HHudlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=JTvhZYCJ;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6928606A323
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 00:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6928606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=JTvhZYCJ
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38699cf08dfso1992216eec.1
        for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797553588; x=1798158388; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zYWyiSvCHcqE5FLcZJmCfaplNM+vTXIU3r1YBst8t3w=;
        b=JTvhZYCJ2S2vzuoSYJR4FfAZ4QmdGJXaAKqFycp7vT3Q+uB5EnXIup8/5dXgMaEj3a
         rUbPD+838XwadhHbae4a3FFQh6dO73wfp4GIPg753VYwrrYRMsvAsxtwGujmH8OM0YlL
         iC5tt9YySJmbulI4xPWNnrDgTifBsCimq4FCEapx9+Y4lEw/bquqUZk+mT0aI1c0c/u8
         vOxHjoJwi2KIc4XxXMF8Ru+yb2d4ClQSdKnXMCevu/daJgV5ndDmfWqK71BxrUqeCBBX
         KdBSoTfKAAZNXYIHd0LOzN4CICyPTprl7HOPXEA+TBT80QNTAqiNByvyD2JOcXVpXhRN
         iC4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553588; x=1798158388;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zYWyiSvCHcqE5FLcZJmCfaplNM+vTXIU3r1YBst8t3w=;
        b=BbeO1mAiBojvm4nc1FbpRZTy7wPSpsQJL3hLqf1wfkAJi3+ZoJpk2k22TXyc3QxlNs
         30L3vIesqK8sF19DKm3yv0l4KcinmefRfl8/ThuANP5s7M/b69xqwNY1zeSIfW6lFTUP
         Sd1/mA4XLr5iBD4Fu8wg66/HFcTBfdpt/BymV5Gd4JJc5EX/zUlMqdkvRch9J+6dvvZX
         PWF/KR5QnTHaGDpfpOiLTxPvhL0WReCssSt/C8HN4nD0bWbfRmzqbJ/REFZNXHt4RN2X
         0GCKS3o6S3o6HLXo7GMOSZGLQ5ZeYITZWMF4MRMI9TPcOtonsJGZqnelo/dnJQeZWeO7
         /i+w==
X-Forwarded-Encrypted: i=1; AL+hErHrcuFfqPZXvKIFIVW7XUjO4uu7y4x40MEDZnPFbwYv2hjLe5ME6e/bfRjs/Gzz/vDBW/COzjQzTEBWRjNHXA==@lists.linux.dev
X-Gm-Message-State: AB4q+uG+d5Gh9rN8LHh3L8nP85QYRR6VzzPpZJM6F3bDr4Qq+HONU4v5
	GW1MEBsPN5LsUIYK/Bpd5Y6gbpG56FwiynjU1QFefIfS46V+WdgqoPQIhqJSItNb/8fl
X-Gm-Gg: AZFdTZcb6OONiaD0NkO9odrQRtC05nFRG8MvatbzZLbQiy1CGWRxCu6KxUnp7bQXGyT
	uCoTUuMOFzUckaldZJKpl/i5zzU2OndqJFh7zS/Ty6UTE+Ffth8nvy1RMH8Kppw7V22Kki3c7uU
	tiyQq4aR1a2MIia9ighm5b4WPcpJbj7O9FH3Ld09OzjkWzeYXm7VvG+mpvE8XIsCy+LYXGxjEc3
	2N9NjHReVyhoe4OgYKMeVuSofD01KLOtirnmNgeBoBWxo3Pb7Zqqc8tKycEbFOqm2p4PcPzruHS
	1XEdTmuQTZ2dj5wUlyU0wFblK4hpJPKOT6e+997vS7M38TkgkixaBlRBq8cbvr6HKuv9JqLPrx2
	zc93rXiOFsserTrNzWi6cGfBXMX4w4XVrMFT4M01Jpe6HK2u65dF8prT57IS0MZFaRrk4uDLRKA
	9cYYHCDN9EZ1z/Qj7ENvp8hvJGh1CpTmJvqj1Lk0ooKuGSlgtuMvVmO7ELg84ZA3kIxeZaPHlyH
	dx6sWODDuYckzytAfX/q2mZOjloeMCX5Y5Y2cNB63QDHXDfMWzCl6/Cj43kDyUZPfdILFM9TYkg
	ws4kI/c9OTacXuQICyWmBdZ1MiB25EHkWSnYwTNnguSYSCJ9CQkg6Li+epTxJRgvr3Yd8R+b9QB
	4nW7LcXybeL6NeeGmMsjQhXnR6Ry2xOTLupVXR0fB4cMLd2FByMuA+GkT9NQE4NnTa4piCyD+iS
	f/2xjUp1tPVedesXhhlARwTjIm3uhei77l
X-Received: by 2002:a05:7300:8b15:b0:387:51ce:d2df with SMTP id 5a478bee46e88-38a72633ca9mr4188847eec.26.1797553587864;
        Thu, 17 Dec 2026 16:26:27 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm22515815eec.28.2026.12.17.16.26.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:26:27 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: bobbyeshleman@meta.com
Cc: sgarzare@redhat.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 arseny.krasnov@kaspersky.com, yudai@ikotaslabs.com, satoki@ikotaslabs.com,
 leonardi@redhat.com, niuxuewei.nxw@antgroup.com
Subject: Re: [PATCH net v3 3/3] vsock/test: add test for SOCK_STREAM queues
 over INT_MAX
Date: Fri, 18 Dec 2026 09:26:21 +0900
Message-ID: <179755358177.2566576.3943961112439505646@ikotaslabs.com>
In-Reply-To: <ayRg1M/xW2G4hxuU@devvm29614.prn0.facebook.com>
References: <20261217001330.2669971-1-ryosuke@ikotaslabs.com>
 <20261217001330.2669971-4-ryosuke@ikotaslabs.com>
 <ayRg1M/xW2G4hxuU@devvm29614.prn0.facebook.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

> After seeing it, I agree with your original suggestion to
> just skip by default, that way we can leave out the memory_available() /
> cgroup helpers?

Agreed. Making the test opt-in lets us drop those helpers.

Thanks,
Ryosuke
