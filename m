Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451291;
	b=MO2vx47nqjdQfl9v/QQx/9F8vN1wXWjpcw6A5BKdWFKLLU41ND4YeZ7tfXCdY9wWvAL1
	 QWwO5zFTD5BYKSo/vCy3AxeYVHKXoAjExjser4Al+zY+gmr0LBC3nRmLDWkp0OWZf4szt
	 z6QtDlUNfqCyyN6Ggw222D72izOFL2AziRvP/hgAqma55HMfS/3X9n9FuZGWQObOxksmr
	 qd3Fw7RFOr+m8br2ZQkY7cJGwMkMPSYkffl6Uduj45FvwCao3WZrli+dPgVPNedjJrhtj
	 HDQqBIG2Vcd4SbBF/tHAWWtEvXdeGxAndKYZB+T9/HLcUwlC9qjf93+3PnmlaQndVwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
	b=4H/3CQbZ0fIiJekjICPeRD+ZkOPEjuI87ZS0M6+Mn1q84mXBeq+lVriC8Q6mcaVPfi+s
	 Sc1/hqsXtuTeUWy54skFdq3+MszhAGoKxuMhleHcHxWxt3BeR878I/q/EpPk7/TmFy3rK
	 IffTzBJq1ku59NpXoVBhZU0uqEZqrfT6ZdMX5m5sohP0q9CDa0TwB6t/wi9qJWj3ArSq5
	 0KDT1AIxnF/o6mBk5QMfP4/JkNqPoM40bmRKfjSq6FCehAYdWiuEbM2X0jX33XbgfdW4u
	 jcGJqDQkDyD95jDHqvoM4JMJP0PsrNiyNG+ZU1Ke0+oSQvNJPm9SRyUl/ab3A57OIFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OaLSi+1Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF404606A321
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 20:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF404606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OaLSi+1Q
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso1943499f8f.1
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 12:01:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797451289; cv=none;
        d=google.com; s=arc-20260327;
        b=NCOqcMyktJoTy1HOmcW4MIxFjeTKhj3oTMh7jumSRjKY1gbAd9carmFgQIs1MoHh3b
         3ZvEWD1DnjSgF4vNbKbXKfu7rB4VIadjhmPw3ozQaAh2oItJbBw+hmNQWIihYwasKnoQ
         /bkMOG7uwofu6nLowcGsHZZudeFa+98ikM/KI7LQq09RgfWO1aN2CnxLNhuHtnbzLJHT
         w8T9tKgsODdoteYalyXu8zKHhfS4S4E+57bfCtP9Pgyg1qJ9ZcZVKLlHG7PxB91yymyj
         /KD47r6UcB2d532tkioDbUbso+a2J81OJXpeqk0r9fc6RA2wnYi7j2Zb3pUniHjVCIWO
         HnUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
        fh=p2A4KEcD31HvfPNSyqFd8/KBt9N0ygX4pt6OCIr8LrQ=;
        b=UTMQKOL7T5iPzRYkIulM4P+Hc9Tlb3fASy1TKcScaHo0roYx+UsAeW4TVUw9ZGwk9L
         EORpcZmc9QsiBSqJO9RJsLojIAXhFCA2qxMWfTIijHDqkwpSVGHp87nIVC6Q7+5VnJit
         aDgD/lPrX/VJCixBbj/Mb7Z5x1qGjMyYBbkNCxnBqdsJB/m90tJDgfoAb5+tyUWH0mCM
         AGwKHIKi5aeSOf78Q2dmZEd3e81S+AaMiREuuKs/ze62jKsDkSkUJBOSj8iAYs9p3IRW
         wseOXYN7BP9F2cZLDBWfb1x0y+46TkU4jJ7je0JFZQU1teajxA7RtG07rsfTXFvFYv6I
         Pq6A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797451289; x=1798056089; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
        b=OaLSi+1Q7W1pvPaEGNu31YjH0Vh+acAXH1c6Rpod8W2JN/7ThY+YClqYxzCi/ohJIg
         M5YOPUKZF0SLT5me2I8L94cj6nRGj+27Qa3baA8BaWejYyL0EM6INQsv4CJBDt1DVq+W
         Vi5j8m8XkgHAyXh16wpvB60KHhifpAPTZbDsamCCscuaiMppmYoMLUuu7f6VaOqsaRs1
         rLR9E7hoYgrY8J4DQFCeKPy69gjxrnfcla/MZc7PFf0FOxQVZp9s6sEIogknDR3VAV9f
         UTdmzGu7oaO2raWRZzPA9Ehj2BYxbz3omYxUgwZ8h1OIieupxBlaOS4/09li27WP8QAO
         Nc0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451289; x=1798056089;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9JsyxGiQb8tL03x/g1SWCFf7YzjaCltN0Rk2ezTQyCs=;
        b=htNTIswzpuvRN6LP4k4/CNwbY0DXNGNCHJUDD/nAat+eATs8ttcHRMfGLHsHZHwyxu
         +FA0VCfUPJWBbA95IU2NCMryftUw0zL8YPHpm3ZrJUnUzGaUMKAzVSJn/JjkXMDl2DLp
         SZiwwrj9iougxQGTGVt0SN6CK1EXJ5VxGIidukErKMi6ByMlqLnpEx+91Vl0iOcW4G5r
         gr6QyK95Yt8b1FvuZ4y7G2m+n3ioS4HhjwfMfL99v6CnOGHlOBVoQlQhmTDMzuSO4aBb
         bvuia4LJ3WLokP7bBsnEL1Xtbz0RS231H8da8TAKEbAOqEzrwKQ5NWRbrRakfeBmUkTX
         z/MA==
