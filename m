Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882181;
	b=CsdwcYTdvM/mZ1HNFOYlvBe7fcCGWKmtN+lXY34wjwy2SftueVNHC/spQQBvNqmu1fL/
	 7xjf7PiT108aLJv9TIwGAQYOifUeQ4WVryrNGQROOUMUKCAlgs47cmH6S7uc/xMp1j07M
	 bsZ1aTbxwfqfEk+AjNekBUE5pm2ErxzrX0Jx4bSP8YytUwaj+abtEiqy2nUiuPlijLccm
	 Lh9WWFOMCFfqUlcMGUlpBWOxu3JYjiYw+KCSXFdRCY5LJvFl1IgzwZi3FLC3oRm0iHrFV
	 kGj1qFVFqyr4BRMSu1N9Eku0OVlNdekD7b0RAdHNHEKh95KYhivk3syMvbfUdJNOhEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=sgfWS+tWsMj7/YZJe8ysFZifO6IUqmbF10/EvwEiiMk=;
	b=V/oa3Uo4anR2bMbDNV9Ew0g72ljEkV6x54pbdlsicprPPT/VyfrDOl0bPGrkOxg4Ral2
	 x9+gGJBeIASLGQGNeRV7FGFNkkxiFsWKxng0z5x5qrcot4RONSwSU+NJ5V1yc86m5qeta
	 QpILRtu8nVLchOGC2t9YBrOAtXwniqJYnuSsp7oAUSiYLcfkkYklAjUhHZk/eIkqgs4a6
	 H+bdlmgHX6DrzrapqdgO2j4bxZ6Vzkh0JjlYTuh2V4i5qKFRWTza+I6fgLm+LEPTKx5v9
	 6jb+YNGtQHtw9/eEI6eYiCXn+tCbrJ22jCAMKkqSiQ/z/yrn2p0k5P9HzSW4VIyGdig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G3RUpDfx;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39EA8606A31A
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 19:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39EA8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G3RUpDfx
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce412136b8dso12549a12.2
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 11:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797882179; x=1798486979; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sgfWS+tWsMj7/YZJe8ysFZifO6IUqmbF10/EvwEiiMk=;
        b=G3RUpDfxY3gl9t9xMBUdU0574qa3rM9uEGJ9iiXGBvcUuNYcCEHvcrNdKnSkoTSJN6
         tWkyddhn+t1oU/86fnpOQfAuwJjpE2vCL2BTv+pp6x05XDDj0HN4NCyOQ88agw7xFJy0
         ZY4oMukf6GccjgFD4HP/9iRZb1vYtLJWLN4ApLOmYi8mblESIbEyNGnL/x/zf/QIz5/F
         KeZVlsl/oJ990CCnglaodZocpDcLNFJ39fmF6MTt0RtuXZFFIv9wnLOZQ3bJwy3kpHYA
         u6g97tmJAzKLRkIqTGWUwvzAupieGeJCjAucNBU6iQTYfHbMJi60WB6rVXEVhB+xf96V
         32dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882179; x=1798486979;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sgfWS+tWsMj7/YZJe8ysFZifO6IUqmbF10/EvwEiiMk=;
        b=eKiPnZQ0F58+pN7YYMvwjVStg5hE8GCtjIBqRZQK8Q9s08sscie10yzDxEKgyY+Ao+
         TFn5suD46iq2RNEP54hKnthAXLtRwOXvR0ZVK7qo4Rww/rCYwUR20Jx97sVDNXQGrIQB
         g6szCcITQJXgRdoZLeicGEldt5RGNg4PBhvk3KZb+mTHCmmB5bcc757uWD80RtuNk/mq
         am9QVcWam8N5yL0ChRJJuMPUvwLFD6CyXRacEWRMfEg12V91Ol/6+dAmAwqJk0BMhlx3
         i7m0rbYLhKuHfJjdqNDR8Uy1qtYJDDbwpSMjHu9rvflM4cLoXJ7pFnfFJI/HDvqOwvwo
         TstQ==
X-Forwarded-Encrypted: i=1; AL+hErExipVtMsPp6zb3oj1Gh090SF8/Z81fua/7GZ4MKpVEG5ui53PhCumsswVscFhwvReZslvYx/c2UkYpIHXr5A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFU2oX/41vFvT1s04oW6d298cETg5EeI+pKeFH/9dwYSpIo7Qj9
	vz4kFoNGGJX3gpTWZwAcok3lNSp8xzVdlpAudVnwtNlhv4G75x9zWrn1KzNg+EEtJjkzTU7T68m
	no9IGHQ==
