Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450056;
	b=x/Q0qV+rvYNDVg+WpJ4pHyD6TSQ/ld2QHbJfWD0WzUSyN34pMR4kLgL9aVLuVMfZnag/
	 DgiWbsQPpTtQXhlP++PfojMc7SsBrtf52YkNsQl3PrBHm06fNnHUN24bVXwcdULZqaTqe
	 HmuP3gT2xoVQGiIqReOBuN1CZ1OY7VLRGFcW/VYSwBAliIQ3WBuvSW6DaFX8f43bOMXBU
	 moU+xJv/Yl1VgAfin9/Ks+Tgdj/9WIaMO/9FaJtmPPzz1wS6ayBIToeWOtnT50LQdA8Vj
	 lvjpG2D1mds0wyZ2TJtolE+Qy+gLLdeWZ26gbpuy/aKVYbpWKarid0HAS+BTDM7JQuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=52yEoDKLkpnhJZSLE1lELy93M5f9TqQop9gAEQJCduc=;
	b=A7tkE6pgzNgbfXgDCb2iG8qR9rp1fLULUsKnaxtXM8HfN02etodHbmJG7hC19ZH4RVv8
	 JXbSi4PFYyM6RgW/121l69Y9SX+ra+ngGC0YxCwLCjMfcoPbzHAT+UOQmc0PU/AqwN/RN
	 QY4RIJk8yQhgYhnFD0CCrE0eLxhaaHH2eM86DjE1ePGEPz2r3flf2fjshnI5LL+0ZcPhH
	 fOOZVHg61vqdfwxzFeR69Y/vcdl3U1XZO7KB4U4eFQ1/CfaNU+QTx2LemUVaYOmIXRB4O
	 dYeg3tmlWI6MwoRQsKUrpXLVZvlP1XuwSTLsO0Dy11kdJ0kJduCbJ7kHCCbB5/R7asw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dGuMwBjG;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66882606A33B
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 19:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66882606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dGuMwBjG
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04580de55so21042855ad.0
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 11:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797450056; x=1798054856; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=52yEoDKLkpnhJZSLE1lELy93M5f9TqQop9gAEQJCduc=;
        b=dGuMwBjGVsEXHgJrY4tm3br2YxEXZLanYBaY4ZXJNwUdwKp35MvbLLudk4VbkKJOHH
         ncFw6RCXoPaWr3mpNTfPWasAwDTYXxFAm5r9SBU9ZaI0IowwPkxvgvYFjJtEicId1dWt
         DgZDEY+7uHm+5pOrBpSUN8BE+P8OaNIR8T+Sv9tJJ6jrxCqZmdbIBBLxNbc7s9CYq5jM
         el5rY6Imz3cJkXsvmbrDfNItvqkyq72O4D0ZTsub5TBW1dPrAi4uY21EkbhBtBZImwRb
         PBv7Nf7ZxcN0dGGJegWtYk9jiMz23h1Dm/u/2e1Vh7ACP5pWzaUFO/4N1e02R5BWnMom
         /yxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450056; x=1798054856;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=52yEoDKLkpnhJZSLE1lELy93M5f9TqQop9gAEQJCduc=;
        b=PgtfZ66+Tb12ehBfzxZAwDUd/wTRXW1PXaMLS9UPl5U4KA/M7MuhK39V+NfTDayvp1
         BPNSatpV5Kh1121M4OxrzYmuaPNxMxdUjGa4iGYfOJ72iDzqsoG+ZOJgHoa78Y+ZdZhi
         cZMyF9GuAAi21AWgyWxiOJWH3ynW29Rj2Jjt4APrbSaZEVjRqU1UpBqjULaEYy5fvp15
         D9TywwcZP9jL0Qk+zXc0WnJ5a8gGI4mEh9SiSbRyb6mhtsLoY0ogEA0uERebtM71XKVH
         6IcGdNYNC7SK9Uueiiumx6Ymqhg0JhJERI22HagFdo3Js2DEc4Mtwt382i83VlyiH2I5
         zpDw==
X-Forwarded-Encrypted: i=1; AL+hErEMmUX2uHoEDkJWX5rnXSTkVXHf4JwL+CXUa3+K0Xyj9k2lJUNDE46l1Bhxk99EBcNLXVklGDPoOhu157W71A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFn7tC16hWx/kIoA64PjCtYx9zl6ZBKhm0Tu7ael1zkIrEE8Tzu
	5noPG+ZTDMdOslqB7hbbneY3ZRCuAArUsjtY6YrIdMGQW6SrTsP1uyk7VkmwMheovVvR08AFja/
	3pMdgvA==
X-Received: from plbmp11.prod.google.com ([2002:a17:902:fd0b:b0:2f0:5e19:1ae9])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e846:b0:2f0:2250:7abd
 with SMTP id d9443c01a7336-2f52121d701mr33277415ad.10.1797450055401; Wed, 16
 Dec 2026 11:40:55 -0800 (PST)
Date: Wed, 16 Dec 2026 11:40:54 -0800
In-Reply-To: <b3dcdaa7-abe4-45d9-a155-6e7d77c4d01e@intel.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <aqLv9GwBNymyHs8q@google.com>
 <c9a6455eb88c24d4271b7a7c86f7a4e90799e40a.camel@infradead.org>
 <auuJjiowddGlysWI@google.com> <852ea35e-5db8-4527-a7c3-4c14b9fbd4da@intel.com>
 <ayLiXZFkDS5UXYvW@seanjc-mac.roam.internal> <b3dcdaa7-abe4-45d9-a155-6e7d77c4d01e@intel.com>
Message-ID: <ayLpRveuH2VcVJJj@seanjc-mac.roam.internal>
Subject: Re: [PATCH v6 00/51] x86: Try to wrangle PV clocks vs. TSC
From: Sean Christopherson <seanjc@google.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: David Woodhouse <dwmw2@infradead.org>, Kiryl Shutsemau <kas@kernel.org>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	"K. Y. Srinivasan" <kys@microsoft.com>, Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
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
	Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="us-ascii"

On Wed, Dec 16, 2026, Dave Hansen wrote:
> On 12/16/26 11:11, Sean Christopherson wrote:
> >> So, how about this: As long as somebody who knows their stuff in this
> >> area, like:
> >>
> >> 	TIMEKEEPING, CLOCKSOURCE CORE, NTP, ALARMTIMER
> >> 	M:      John Stultz <jstultz@google.com>
> >> 	M:      Thomas Gleixner <tglx@kernel.org>
> >>
> >> gives a broad thumbs up on this (not a detailed review), we can start
> >> peeling off the cleanups or other independent, reviewed pieces of this.
> > I think that's going to fail miserably.  This series is bisection-friendly and so
> > can be taken in chunks, but in my experience, decomposing this into multiple
> > independent series is a fool's errand.
> 
> What I had in mind was, for example, trying to take the first 10 patches
> of this and applying them so that you have 41 to deal with instead of 51.
> 
> Are you thinking that would be a fool's errand?

No, I think I just misunderstood what you were suggesting.  I was saying that
trying to take this series and split it into 3-5 _independent_ series would be
a fool's errand.
