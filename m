Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519455;
	b=wdfVk798SLlAsvajLXJDJ7q0vTAFKpDH0SpRl/+dWo40sHmAnJ0MabTaIHIfzYpQAl+q
	 QbxYApQNGZV4INSXbf5UUN4TEwYxIGvVJPSUm6vXqeeti/LyHShU5oLLf3OYSFE38FehM
	 OO2uYsbWmYb/ufRJLUIYom6vXYCB8fdA2YmKduDnlLvh/g0f8t4qbFYPY1+8sQUrWr3+K
	 pRIfHb5hpOtvthCPyh7ZbYtbfKQpvqlt3omEQF9CflsUcMJbgMjdqx4PjOTEwPtm2DNE6
	 9Jd5Qzrvr3kxNDyeNcF+RBFtwizUj9ayQcyc73HUrdO2eusAAHXj9qe2oLf+bIlrmHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=jacYF+NNgVjcBLT3BhG7MUKMVERD1yZ8LswJRQCLjdc=;
	b=fUBMv0kHIjppOHHYLW6jU4S3uk+h3FZrr78wktfNzRvSA1+jF1itOMpWpLBzOG7A+DZe
	 gA+bPMyxq10mIWv3QnkNyFxfTi1jg8NqRtkToX0S2FHdmVeiEC38h1AeXCq7aCFH9cBBU
	 FDSQZVIQQFsXsnR+c4SEkkjCmODdfHOp4p3nSHx37ni34bCifUsmWZC9m5/O33eMOvPnX
	 pXNFWOkaT3PKkIwTKMBK7tgQY0fXqg77G+J0zM4Qab3c7VWS9Jz0/8Bmb0Thq6NxsusDf
	 YMTz27s/z2s1DLC0S3DcVPC4lavUHrgBtXhzWnOflBY8doG+Vg7yv97g0d8zoU9AVMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LO6TFrKy;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B57606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 14:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B57606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LO6TFrKy
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso834531a91.3
        for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 06:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797519454; x=1798124254; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jacYF+NNgVjcBLT3BhG7MUKMVERD1yZ8LswJRQCLjdc=;
        b=LO6TFrKyAJ+eQtmEwfyiD0TFJf4dWSEF4ONs/mEwiiUhTsySVUeJJWS/Khek3ppCo7
         Y7qeuIVsVaz6bnkNseKpNmNkKC4ClsYyWDtw6HDSdkPxpY0xjBvLNe+NfTgDXxgTkeHU
         Ee2ZYMIcR0/T55bdj12XWvC8SdBLFzBqmvwBK1VnssiasZnLynHWhGjIkr72h+Vaa/zO
         PbNCOI+GMHgpzHJka1UESVPJzFfdY1LLYN1PhyiSQ+8gkQKMl1UnviN+JnHHkNDiO/fN
         aXpzfBhgjfQINr0EFyBvIjTqr+7QLLEk15odMUm4FWDJsfuOaK/OXsE0EeviN/3HoatL
         grIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519454; x=1798124254;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jacYF+NNgVjcBLT3BhG7MUKMVERD1yZ8LswJRQCLjdc=;
        b=JZq+Wp0MRutLZPskeA/z9/kfzkrnroo5wJQjjgHPRwYwMS/Hd1J7MTUylHViHBSL4f
         CMuDEaiFUE+IcxbvLxfyxdcKhXH/JQN4FAG0Nnmdzf0CPEImrnGw4L74dgC45/jj/JoH
         JkARWGQfRYkkIeqnFFvcjjTHd07QmCImoAs44N/AY6nt45u/CmWHYa+i7FwMeR17KOqF
         c/YqwLAFgGnd21D/wtTm6/Efol5AeN8XXWoyIkzcIeY1bEUwsvA8haNryU7if4FzM+r7
         wUnuqz9sPs67yXnzuiQLs8lZh/TazRrIqtJ3FqejXwsXA/wkCuW+HJHbiXV1Gd8gGrly
         8aqQ==
X-Forwarded-Encrypted: i=1; AL+hErEPAE8sLYc/LX8j7a0kUdrk6z0C1bhzXEC/5JE2mwTw17pbhoJ+EchDO+aUkkrDVGNCt8os1q8dZdKKeB/obg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE1WdoT5yclkF9myG3r6IGG1X1+Z8U61z3T6yFJHP6APhmRSICO
	+AaiPBD5yJbeLQ6ukuNokTWZ2/UyisdFw8P6YgqLJGa2uN1oq3/Fpoh7vHw0M2yqRHHVsrlHnit
	h54658w==