X-Received: from pjbpd14.prod.google.com ([2002:a17:90b:1dce:b0:3b3:e9f1:8371])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3b4b:b0:3b0:e2a9:3466
 with SMTP id 98e67ed59e1d1-3b9b3f24f72mr5979214a91.16.1797882179331; Mon, 21
 Dec 2026 11:42:59 -0800 (PST)
Date: Mon, 21 Dec 2026 11:42:58 -0800
In-Reply-To: <d85fa5be-0361-4e67-a3d3-5bde26e15a9c@intel.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <20260806233609.212337-12-seanjc@google.com>
 <d85fa5be-0361-4e67-a3d3-5bde26e15a9c@intel.com>
Message-ID: <aymBQnzso8z2STkc@seanjc-mac.roam.internal>
Subject: Re: [PATCH v6 11/51] x86/tsc: Add dedicated hypervisor hooks for
 getting known TSC/CPU frequencies
From: Sean Christopherson <seanjc@google.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, "K. Y. Srinivasan" <kys@microsoft.com>, 
	Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>, 
	Ajay Kaher <ajay.kaher@broadcom.com>, Alexey Makhalov <alexey.makhalov@broadcom.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Juergen Gross <jgross@suse.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	John Stultz <jstultz@google.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Boris Ostrovsky <boris.ostrovsky@oracle.com>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, x86@kernel.org, linux-coco@lists.linux.dev, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	xen-devel@lists.xenproject.org, Michael Kelley <mhklinux@outlook.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>, 
	David Woodhouse <dwmw@amazon.co.uk>, David Woodhouse <dwmw2@infradead.org>, 
	Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="us-ascii"

On Wed, Dec 16, 2026, Dave Hansen wrote:
> On 8/6/26 16:35, Sean Christopherson wrote:
> >  .../admin-guide/kernel-parameters.txt         |  3 +-
> >  arch/x86/include/asm/acrn.h                   |  5 ----
> >  arch/x86/include/asm/x86_init.h               |  4 +++
> >  arch/x86/kernel/cpu/acrn.c                    | 10 +++++--
> >  arch/x86/kernel/cpu/mshyperv.c                |  6 ++--
> >  arch/x86/kernel/cpu/vmware.c                  |  8 ++---
> >  arch/x86/kernel/jailhouse.c                   |  6 ++--
> >  arch/x86/kernel/kvmclock.c                    |  6 ++--
> >  arch/x86/kernel/tsc.c                         | 29 ++++++++++++++-----
> >  arch/x86/xen/time.c                           |  4 +--
> >  10 files changed, 50 insertions(+), 31 deletions(-)
> 
> I think this needs to be refactored. This is both adding the new
> hypervisor hooks and the code that interacts with the platform hooks.
> Simultaneously, it moves several guests over.
>
> I was also surprised that the TDX/SEV hacks here:
> 
> >  	if (cc_platform_has(CC_ATTR_GUEST_SNP_SECURE_TSC))
> >  		known_tsc_khz = snp_secure_tsc_init();
> >  	else if (boot_cpu_has(X86_FEATURE_TDX_GUEST))
> >  		known_tsc_khz = tdx_tsc_init();
> >  
> > +	/*
> > +	 * If the TSC frequency wasn't provided by trusted firmware, try to get
> > +	 * it from the hypervisor (which is untrusted when running as a CoCo guest).
> > +	 */
> > +	if (!known_tsc_khz && x86_init.hyper.get_tsc_khz)
> > +		known_tsc_khz = x86_init.hyper.get_tsc_khz();
> 
> never ended up getting replaced by a "x86_init.hyper.get_tsc_khz" even
> later in the series (unless my grepping is failing me).

Because they aren't hypervisor specific hooks, they're vendor specific "arch"
hooks.  Critically, the information from snp_secure_tsc_init() and tdx_tsc_init()
comes from trusted firmware, not from the untrusted hypervisor.

> Some of this:
> 
> >  	if (early) {
> > -		cpu_khz = x86_platform.calibrate_cpu();
> > +		if (known_cpu_khz)
> > +			cpu_khz = known_cpu_khz;
> > +		else
> > +			cpu_khz = x86_platform.calibrate_cpu();
> 
> looks, to my untrained eye, like it is simply adding functionality for
> (known_)cpu_khz that's already present for tsc_early_khz/tsc_khz.

No?  tsc_early_khz is a user-provided param, and this code *sets* tsc_khz. 

> It _seems_ like something that deserves its own, separate patch and
> discussion.

This is that patch.  I can elaborate on:

  explicitly prioritize hypervisor-provided frequencies over native methods

if that would help.  The TL;DR is that hypervisors have been hacking in overrides
of native methods for years, this just formalizes that with dedicated APIs to
clean up the hackery.

> I _think_ I like where this is all going, though. This does start to pay
> off in ~17/51.
