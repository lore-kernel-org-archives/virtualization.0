Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798447195;
	b=2HKm78Y1EbrqspxrTJqTMMHO4FZs01Cy/uZH+TbqRH7Dg+ESd+sVYzMs9/TwVgECctZl
	 OygJ4UoWz7FIenYhLlftUAiacY6NNCVs0DtD9/qP+WypeMBJUJOaB9Harh25OWst1Jm/w
	 8R+Ui62vILgtdukuUpixNkcj8orylibtWumR4lzLjOuNMRlfE2gu+TIt0357Wj5a4tZk6
	 +dnBetoLvem8YkIAvvK0GJxXQR8zjvSMeWSZcYd8YAXNpmxnuIjz9Hix3Ot7mB6OCINCe
	 zCc2H/ypHgi2+aB+EdjEvkycqqYumdrkz8EHg04JKAdcGBukhQk2bEeFrmuLeIGaaCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4CzQbdUfs4YXURF4c2uT1FjYe+gsaem1NGI8gSasjPM=;
	b=elCvccqThl8MHp2mIVIhIhEf1a0vbVyjin6/oRN+XCURG1JiEuCg4ypfUDOp6utVKL5r
	 i+ppwK12ArsuTC9PERtGwKSE2Pw3k4bi0o74tmVQUsVCIL2I6CWAuiC7mqKvdYAyRnqlT
	 bKKuyyTEmL5YtosB0sdRj2KNSpv3XVASZoD+w8I2h27DFn1Dnsl16v6ed8us1IUAYP/xu
	 yvFOwg/r2+2neLsodyUo2R/EVTW3qhgg/74/Q7AVNGhBSYfAdTDVFjQi4j06gpzJO6EDx
	 RSFVsBoes6vd8PPKSM35+oDvQTQJxkA/jVXW/kwWGV7BO9LRO/eHIWnGptvXjAheB3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5URjuhg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2577606A682
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 08:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2577606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5URjuhg
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b92245c36dso37594137b3.3
        for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 00:39:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798447194; cv=none;
        d=google.com; s=arc-20260327;
        b=heZSoNQYMP71ZjTagiajXzM86yHqZ12uGEjVPh49pdTix0dROI9U1hxQgkcfuNnZv3
         0vqHaPp3JJ4MAq01WqZO7mNce2h5jJ08zyt/YusNsha277p9u89aXucj390XA57Q1Y9y
         eb+AsFrgB15WQ/nn/H8C+P4pWNSEqiBiMV9XAc+Zd5zpzd4n+aqaaNxftHH6TAy8s6Xn
         vwRy9mmd9uLOjbAK/B0V2uXsCwB/+bAYxZEOyBchHeuc7d013XDQ4RmfJtVKTNUOgQTT
         wXKHONbUBsYIL4BBN5AMkRzIM4fNZV7v2xfFef6Yzl7ZF+7FqVDOVrXHIfLNYSxW+AFk
         bI0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4CzQbdUfs4YXURF4c2uT1FjYe+gsaem1NGI8gSasjPM=;
        fh=3c+rsNfq6pU5Q0d9Dq49Wfggrven77+tepxIh1zYSlk=;
        b=j1nPZj245daHe4oE6u6zxHf3rW6elIaWeMCZUsSBChJUFFRxqxcs5vOOuBqNxxtCP9
         +2H3p5p7G/GFe/zWfvUvyo9p1sVyjPUfu+s04k0dnaUDqUt/Xn5nbIpxUB2+APenAirX
         J2+OfzJuo3sx0PZk7nfYQmQt2nwNShZtYhMqz8M8ddV07Hj2APVY2Ie0zVyD2cFL0/K3
         SQt190MaHgaxfdeU37r8I6lHGSTxwMaqOmYK2VkF2XRA7anXHg3tRvAcCClYMDojowDi
         imOntG1wQ0Aqqirz0RJKYmYBC9Lql83X+0/yHqny17qUfg3nxjY0/dZYUpwG9Vno1Dpa
         m8sg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798447194; x=1799051994; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4CzQbdUfs4YXURF4c2uT1FjYe+gsaem1NGI8gSasjPM=;
        b=g5URjuhgzpoO+blr9gvZTgZtdSfiIs3ojmdRHtEAvHRSpvP+GpQEAPnncVEElBUIxR
         LaJ5seeOd3RfyEUaP5bMagpkwDGLblT+dcm83A7xBffYnVhzWIw2JFq6geiqeEZMZj02
         aI2qKxA0vfHDz1KJycMIzoYCsgsiO22Iju9iVMtgQgsOQBbWcGYO1o1n/fu956Pw3q8o
         GibIlnp83kgvbe8OUEHl8orXjRCJci4SslYZN9OrtaZGvyYw/QuveODDyd8E41lhp2P9
         0OqBoJ8rUXrf7gbYS6bEokw0TdGR33bgL5R6ATwlyoF/hxHgHhIZIbEvrLe332XVMs+/
         p60g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447194; x=1799051994;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4CzQbdUfs4YXURF4c2uT1FjYe+gsaem1NGI8gSasjPM=;
        b=w/Ofyf1Rl8IlHvQfN++ZDu2qUHi/LVw3wcPNVOwP2gL+Ioh2VZpp4YWrSgolUa5ioY
         eAQc6a6MdYjsEuVA3lDr//1F8ght2RJXdWFcL5ZC4U3u0vK+DD8wz91suO2cVDqrN4yk
         VHqoK28Js1yG8gZHad6fyXrM4SKiEi2hMNVacrX5icLn3MemVlny79kHRb3pQ2VUSsoa
         jUqx4XTPh1U98bEwvi+dDR/F0Og9ybegadZDz1tlX1Ts72brq5Avj+RMJancLodi1ZRd
         9rfXmgnQmMAeq/9nDo6EPYx3lV7DjXdpCPl1Op0UDh2HyV77YR71inEv+XZ6dGy+EPJ8
         MC/Q==
