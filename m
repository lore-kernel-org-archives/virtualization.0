Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796970424;
	b=A12F6heiSStlj3g7T4Ur0kef03yHpWy7DVdBQ8IENz/C2himBvLjZEqe9JpqS6nY848B
	 dKSWLYLONYVfmC/RoB1tB6f6T5KBEnDX4cme/JFVbY3yhYf3ysnrMaUlN4uXZHzEo5S59
	 CCI67BUZJULf9H0+7FpQpg3IHWGz+rrsJFXOj+r9xx25w8skKQwJkyKXY+TfGEPhXt7Lz
	 yAeheng6cVRBcKRmUVOTh2iwyYN3G/cmMbikFjiF/nzhyReBGVbQuDHvo3xKI3vQQRNIt
	 LDH/nJ0YuN5UaCxNkvPt6zp/YGkz/2Vnde6Rd0exe/L3PuKKSoA7i6SZaXCNYJ7C8mQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=o6txRzjlLBNHnHycGdeLk3JEYvemJn3r8cCoo3ey4VA=;
	b=mVTeRhnPd+b2itpOYA1UWtXyIHPEG3BwtM9/6Fs9HXk+TaHAnUAHhzuUTWaT5ttbA9D0
	 NZXLJ2jEcQlUDuGMlmXbFW48+V3FkIaP7LJSn9H28eeJDh4yhHIpTiTpPe9lg+/dWLeeX
	 kakCp+49x28TdM8AFfVjaAB3Z78e/+QlDiP2tQDISQT+4l1i5zjrksyATxzgdwbpoXR7q
	 FuCQLe72d38jF4BBO3/PWN0sEfbFxjrVTuOLWXLlGRDqtEhI08Dc/WvLKoXAEG0Lvvp7o
	 KMHRm71wN3zivM2rLx897wlM7JXj8R0xewjjUbKMpe9Hr84DUQ1rj6twYoJYZAwMVDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bTAo4AAZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48B7606A681
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 06:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48B7606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bTAo4AAZ
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so7826a12.0
        for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 22:27:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796970421; cv=none;
        d=google.com; s=arc-20260327;
        b=VlceuyXXenvW9A3qNyS3sh/1dpYB5MovR6DcguIVatDKa0BKCxauG3vo4OHjkkltA0
         LHeQd0ZQs0XzElbI7lWPt2lVIhj6+jVfjOdH6wRJ7smZO5muhpxWsYqMWiMbg9E63mvo
         CUM3CyRT+yig5aikwZm0mm6OJBFSIuJsTw6/XAqlNOGukXquZdKe7kzxCFeA7z8FRd4G
         XdV4WW9H/qrmg1Nl3gKfkp4z2hEe2dZYSYW+zarOwaPWW/zhWhGFHKhpqrw1ibR+81yW
         ZOZsC7rwjDTbsNtcTzT5YsbHWpvUhdLX/lq8SnhQhq3WyX3SRoTIjsk7lehw8rza8o8K
         aHoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o6txRzjlLBNHnHycGdeLk3JEYvemJn3r8cCoo3ey4VA=;
        fh=s7fDtkek9zwOBjMJktO6BufaorIfzpJFUtIjH2hdb3o=;
        b=OouE4kN4K2rNywQdvEMqCvuo11+XW+nKBColAV/f/KvMhwCxW6LkXVlaPkoGOOroQ2
         C4dn+5GHymzPQL0qYnQ14tWFxDz69NBzqIPqbSv4SK/1uebsgvjidnqOWDa/mHoAPgbO
         m88P/+FIDJ5htBA2la4BdVj+8tILTNcMmK78SsL/vwql3yFRKfOkwoXuSEx6LF3HLZij
         jDmMYKc45CMgRbKGS5BUq3Dk7pZ7xXD4TN6MH6JW6cI7keIGKjnFpqONBwVv51n+byJs
         7bIwwlrqcvXsWRTEJCpNnoFouhNyzt+sIigVGfGfoLxUEcC36D79fuYSQrwn9uGnN4ih
         tLnQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796970421; x=1797575221; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o6txRzjlLBNHnHycGdeLk3JEYvemJn3r8cCoo3ey4VA=;
        b=bTAo4AAZGafAnPmFsU0IU9u9rk9yjBqbKr9V0vThQd/p7dOfeABwedYPnq5r5oR7Qn
         0ufcCi3AcdGOvbBwJnLCw/lFn6B0//+y9XmjlHqS0vmGiuv1I5I+hyzpVaXrkffbIwAX
         zS1FU4b0wfkwQ71RkWTXH6FLWHxwI3Dmmr+Ye38CxRNhC/jg4tc9K/SGM8HBkrJ2eKhW
         Dyl8p2fZVv7y9bZfF38roCGcYR8KzLNEV9zpIoy6NbYPr1G7L1MI6EVhypLO+2NC4yMt
         7QjuDlyPxcNXe+bIYdBlKWZbQt+1qaNAbn7ngKda3mlWW1s3RyFFtlvAJye/jKqp43Nz
         dfWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796970421; x=1797575221;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o6txRzjlLBNHnHycGdeLk3JEYvemJn3r8cCoo3ey4VA=;
        b=uWjXK9PzvpxQ8Y8Seqw6FnXMvj5GgJnaQdP9F+JaudHMTLTz/hgfdzEtyr5QV4jgAp
         5OCX2FdaGCTsT8RsC75Z3WcE9VYcveeTBlCLYRpg9RAJSvdkGtVHIJdMmcdeBbb8TYJk
         +qR70C7i/oEz4xxGd77ktr4DXX9wHbcvH/iVZjp6+7jUloMTDzVRWujJOZ3u5ZPoAS4y
         TEE1hU/655GVomfvg6eUewtmtjv8dMl4fzPII4X/n1mFEa9yF5xD8VFOj0n9dNb1JXji
         rq7/mwj6aQD2SIvNRWD7xhX5e7W4P+5pgwCq3PojgTUaq/ikuoXJUg66dGqXmjxiDQwG
         PQ6A==