X-Received: from pjua17.prod.google.com ([2002:a17:90a:cb91:b0:3b9:5ddf:638f])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3c4d:b0:3b9:5cdf:685c
 with SMTP id 98e67ed59e1d1-3b970216292mr1630618a91.66.1797519453657; Thu, 17
 Dec 2026 06:57:33 -0800 (PST)
Date: Thu, 17 Dec 2026 06:57:32 -0800
In-Reply-To: <672767b22275e8af5c61a689edf9551611f79ef4.camel@intel.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20260806233609.212337-1-seanjc@google.com> <20260806233609.212337-11-seanjc@google.com>
 <17e4a8d3-a25e-4939-b3cc-9ac82bce9aa1@intel.com> <672767b22275e8af5c61a689edf9551611f79ef4.camel@intel.com>
Message-ID: <ayP4XF2qiXDj3C1d@seanjc-mac.roam.internal>
Subject: Re: [PATCH v6 10/51] x86/tdx: Force TSC frequency with CPUID-based
 info provided by the TDX-Module
From: Sean Christopherson <seanjc@google.com>
To: Rick P Edgecombe <rick.p.edgecombe@intel.com>
Cc: "tglx@kernel.org" <tglx@kernel.org>, "longli@microsoft.com" <longli@microsoft.com>, 
	"luto@kernel.org" <luto@kernel.org>, 
	"alexey.makhalov@broadcom.com" <alexey.makhalov@broadcom.com>, Dave Hansen <dave.hansen@intel.com>, 
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>, 
	"ajay.kaher@broadcom.com" <ajay.kaher@broadcom.com>, "jstultz@google.com" <jstultz@google.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, "haiyangz@microsoft.com" <haiyangz@microsoft.com>, 
	"kas@kernel.org" <kas@kernel.org>, "pbonzini@redhat.com" <pbonzini@redhat.com>, 
	"kys@microsoft.com" <kys@microsoft.com>, Dexuan Cui <decui@microsoft.com>, 
	"peterz@infradead.org" <peterz@infradead.org>, "wei.liu@kernel.org" <wei.liu@kernel.org>, 
	"daniel.lezcano@kernel.org" <daniel.lezcano@kernel.org>, "jgross@suse.com" <jgross@suse.com>, 
	"mlichvar@redhat.com" <mlichvar@redhat.com>, 
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>, Boris Ostrovsky <boris.ostrovsky@oracle.com>, 
	"mhklinux@outlook.com" <mhklinux@outlook.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>, 
	"thomas.lendacky@amd.com" <thomas.lendacky@amd.com>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"bcm-kernel-feedback-list@broadcom.com" <bcm-kernel-feedback-list@broadcom.com>, 
	"dwmw@amazon.co.uk" <dwmw@amazon.co.uk>, "tglx@linutronix.de" <tglx@linutronix.de>, 
	"dwmw2@infradead.org" <dwmw2@infradead.org>, "nikunj@amd.com" <nikunj@amd.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	"linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>, "vkuznets@redhat.com" <vkuznets@redhat.com>, 
	"virtualization@lists.linux.dev" <virtualization@lists.linux.dev>, "sboyd@kernel.org" <sboyd@kernel.org>, 
	"x86@kernel.org" <x86@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026, Rick P Edgecombe wrote:
> On Wed, 2026-12-16 at 11:08 -0800, Dave Hansen wrote:
> > I'll also freely admit I'm resorting to bikeshedding because I don't
> > deeply understand the claims in the changelog here. I need to spend som=
e
> > more quality time with it.
>=20
> Limiting to the first 10 patches, it seems the gap being addressed for TD=
X is
> that when no-kvmclock is *not* set, the host can make the guest's clock=
=C2=A0run at a
> constant wrong rate. If the guest is relying on kvmclock, then there are =
of
> course lots of ways to mess with the clock. But if the guest has kvmclock
> configured, they should usually still be using a different clock. In whic=
h case,
> the host could theoretically lengthen timeouts on a constant basis for th=
e whole
> boot, etc for this other clock.

