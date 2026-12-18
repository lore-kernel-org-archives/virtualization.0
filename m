Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583951;
	b=MsNWB9I1a8Ex9xo4T6230LRU/nY854Fp7BMWOogP0Oqu6XglAYJgyAFTzVYUrpiPzoQq
	 Mic0v0b4RSjiL1zZI29xFo3d9XVK8kmh26RPAo3Yyvc8UCdz7SgpBz5o7ngwXPMsN9M+n
	 Zyfh8cSz0aKd2i4cpNx/8ugQTHEQf2QE1tEtTi6R4+r0eTjU5m9j/+2IthAXWC9to0r6s
	 ELk0cettKAXktQNVelfFPQVs371EuxnKJLrzbVRqWSfz6eKzZojsmej8uafSkpa1vMnlA
	 axmNMxpMcwvd64K+tmoBAKrkSAh80EDel06MBj7Zo8WM8ZM14Lg2IAH5GG7B5eGv9YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583951;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=bu0TPQqQS1X7P79Li8xwOA1cYhP7MvpVotNl0qyvQrA=;
	b=qGFNUBWrQ8eDf/WlXprgF/3fgl+FfHrRWgUri4D9Jz1c4Tq8610WNaoCWRLol/D3K/yd
	 69jTqyBhqJeAOEegAlkU8JQmdWQp4JmoZZZvN19S47TnhN0+U73kTiGCZnCuVfKfGodaf
	 MA+UDTcw9Zb4m7cUd4SZmuDLF6oYFYoYuAcFsw5/JBGCRtfXRElwLpLjowYyn1SS8psTR
	 VUwCMAVw+U8YxXm67TUOLw+JMLmO2BkjGHTcLDDKC0Rb1pRuVyr6V7lyx8T94Ra+Gz3uS
	 gg19ObWYLSThUmN1VJ8K5MpzxSIk765Z1qtskQv1ITrMvkUo+JZiIgelEwSjGfyWiBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z144YgYE;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F5F606A32F
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 08:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0F5F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z144YgYE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797583949;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bu0TPQqQS1X7P79Li8xwOA1cYhP7MvpVotNl0qyvQrA=;
	b=Z144YgYER07cHhpP6upfWAv45AB7KGMTTZpkqoXtou7o5/Q+BRCDyxiXV0LRxbZ+qJPSPX
	7DnFLZgd1OXPtsEnXAn8srJ7ZTev54tSVJjvKfY7k/k5ZdAQOI8xVhO/tDok37W1U65E4n
	nZISb5G5ZTS0KPhKtXVP6Ha2CtmreXg=
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-321-QC-DVOi0O5Gx-SfHlWpelQ-1; Fri, 18 Dec 2026 08:52:27 +0000
X-MC-Unique: QC-DVOi0O5Gx-SfHlWpelQ-1
X-Mimecast-MFC-AGG-ID: QC-DVOi0O5Gx-SfHlWpelQ_1797583947
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b74d3a1521so30360697b3.2
        for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 00:52:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583947; x=1798188747;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bu0TPQqQS1X7P79Li8xwOA1cYhP7MvpVotNl0qyvQrA=;
        b=ao6ozt7pBuviflB3NJICK6zBry8pDOdL3s0+2imk4wOwuF3TZhqhFlY9IlyjvYBVhO
         23H8gv5DDWKCHsT++wOrMMbGMYwmEKbU9YtwPZklHQhneSnTRrffov44B5GzXfHwQqEp
         O3G9VsOgO9rCH8cL1YQ/FtwxiRG95+if5RDw/cAHh8JQ34I0UwdVDXy5tZSTDc/Bsm0h
         E7kG9QYLdu8uGZ6LcHETPoeM5LvZLUojzYY2LtKGaoUBxO8mYrXlXxtPSP5UBrAHrHO6
         bdPEYywjqzNr8WAETRF8VqwVE6DlXI8uZsL7khQVDuLxniEo+KKwJUdRYx/iJLF1axRl
         pTrw==
X-Forwarded-Encrypted: i=1; AL+hErGjyMq/bdWMV0fbEJMb0qia2vyDqwuKXmONpCf4R2QyA1C10YvaOekzqMxbJ/R7KMyGqYtgNwkBn6r6mTsPiQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHAaxI10YRIHNT8i03r7O3cQURg8kXegMGp4axBR7bXLcG/+pFJ
	37X41hWmQy0hFnl71I2bj/SLmQX7lFSHAtmMqFeCxsGeQ1Ubw0WmSCK20F+8FTvy2KYPcfSU4v0
	cAjuayJtNuqOs6Ap+rpeGJl8oNtvqJbIYTxWq38N8dn+wMgY3fR4kpTQvfnpMYL2dEcWaVX0xvR
	CNqYekf2DM8xTxrGd1KCybsX7Kg9cJw2b9Rs5L3QX1O1NkX6tE/fV2KA==