X-Forwarded-Encrypted: i=1; AL+hErHfrbEXwyAEqaihApo/qXVh78V2m4zLiwN1Vdzrj5q8btjVKqIkzJpIjUFwg4BQ4s7h3LstK+Rd1KDe25VSrw==@lists.linux.dev
X-Gm-Message-State: AB4q+uE/aC6x3F+M+6vmf/iUM/guC0m/R8q+IxcRYQPBdQ2AEVaSMDXv
	juifakqyUyA2C5VDdMmq6dM/+cqNy8FUVKuMdZ30iVdmlXmRIAsePcLW0QfFf6JELBfuRxCl9v+
	f6Dtgs+aU2j1jOFrh+61x6nE7YxgBHgIN/Ynn2FN6
X-Gm-Gg: AZFdTZe2tAT+QYoeMBYvBgPVHMQ0tN7GdBdXHP1d5/lZHdnLj7h2okQlsrvHfl3QFwQ
	wP+mup5ZuevFFzo0vxlu1dTSDSmua5RU9HxMXh3vJleGKKm54scuFqI/ZiJ3KpSzlrQs+C5nO0C
	GyJSmr2uQk3kgjYbDJvG5zhhR8SDtjAVmO3jsBYYUN/vm+QSM7pON4EKu/gTkbl4k7zA4OEWC9R
	o/Dy9dG8ksKFpVAMDRNlekgp0sxx1ebaCttTaNYMKLFMfE2zouR9gCpogbJQQYSWEoCHt75m0FK
	ip8ql4VX0kWZCWpdEiZ4L+vgoX/2NVCcy24HKhMdp5UzlotUA4pYyhicB4DYQFxbv1Uvs+5pqwb
	QGHdm4s1ZTgY1hM3Ptb5yfoFAMf/xEsK4FjiKsRyoHE5RtFJWYDLF3HIi0fmPZ6XPb3Dwugov7C
	UDs4Df9ZLHbxQ=
