Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449623;
	b=bFa7zKCVbRLateluwdBiav1PmEQ3AfX9XDnrF814NX9KW8el2k2/3YMu2drAPnoK6oCV
	 mFui0OX5Ce4viDznOsFlZ/d/VyK6vZFeiL/voMni/SOhNkmoNk1nPvS0QvusWCJOuTdkc
	 g2yncKeA2WTcWZkX2zWf/VCq/TDWEZx7tjZrOLXD8QqGCga0+qU0fK0uVA0M7U/fxNQux
	 Myk3gebNNFEv27wP9ueJPP237phGJaiZwu+/CpE6vBSv2UMvoP2n801ysZQ1PsdfdC0IP
	 rIJAlKKn5p/SXKvd1BjnE10T5YYxTum5QoqJaKeMeQCw9OQwZuLdtFN+uqzubQVJUdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449623;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type;
	bh=WpSiXSE+FUXTaxajZUv7WSGOw5hffxjL5l9COUFXM98=;
	b=YxYVFLbEqV5zMZ7ZSq9IdzWb/gkqXYT0Qr7ECbqwVhRbTR+LebwdCaC4GGW143HGB5+y
	 EEaqChWzeEfRSHR/FXu81ECmJCJ4D93xor0jA+s4pXD1EJLP3Pq5FY2QeLUJcK0UcAmLd
	 lGNAX8kw22vFfUy1eWkAq/nY895yVkNQwVqN7kkZcg2K7fq4JnDGjiiJmuYo12aZsyvvr
	 xg1H4UEFRPiQ7+LOkQ8DPo8tATPrzPHca0diTW7qAItuwVD0ksdZ8DynCc/apQx0YC80x
	 KFVgHMIMNCwmerQ6tUDplxY9TDasWVv4aQ3oXhS+J9ZhCg9cfWLTmHqgRTb6tQSrt+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HtNz7Mb6;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C948606A322
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 19:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C948606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HtNz7Mb6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797449622;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WpSiXSE+FUXTaxajZUv7WSGOw5hffxjL5l9COUFXM98=;
	b=HtNz7Mb6UxAjTYCPqmZTMC2Cgh/Q0JUzB+HOsyEH8qicEIwFg8/lD7RiCu28FuLqjHzNui
	osQ8jIy6mvhYov2cEEtzEDUzpDL2+Gq5TRBUfhqoWSVuq68qvB7A1sBsFu+4CKkxqpYsnt
	xiVbsEn/tUl/sOL6dqhj92ZfAlByLCM=
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-435-AKcAThdUN9eAf_zgB1gd2A-1; Wed, 16 Dec 2026 19:33:40 +0000
X-MC-Unique: AKcAThdUN9eAf_zgB1gd2A-1
X-Mimecast-MFC-AGG-ID: AKcAThdUN9eAf_zgB1gd2A_1797449619
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so3098063a91.1
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 11:33:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797449619; x=1798054419;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WpSiXSE+FUXTaxajZUv7WSGOw5hffxjL5l9COUFXM98=;
        b=KdR2xBmE2U8bkNd8RgFzzIpW9Y/WpkSVkjWy8nwjHLWJ6SfUZq3sDpfox5/p07um9l
         cGgSP/ngxK7okQx3AdyzlX60dBconWIB15KqwQKqSASl675EvH53ywM0LadneijEpdgY
         lQ51ovUNk2uK9zD6MObUW/ft9G/DzXWruk5MCIXdn2qg6brdX5j3z+RLx+zoVYV5YLIx
         mRr2MvLBMuzr3XXyrPammv4lf6ju6M2SiH2faadavHsBC17iv1NDwPxvWUdD7EGDMR1U
         YURC5EZlXefjo9pT34D7UPuyq8+e7+LSiNbQoTSsCCwtEqsas4+n2waAycRcGVuJ4+TG
         hJ/w==
X-Forwarded-Encrypted: i=1; AL+hErFIDZXcqrRKEku5kSRdI7oYXFK46ysbWJKvQSlqwqDsXHHCZy8Ta3cwiY0Xswa93PLoLHfgHyOk+UzI+zqErA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGAwaxoxdrPqeRG7RfwPKa/CldSj27jACFGcvLlgkkBrrrshk7n
	DnFAA/4UZ3N1u6vC4dHtc+iDxOL9rthXa5iixXJhK9dLFrwZNTef/WaodjIcHKRAU9PqzcMszY9
	T4DJLn4pi2MLGrknBIZDPLv6dst0wiwsnK9XPYW4RyUx9B6AegG3dvXKCDRU38PedVp9SVhRSqj
	VM251RvYRZ5zdLBGz8CDSQWs4a3wAuFiCXGP/klL4Eq/I=
X-Gm-Gg: AZFdTZdoyXzG0mPkqO+9ZCqamx0qeCaD1ArG3npUn/AbmmlHBTpO3qfuTggUmVSvCGu
	nxsKy0KHWZGauYprZEDSY/x1pkTGbpkQC/CmvZ8Yuy9E9YJPFiSYtEohDG+aw9YofrJgOviiYHR
	C5aa0CpGbVeGSyolQ1qtKt+QswremWmzKaNYwHFzKwwG87BnXpk0kl8JMRWzGKpGIEY912GL7+Y
	+vlxjuRG5DXmpBVG99aO4zJKzwysAuUXqXpTR/9jJmCGRm1WsklD0gCKs9/nSscZ50B7ssduhFE
	x8pW2Q56+jrqYc6UMeb2w1n6DzULX8o=