X-Gm-Message-State: AB4q+uEcl2e31nHp+H2etiBthNUP/ar7j7UodsC7VAWhqSjOBmcEeUQ4
	mQuogccrlUwE2h8WW/2U/GRA+StyRHjMxZGxN9j2J3nijoeNYlBnkaQVDH7XxvIEwS0mMWCj5bv
	jMSmNSGQuvouMTBBi8SmYITd8EtQv624=
X-Gm-Gg: AZFdTZfHea7afexaGRMhEYm1gJ+VPVk2CSZm+p8MjRxoUAjrXiUKUpmYuvs9ogNgVcS
	qUDbcRjaCNRz+I3oopoozS1xg9EgqsKgHlRN0cBkzt0660LXxqyHCFyo2Q36vOYCyDNQQlkUmOw
	ov3CjtUgK9xqx4XZNtiJQ0qKgcvIt+r8qLVcbQImzAEiuac0F6udpNOyfXDofeHChP8qITgZQGQ
	ghmL4et3ySk7n3q2t2holaPQ0jeX7y9028QLlNZ1+jhsZ8lL8n+tpI1d3hqG809J4760Eb56l2q
	AhMTto+4/Io5JaIHftiLmAK+RnHatFj05sQWn5SyB2/Pr3ikuGGo+TQHTNDEActHyeP7fE3EvxN
	H8bq2b4/OdoCDMRXur6Tva44pVAes5pEnXLXhpX6s1l/iybg/0giIK0A3mpxAl7lVCL/uZrOOcJ
	DZHJdo4zzzFtcQxlA=
X-Received: by 2002:a05:690c:13:b0:8b5:f48f:5d6d with SMTP id
 00721157ae682-8b9193a83f1mr60945077b3.56.1798447193746; Mon, 28 Dec 2026
 00:39:53 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227171446.1873479-3-bestswngs@gmail.com> <sashiko-outbox-289699@kernel.org>
In-Reply-To: <sashiko-outbox-289699@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Mon, 28 Dec 2026 16:39:17 +0800
X-Gm-Features: Aa3M54qNWdiQA5AN8gODoXWHEUr-FUrvFp6RenCKilvKuSyuyZs_BABve46tMLc
Message-ID: <CANgPUi2AvLVABpDM=_sa5QaicHDzqgkCVYtCMrp1UM-gtb0u8g@mail.gmail.com>
Subject: Re: [PATCH] ALSA: virtio: skip PCM-less entries in virtsnd_pcm_build_devs()
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev, linux-sound@vger.kernel.org, 
	"Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:23=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] ALSA: virtio: malformed Signed-off-by trailer missing closing
>   angle bracket
> --
>
> commit f2ad3db9e16c268d435d51e87b34bec71df177f5
> Author: Weiming Shi <bestswngs@gmail.com>
>
> > ALSA: virtio: skip PCM-less entries in virtsnd_pcm_build_devs()
> >
> > virtsnd_chmap_parse_cfg() calls virtsnd_pcm_find_or_create() for each
> > channel map's hda_fn_nid. When a device reports at least one PCM
> > substream on one functional group node ID and a channel map on another
> > node ID without PCM substreams, snd->pcm_list contains a virtio_pcm
> > entry with zero substreams.
> >
> > The first loop of virtsnd_pcm_build_devs() skips entries with no
> > substreams and leaves vpcm->pcm NULL, but the final loop lacks that
> > check and passes vpcm->pcm to snd_pcm_set_managed_buffer_all(), causing
> > a NULL pointer dereference in preallocate_pages_for_all() during
> > virtsnd_probe():
> >
> >   KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7=
]
> >   RIP: 0010:snd_pcm_set_managed_buffer_all (sound/core/pcm_memory.c:404=
)
> >   Call Trace:
> >    virtsnd_pcm_build_devs (sound/virtio/virtio_pcm.c:489)
> >    virtsnd_probe (sound/virtio/virtio_card.c:244)
> >    virtio_dev_probe (drivers/virtio/virtio.c:349)
> >    really_probe (drivers/base/dd.c:637 drivers/base/dd.c:715)
> >
> > Skip entries with a NULL vpcm->pcm in the final loop of
> > virtsnd_pcm_build_devs(), matching virtsnd_chmap_build_devs().
> >
> > Found with an LLM-assisted code review and reproduced in QEMU; fix and
> > changelog drafted with AI assistance and build-tested.
> >
> > Fixes: 29b96bf50ba9 ("ALSA: virtio: build PCM devices and substream har=
dware descriptors")
> > Cc: stable@vger.kernel.org
> > Reported-by: <co+705c4b84e2357b9d@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com
>
> [Severity: High]
> The Signed-off-by trailer is missing the closing '>' on the email address=
,
> which fails Developer Certificate of Origin trailer validation.  It shoul=
d
> be:
>
>   Signed-off-by: Weiming Shi <bestswngs@gmail.com>
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227171446.18=
73479-3-bestswngs@gmail.com?part=3D1


Sorry for missing the closing '>'.
I'll fix the Signed-off-by trailer and send v2.

Best regards,
Weiming Shi