X-Gm-Gg: AZFdTZeO9MRFZoKFZNoJfBS3iPMT/L3nN8ibDFQ3FIuWZoP9xwRAFvTvwTU7QatFBZB
	c7Wbkh3fKSi4fSugKsqQp+Mz7Ti5TylBdIqJT1aISQBD0zlxgkp1P/llY6pAR9JdBKcLzEKRaJ9
	0PTG25rQTKLrlQ7PHocurX/g6ZVr+RLWzk9R21evrR9B1Qowf1UlnqkJMsPOLEEevZqMTWYhg2B
	eqcS+NVv/B2UMfFfa3cpJDlUpv8vKLYGYVmARq1a6qGZJTyf8MB+6/nJNPf69i/5VfB7A==
X-Received: by 2002:a05:690e:1301:b0:67d:c638:4a0e with SMTP id 956f58d0204a3-680bd377798mr2300384d50.2.1797583946615;
        Fri, 18 Dec 2026 00:52:26 -0800 (PST)
X-Received: by 2002:a05:690e:1301:b0:67d:c638:4a0e with SMTP id
 956f58d0204a3-680bd377798mr2300374d50.2.1797583946221; Fri, 18 Dec 2026
 00:52:26 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211142519.94248-1-bugs@stellman-greene.com>
In-Reply-To: <20261211142519.94248-1-bugs@stellman-greene.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Fri, 18 Dec 2026 09:51:49 +0100
X-Gm-Features: Aa3M54pZGOzXxi7pZyUlFtaS9Udc7Aoc8N1U7i49EpqQKc4AKwqK-VflVQaVYlQ
Message-ID: <CAJaqyWfSGLeL-8Ny=zk4SQeWdugjWSAt+jnCF0QTtLeLKQkghA@mail.gmail.com>
Subject: Re: [PATCH] vhost: log all IOTLB segments of used-ring writes
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5tnLLrnOF9g_PI0RDyG93-La92TDE2nD4O_prEpiS7I_1797583947
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 3:25=E2=80=AFPM Andrew Stellman
<bugs@stellman-greene.com> wrote:
>
> From: Andrew Stellman <astellman@stellman-greene.com>
>
> With a device IOTLB, log_used() stores the segment count from
> translate_desc() in ret and then reuses ret for each log_write_hva()
> result. The first successful call sets ret to 0 and ends the loop, so
> when dirty logging is on and a used-ring write spans more than one
> device-IOTLB mapping, only the first segment is marked in the dirty log.
>
> Keep the segment count in a separate variable.
>
> The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
> Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; both were reviewed by me.
>
> Fixes: cc5e71075947 ("vhost: log dirty page correctly")

Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!

> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
> ---
> Tested on mainline b3b75d4f18c4 (after 7.4-rc6) in arm64 QEMU with
> KASAN: with dirty logging on and a used-ring write split across two
> IOTLB mappings, the second page was written but its dirty bit stayed
> clear before the change and was set after it.
>
> A reproducer is available on request.
>

Can it be added to the vhost tests?

>  drivers/vhost/vhost.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index 241a2e2a6e24..2fa4e8a46a41 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
> @@ -2625,17 +2625,17 @@ static int log_write_hva(struct vhost_virtqueue *=
vq, u64 hva, u64 len)
>  static int log_used(struct vhost_virtqueue *vq, u64 used_offset, u64 len=
)
>  {
>         struct iovec *iov =3D vq->log_iov;
> -       int i, ret;
> +       int i, n, ret;
>
>         if (!vq->iotlb)
>                 return log_write(vq->log_base, vq->log_addr + used_offset=
, len);
>
> -       ret =3D translate_desc(vq, (uintptr_t)vq->used + used_offset,
> -                            len, iov, 64, VHOST_ACCESS_WO);
> -       if (ret < 0)
> -               return ret;
> +       n =3D translate_desc(vq, (uintptr_t)vq->used + used_offset,
> +                          len, iov, 64, VHOST_ACCESS_WO);
> +       if (n < 0)
> +               return n;
>
> -       for (i =3D 0; i < ret; i++) {
> +       for (i =3D 0; i < n; i++) {
>                 ret =3D log_write_hva(vq, (uintptr_t)iov[i].iov_base,
>                                     iov[i].iov_len);
>                 if (ret)
> --
> 2.53.0
>
>