X-Received: by 2002:a17:90b:5906:b0:3b5:8f72:e47d with SMTP id 98e67ed59e1d1-3b94c9d595dmr2940056a91.48.1797449618609;
        Wed, 16 Dec 2026 11:33:38 -0800 (PST)
X-Received: by 2002:a17:90b:5906:b0:3b5:8f72:e47d with SMTP id
 98e67ed59e1d1-3b94c9d595dmr2940017a91.48.1797449618133; Wed, 16 Dec 2026
 11:33:38 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <aqLv9GwBNymyHs8q@google.com>
 <c9a6455eb88c24d4271b7a7c86f7a4e90799e40a.camel@infradead.org>
 <auuJjiowddGlysWI@google.com> <852ea35e-5db8-4527-a7c3-4c14b9fbd4da@intel.com>
 <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
In-Reply-To: <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Wed, 16 Dec 2026 20:33:25 +0100
X-Gm-Features: Aa3M54r3enGaj_BdVc0u7VVAFLisHxCQ7Qdv6ZfHdGhdRMIowI2VWDZaervqO1w
Message-ID: <CABgObfZR9KYHqsFZZ10OQ-LqkL7v45=mmB-sF8iptkcAvSUZdA@mail.gmail.com>
Subject: Re: [PATCH v6 00/51] x86: Try to wrangle PV clocks vs. TSC
To: Sean Christopherson <seanjc@google.com>
Cc: Dave Hansen <dave.hansen@intel.com>, David Woodhouse <dwmw2@infradead.org>, 
	Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	"K. Y. Srinivasan" <kys@microsoft.com>, Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>, 
	Ajay Kaher <ajay.kaher@broadcom.com>, Alexey Makhalov <alexey.makhalov@broadcom.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Juergen Gross <jgross@suse.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	John Stultz <jstultz@google.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Boris Ostrovsky <boris.ostrovsky@oracle.com>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, "the arch/x86 maintainers" <x86@kernel.org>, linux-coco@lists.linux.dev, 
	kvm <kvm@vger.kernel.org>, linux-hyperv@vger.kernel.org, 
	"open list:VIRTIO BLOCK AND SCSI DRIVERS" <virtualization@lists.linux.dev>, 
	"Kernel Mailing List, Linux" <linux-kernel@vger.kernel.org>, 
	"open list:X86" <xen-devel@lists.xenproject.org>, Michael Kelley <mhklinux@outlook.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>, 
	Thomas Gleixner <tglx@linutronix.de>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: dy1NterZXK0X_qp2aXgEZR1tlvzS6VspgIRQLk81VXA_1797449619
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

Il mer 16 dic 2026, 20:11 Sean Christopherson <seanjc@google.com> ha scritto:
> > We've got to find a way to do this that doesn't involve applying 51
> > patches to tip in one go. Keep me honest here, but I _suspect_ you've
> > never pulled 51 of someone else's patches into your tree at once,
> > either. I'm a bit surprised you'd expect tip to do that.

Well, TDX was more like 150. :)

> I don't care if it takes multiple rounds, but I've been working on this for nearly
> two years, and have heard little more than crickets.  And I put a *lot* of effort
> into ordering the patches such that the more urgent stuff is earlier in the series
> and can be grabbed in stages.

Everything up to "x86/tdx: Force TSC frequency with CPUID-based info
provided by the TDX-Module" (patch 10) perhaps can be split? It's the
SEV/TDX parts so it's a bit different in that it doesn't include many
hypervisor hooks. Most of it is a no brainer.

Then if you want a second split it would be more arbitrary but
probably around patch 36, after all the hypervisor specific stuff is
done.

It is not a perfect split, but it's a start.  However, it would be
better to have a plan to avoid that three parts = three releases.

Paolo

> > That said, there does appear to be some good material here, including
> > some no-brainers, like 02/51 and 05/51.
> >
> > I'm not sure why it takes ~51 patches to get TDX/SEV guests to ignore a
> > potentially bogus host PV clock. Timekeeping also isn't my strong suit.
>
> There are multiple affected clocks in the kernel: sched_clock, wall time, and
> the clocksources used for core timekeeping.
>
> Each of those clocks has interactions with PV behavior, multiplied by each supported
> hypervisor having different capabilities, behaviors, and bugs.
>
> The crux of the problem is that no one has actively maintained the resulting mess
> for the 10+ years that we've been piling PV hacks on top, probably precisely because
> trying to properly fix anything requires touching three different types of clocks,
> gory TSC quirks, and code for half a dozen hypervisors.
>
> E.g. the whole thing that kicked off my interest in this was a hack to force the
> kernel to use SNP's secure TSC for sched_clock[*].  We've collectively been piling
> on those types of hacks for *years*, all over the place.  So yeah, disentangling
> that in a way that is remotely reviewable and doesn't break existing setups for
> one hypervisor or another takes a ton of patches.
>
> [*] https://lore.kernel.org/all/20250106124633.1418972-13-nikunj@amd.com
>
> > So, how about this: As long as somebody who knows their stuff in this
> > area, like:
> >
> >       TIMEKEEPING, CLOCKSOURCE CORE, NTP, ALARMTIMER
> >       M:      John Stultz <jstultz@google.com>
> >       M:      Thomas Gleixner <tglx@kernel.org>
> >
> > gives a broad thumbs up on this (not a detailed review), we can start
> > peeling off the cleanups or other independent, reviewed pieces of this.
>
> I think that's going to fail miserably.  This series is bisection-friendly and so
> can be taken in chunks, but in my experience, decomposing this into multiple
> independent series is a fool's errand.
>
> E.g. patch 1 came about based on Sashiko feedback to patch 36/38 of v2 (which is
> now patch 51).
>