X-Received: by 2002:aa7:cf8f:0:b0:6bc:c273:996b with SMTP id
 4fb4d7f45d1cf-6c2307a98afmr3815a12.31.1796970420858; Thu, 10 Dec 2026
 22:27:00 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209164510.4145983-1-keiichiw@google.com> <20261210203401.GA401640@shajnocz.csb>
In-Reply-To: <20261210203401.GA401640@shajnocz.csb>
From: Joe Hattori <hattorij@google.com>
Date: Fri, 11 Dec 2026 15:26:48 +0900
X-Gm-Features: Aa3M54pww9aZ35rLwi6PKsX8FS-vTF3fC2J8gK_rgL0ha4QH0L1QKxN5nTTJcc0
Message-ID: <CAFD4b0jy3KOe-OTaFTaVJbhH4Jo7iyJ-dDV-2wruEcb5023Ajg@mail.gmail.com>
Subject: Re: [ANNOUNCE] lean-virtio: executable Lean 4 specification for
 VIRTIO 1.4
To: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Keiichi Watanabe <keiichiw@google.com>, virtio-dev@lists.linux.dev, 
	virtualization@lists.linux.dev, qemu-devel@nongnu.org, 
	Jonathan Protzenko <protz@google.com>, Andrew Walbran <qwandor@google.com>, Dmitry Torokhov <dtor@google.com>, 
	Will Deacon <will@kernel.org>, "Michael S. Tsirkin" <mst@redhat.com>, Cornelia Huck <cohuck@redhat.com>, 
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, Jason Wang <jasowang@redhat.com>, 
	Anatol Belski <anbelski@linux.microsoft.com>, Dylan Reid <dgreid@gmail.com>, 
	Daniel Verkamp <drv@meta.com>, siddharth.priya@uwaterloo.ca
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 5:34=E2=80=AFAM Stefan Hajnoczi <stefanha@redhat.co=
m> wrote:
>
> On Wed, Dec 09, 2026 at 10:45:10AM -0600, Keiichi Watanabe wrote:
> > Hi everyone,
> >
> > We are announcing lean-virtio [1], an open-source, executable Lean 4
> > specification of OASIS VIRTIO 1.4 CS01. It currently covers
> > Split/Packed virtqueues, Modern PCI/MMIO transports, and
> > Console/Entropy devices, and we plan to expand coverage going forward.
> > We also publish a side-by-side HTML viewer [2] mapping the OASIS text
> > to Lean (no Lean installation required):
> >
> > Repo:   https://github.com/google/lean-virtio
> > Viewer: https://google.github.io/lean-virtio/
> >
> > We see three main benefits to this approach:
> >
> > 1. Improving spec clarity and correctness through formalization
> >    Formalizing the OASIS text in Lean surfaced 26 ambiguities,
>
> Does "surfaced" mean they became apparent to the author while writing
> Lean or is there some formalization that detected the missing read
> barrier?

It is a mix of both. Some items became clear while writing the Lean
model, and others came from the formalization itself: failed proofs,
counterexamples, or testing against the executable spec.

The missing read barrier is one of the latter. We modeled the
virtqueue memory ordering under RC11 and tried to prove that the driver
never reads a stale used ring entry or buffer. The proof only goes
through with a driver barrier between reading used idx and reading the
entry, and the spec does not require one. Without it, Lean gives a
concrete execution where the driver sees the new used idx but reads the
old buffer contents [1].

For reference, I sent a patch that adds the requirement [2].

[1] https://github.com/google/lean-virtio/blob/2436f70e7bc29f81b7d1dbba15a5=
162a71c9fdfe/LeanVirtio/Proofs/Virtqueue/Ordering/Split.lean#L259
[2] https://lore.kernel.org/virtio-comment/20261211055004.115165-1-hattorij=
@google.com/

Thanks,
Joe