X-Forwarded-Encrypted: i=1; AL+hErFj7s8+Uzt0qHHNWSNKYVvPL2u9KPaxjwDt4xJGy2am4mEdY9E7t6dOLUduRMfQ5dZKDUbmp6A9PrdlbMjekQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGGxTiM5TXmEN/gZSfFAM8ddckspVJRscPMB68gUDXPOal51ux3
	jjeMR0J1An6wB8RjXXRqOcVxALSFy4hkJgcEmjA9FEJrxV8AvvI+tr7gEaKt5rde1sjj4o+tDuH
	9gkIb69CPmDoFRZrAe+XJcYf+X2b7tDGzT+8LhGs=
X-Gm-Gg: AZFdTZdSeTgjSUDbG0hn0CFTbS+xf8u4g0IdVbC3AGoErJUKpzo31Tgh84Rle33wcCC
	rvmx+0wDnAcD9jY/oLO63Ehv4M/QHTgzgpjKRHWMCKgcBMRtB0iNlFPB+g7KlgYofdvxiJzBcb/
	SKS/QH7sacns5LCc4Z80Quio7J0FqG5IgZgJTgCu1y7KbhZvqGp4yaEYsmqzOlVdYLCnwvd54CS
	QLfQShuh9tg1xYQh1Em3psUuMYs3MMod/I2L3UnpBMvDduEvbOj5dI6eZeBbcJxIrajzV8+HUcn
	FmKMqQODDn2CgtMO30ISCv0ncRC4DZ2//HB6vd3BB552gWhmaLce8fJBCaSgoW1eoY7hMEmifJ9
	zFlw2mF0ytxhnsE8g9m35Q2UGJm/15UE+4WlfErFYNTZsN2FNSMRFzXXxdm55mz9InFB4rbH6yn
	KAcvDbfdxRujcU9b+qFIB5Ah9aMr5woOxmoOw3TxpmgP0nMbjf1F6X3avkY0NasIhizXQpOjswl
	V2S+Ht1JNI/UPDA+NNzj1RXpVdjeHAFSMAMO54nS2bir64EMT7FsCtzRLjcJhLuIEx43bTT6Dg=