Or make time go backwards or jump forwards.  I'm guessing AI can come up wi=
th a
way to exploit that to compromise the guest.

> There are a few hardening guides that suggest setting no-kvmclock for TDX
> guests. So, this patch wouldn't change anything under that scenario.=20

Expecting users to rely on hardening guidelines to workaround a blatant ker=
nel
flaw is all kinds of ridiculous.

Disabling kvmclock also forces the guest to fall back to an emulated RTC fo=
r wall
time, which is fine since kvmclock's wall time is obviously coming from the=
 same
source, but it's still gross.

> Sean, can you share anything more about what problems you have seen in pr=
actice
> with TDX guests? I'm imagining you would have encountered an issue from t=
he KVM side.

I haven't seen problems in practice with TDX, because we don't run a malici=
ous
hypervisor that mucks with kvmclock.
=20
The problems I *have* seen in practice, and others have seen and reported[1=
][2][3],
are that it's impossible to get Linux-as-a-guest to use TSC for all its clo=
cks,
with the right frequency, when running under KVM.

The biggest issue is that even if the TSC is enumerated as constant and non=
stop,
the kernel still treats it as potentially unreliable, and so sets up a watc=
hdog
on the TSC.  That backfires spectacularly because the watchdog is orders of
magnitude *less* reliable than the TSC, and so the kernel ends up marking t=
he
TSC as unreliable and uses a less reliable clocksource.

That causes problems to various degrees, and can even be fatal for all inte=
nts
and purposes.  E.g. falling back to a poor clocksource can break TrueTime[4=
] and
render the VM useless.

That's addressed by:

  x86/kvm: Mark TSC as reliable when it's constant and nonstop
 =20
  Mark the TSC as reliable if the hypervisor (KVM) has enumerated the TSC
  as constant and nonstop.  Like most (all?) virtualization setups, any
  secondary clocksource that's used as a watchdog is guaranteed to be less
  reliable than a constant, nonstop TSC, as all clocksources the kernel use=
s
  as a watchdog are all but guaranteed to be emulated when running as a KVM
  guest.  I.e. any observed discrepancies between the TSC and watchdog will
  be due to jitter in the watchdog.
 =20
  This is especially true for KVM, as the watchdog clocksource is usually
  emulated in host userspace, i.e. reading the clock incurs a roundtrip
  cost of thousands of cycles.
 =20
  Marking the TSC reliable addresses a flaw where the TSC will occasionally
  be marked unstable if the host is under moderate/heavy load.

As for explicit problems with kvmclock, if kvmclock is enabled, the guest u=
ses
it for sched_clock with no way to force a switch to TSC.

Running with no-kvmclock to try to force using TSC for sched_clock ends up =
being
a net *negative* because then the kernel stops using kvm_get_tsc_khz() to g=
et
the TSC frequency, which runs smack dab into the same problem as the watchd=
og.
The kernel ends up using a timekeeping source that is significantly less ac=
curate
than the TSC to try and guess the frequency of the TSC.

Even worse, if the VM is a PV/micro VM (or maybe even just a modern VM?), a=
nd
the VMM advertised HW_REDUCED_ACPI, then the VM won't have an HPET or PIT, =
and
so has to fall back to the ACPI PM timer to guesstimate the TSC frequency.

But wait, there's more.  If calibration fails (because the ACPI PM timer is=
 a
terrible source of "truth"),

  [    0.000000] tsc: Unable to calibrate against PIT
  [    0.000000] tsc: HPET/PMTIMER calibration failed
  [    0.000000] tsc: Marking TSC unstable due to could not calculate TSC k=
hz

then the guest won't even boot because calibrate_delay_converge() ends up
spinning forever on jiffies with no legacy timer tick.

And even when the stars align and the kernel manages to calibrate the TSC
from the PM timer, the calibration is often poor and again breaks TrueTime.

[1] https://lore.kernel.org/all/al_J8wAVEpZlns2X@google.com
[2] https://lore.kernel.org/all/asTzx4qJ0QbPfbdy@google.com
[3] https://lore.kernel.org/all/axrJ1cqPON3l743y@seanjc-mac.roam.internal
[4] https://docs.cloud.google.com/spanner/docs/true-time-external-consisten=
cy
