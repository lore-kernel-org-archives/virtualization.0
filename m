Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864525;
	b=GUdTQZKbqpm/9YRS9ZytrAp0/8acxCXI+/G3ZjofwMI4h3zj74DxPuDeMNCnb0FuLXr9
	 J85PUaEZ+S2IjnpSCcShVf/QTQzY5AIbs5eHu0ApwEcGovN0PYodGYfDm8sLeOdbBTDgE
	 OINPgUbHTxYsXs4/HTrE5kfIuANb9foEhE0UbPnOWQDgsCt4467B324U3WeQTQQDOttBM
	 iEynsFivLDrbwLiAETSi5MzOwStsEeF27Z3KeWMg2udwngRlIhfkJpN4nFXEuqDQSe+Uu
	 5NpIET6R5MklLCBUp+6PrGjOQUq2mRE7bqwTM0RLVSXdZVd8EwdEXy720tlF8prLMzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=kGZAeiOQJ56NcpmQVLU/o0wobWdXPafsL8NgV3yrFlc=;
	b=Xb6nvB1Q11S6Uo66I8rR1/nmTkxV0Y9zDA2xvI53X7lNEcHJ7F3elRIVArndJf0euFgm
	 bvLD48jUEuJXxcTxpekfIDjEqpVcjbsdAlux/zgePIGdxIDZgMLoQxGTbSjc7vCx0xRN3
	 olImrXDcYf4yRAzoBWJHhX8uY525oxId2mKGZT1iyZQ1WPuTwujCVY7E0gLd9UVDnUq7U
	 h8+PoR8M+whb8Hqe24NqFmrOuZebs8kalJ2YqTuQnJl+h5DHPxjsTQfpUS60J3iznklq1
	 tq33Oadb4ccX80FIz3ULP8dTg2VHVSO5LT6V0bHUVFi7R4TEu1weBqwZvDTC+BiBHFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Z0D0GaOf;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13565606A68B
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 14:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13565606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Z0D0GaOf
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso37429475e9.0
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 06:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864523; x=1798469323; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kGZAeiOQJ56NcpmQVLU/o0wobWdXPafsL8NgV3yrFlc=;
        b=Z0D0GaOfYAPFqqWIq7/uZ1KYVCPlUls4FMZPhBW6fnZlOHINmGeebuTkfF4WyiSFxN
         4RqaBr23/MNZ2M2JUJV0IP9y5SEJ9VZdjoxrlbp2AZrWOxqow3p4FMxC86XAmK6PBn07
         /cNiSdzHXynY+Duzh697zfUrHhjn1ReEkwtqo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864523; x=1798469323;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kGZAeiOQJ56NcpmQVLU/o0wobWdXPafsL8NgV3yrFlc=;
        b=IzcVbdH6SqASG4kmWTal+GTdiOCL6XJtSAhschX//k7+MHxfYefcteoMuN6U10ac8A
         DQ/+lJnm7LYRRzxnIPwDDq57N6kPdVReDULff3MBUfKAW+z+eIVPtn2/k08NFBUHgT/4
         tf8GHoGeMKSvSAKGTtUI+bWG7dxaKkurgWNn6oklfh0snxBKGGozJzkKvH03wUXr200x
         2Kwgg7JkxGC6XXyMrq9jrA5pysG5ZSePMKjdAj1y8eNHfmfHb9+n++sAPTI5crnMOYQ3
         nyK3g1UUr5sGlDZmNlqzm/tOLGkqZdw3VPq21w0k/dT+zLrtQ541Nqb1BbQQchhGSiq/
         Yj5A==
X-Gm-Message-State: AB4q+uG0P0Fqo5fpSDvUqwujfSN2xa0RHL0i8PFN/RxPOv00cZ+XJ/se
	ARQUaTqokjN2Rl6SS/ALGzM9YAfGrpUBdCiSBBDvh0pv3KCRkkYcrvZln06WOSoRca4=
X-Gm-Gg: AZFdTZc3IlTDTcv9uvAbd9PsVaW11ABbguigLzr6uka067L/4ibLRUXtA6qt6esTA/N
	eXmdSWE+reUS0JUmVFERfCD32Pv/T5F1lb/VbEH66lJG0v3X//kS84KCOJw50EtXFxYkrvCxb/b
	ryUJPB/w3ilX2qOyiljgYx0NClulQic1Zo0WdZ6fOyh6gGWSRI2qeuY0cDM7v/SCpGcodMYgOO2
	SaYuyGntybGHtlgORdbk8KjvLSd3XeYe97UqCiiJ3khZsrD9lEmhfdjXqpz75U6oLmKD6LgRAcs
	vdixp4XcoqNsdCPv2G4VxGm9+IajS+FmIIsTgR+JR4Q3lGqTe0IYGhWVVs7iB7SskFIn7OYruYP
	MJdg4P47MmwF8XYN1WsRVM9rvZo2GPTBVGoWj9c7eUFADUFF3QBrPPGRrJ1GB0/GimIeenFdHii
	J1UrLCZuZeaxfp7dI9sGGZs9b6kK4zxqJJT3MzW5jt0208tJS/PY00xw1Kc9Hf/KtK6XnWjKmnx
	ps0MHlYgC7ahZ/2fOP2nsXoRQCWlpP6p9f0JWtBKYqxnGacf4Mmt9baVBiRGVNKlsQPWCH47wS3
	uC6wcvMzxYg5OKgk+F4QCS1N/JT+HzX6MXn6+7/loHQTIlSKlbV6+m35noYvIegpgYM4RroabFW
	qWidiB1pbxfc0PkbhPSfCc0FXiMGHCaGsB34QuM4pH4T1/xJ+MgN0RJ+ff+z3MBjCQ1y+VMg0mS
	scJW4FCsWDrfMLH7tM9RBbCapijssIsL3lazxITEuIrfdiki/QG6t6kQwZyidG/6skU8NanhJhQ
	aXXMSGG5A==
X-Received: by 2002:a05:600c:64c6:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bdb2545b3fmr111245845e9.6.1797864523396;
        Mon, 21 Dec 2026 06:48:43 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm62805235e9.13.2026.12.21.06.48.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:48:42 -0800 (PST)
Date: Mon, 21 Dec 2026 14:48:40 +0000
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>,
	Eugenio Perez <eperezma@redhat.com>
Subject: Re: [PATCH] virtiofs: don't allocate with __GFP_NOFAIL when reclaim
 sends a FORGET
Message-ID: <ayk8SKwOcO-WvZNK@chrisdown.name>
References: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
 <sashiko-outbox-272687@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-272687@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

sashiko-bot@kernel.org writes:
>[Severity: High]
>Can this unbounded GFP_NOFS | __GFP_NOFAIL loop deadlock the guest under
>OOM?

This isn't really new, without the patch it's made with the same flags by
whoever evicts the inode, which may well be kswapd.

The loop being unbounded is a fair point though, and Li Wang raised that as
well. In v2 the worker will allocate one request at a time as it sends
them, so it stops when the virtqueue is full.

>[Severity: Medium]
>Should deferred_forgets be converted lazily instead of all upfront before
>checking fsvq->connected or draining queued_reqs?

Yes, this is what Li Wang pointed out too. I'll fix that in v2.

>[Severity: Low]
>Could the forget allocations here and in virtio_fs_hiprio_dispatch_work()
>use scoped memalloc_nofs_save()/memalloc_nofs_restore() with GFP_KERNEL
>instead of passing GFP_NOFS directly?

This allocation already passes GFP_NOFS directly, and since the patch is
meant for stable I'd rather it only took __GFP_NOFAIL away.