X-Received: by 2002:a05:6000:2510:b0:4ea:2128:dd59 with SMTP id
 ffacd0b85a97d-4ea7a886b5fmr6985570f8f.6.1797451287882; Wed, 16 Dec 2026
 12:01:27 -0800 (PST)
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
From: John Stultz <jstultz@google.com>
Date: Wed, 16 Dec 2026 12:01:15 -0800
X-Gm-Features: Aa3M54rkIHlfUMKV0wLwWaVIYOf88X2CP99RDEjAhuRZf58VFItFavR331KPmUc
Message-ID: <CANDhNCpyzQW_EC-ozoDRXnXuuyQLLqJ6CMXrB8aET1GMnwbhSg@mail.gmail.com>
Subject: Re: [PATCH v6 00/51] x86: Try to wrangle PV clocks vs. TSC
To: Sean Christopherson <seanjc@google.com>
Cc: Dave Hansen <dave.hansen@intel.com>, David Woodhouse <dwmw2@infradead.org>, 
	Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, "K. Y. Srinivasan" <kys@microsoft.com>, 
	Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>, 
	Ajay Kaher <ajay.kaher@broadcom.com>, Alexey Makhalov <alexey.makhalov@broadcom.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Juergen Gross <jgross@suse.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Boris Ostrovsky <boris.ostrovsky@oracle.com>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, x86@kernel.org, linux-coco@lists.linux.dev, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	xen-devel@lists.xenproject.org, Michael Kelley <mhklinux@outlook.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Nikunj A Dadhania <nikunj@amd.com>, 
	Thomas Gleixner <tglx@linutronix.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:11=E2=80=AFAM Sean Christopherson <seanjc@google=
.com> wrote:
> On Wed, Dec 16, 2026, Dave Hansen wrote:
> > On 11/4/26 11:37, Sean Christopherson wrote:
> > > Note, this also provides meaningful hardening for SNP and TDX.  /me s=
tares intently
> > > in the direction of Dave and Boris.
> >
> > We've got to find a way to do this that doesn't involve applying 51
> > patches to tip in one go. Keep me honest here, but I _suspect_ you've
> > never pulled 51 of someone else's patches into your tree at once,
> > either. I'm a bit surprised you'd expect tip to do that.
>
> I don't care if it takes multiple rounds, but I've been working on this f=
or nearly
> two years, and have heard little more than crickets.  And I put a *lot* o=
f effort
> into ordering the patches such that the more urgent stuff is earlier in t=
he series
> and can be grabbed in stages.
>
> > That said, there does appear to be some good material here, including
> > some no-brainers, like 02/51 and 05/51.
> >
> > I'm not sure why it takes ~51 patches to get TDX/SEV guests to ignore a
> > potentially bogus host PV clock. Timekeeping also isn't my strong suit.
>
> There are multiple affected clocks in the kernel: sched_clock, wall time,=
 and
> the clocksources used for core timekeeping.
>
> Each of those clocks has interactions with PV behavior, multiplied by eac=
h supported
> hypervisor having different capabilities, behaviors, and bugs.
>
> The crux of the problem is that no one has actively maintained the result=
ing mess
> for the 10+ years that we've been piling PV hacks on top, probably precis=
ely because
> trying to properly fix anything requires touching three different types o=
f clocks,
> gory TSC quirks, and code for half a dozen hypervisors.
>
> E.g. the whole thing that kicked off my interest in this was a hack to fo=
rce the
> kernel to use SNP's secure TSC for sched_clock[*].  We've collectively be=
en piling
> on those types of hacks for *years*, all over the place.  So yeah, disent=
angling
> that in a way that is remotely reviewable and doesn't break existing setu=
ps for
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
> I think that's going to fail miserably.  This series is bisection-friendl=
y and so
> can be taken in chunks, but in my experience, decomposing this into multi=
ple
> independent series is a fool's errand.

Hey Sean!

So first, my apologies! As someone who's been maintaining an 80+ patch
patch-series and trying to trickle changes in upstream over multiple
years (and somehow the larger series never seems to shrink!), I can
understand how difficult and tedious that can be.

But since I'm already unfortunately overwhelmed with my own work, when
a 0/50 coverletter shows up, it instantly overflows my review ability.
I can't even pretend to put it on a todo queue. :(
(And that's before I glaze over at SNP and TDX, which I have no
familiarity with - can we maybe point to the LPC discussions - I see
there have been some - on this to help ramp folks up)

Now, I'll admit to my capacity running too thin to properly justify
having my name there in the maintainers list these days (Thomas has
really been carrying all the weight for a long while, and I'd be eager
to promote others, maybe DavidW to help).

But for reviewers' sake, I'd recommend trying to go with much smaller
patch sets (a quick patch or two can often be a really nice break from
whatever of my own troubles I'm currently stumped on).

thanks
-john
