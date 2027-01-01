Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798812970;
	b=k/Ne9/NstzSRNjos6j42p4vD8eoCJ8a6PqQvTuhTe3Y5rlKSHVe8Qci5X19KcAnAPIYU
	 UIZ4IZ8oiTpOLJFKnOFgJw4RYovxY8TFraDrakLjt3B5EA1HVU58A4U7olg4l2ixNYdRW
	 /QFW7DLukJjK5uE/iM7eFzmro2ZnI2hZdBiKO8eCQkPW+4pd7A5ZaS7kdmQGjy3+4fFq1
	 b8PMG6zAS45U9tgTwdapKIT3Nbu41LI6b1ex1com7sBVyv3z4guHgRC5x8lZRVI6La5yd
	 pWd2h+uuUUaLlMVCREy797U6A3cHZUU4pDGUEWDBc3LSPTl6ICCGZNGpLuv2Bg/Rn6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TAc1hrfxurT/od5MkmzaJC0XW9EM1gc+8jkconJsSwc=;
	b=z3T6KLogzmvnXHUf9Mz4ttKDj1QStfTVP5eEO/dqYHpISRioM0DpZIiqGfe7/iH6Fn68
	 M0OdNmOH0DHzFEyd3U/YRQ2Ej4Rr3J4A54W5lXfwMm+iCMSkLXn0vdjneiXiPorTBMMb5
	 N0daVqUrePkgoVBhBMHZqlD3OorMlUwFqgERlXkNLjpJtx4vMAIBRIJTgg5khWMRjDhAd
	 v2lwOPavniMCEF8Dh57EITTZeMuBkNGlmqN2atBiUvJrEfbHGt5Hd6851Yjk1FfErAJGi
	 p99Vkn32uofrDm7tZml0n3W/z/PVaNaaqf0bZkejoRRHZ4RN+2ZGyeygPq1IGUSNTgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cFOq/uBU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 928B4606A688
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 14:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 928B4606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cFOq/uBU
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-93a40a9a01aso1174315185a.0
        for <virtualization@lists.linux.dev>; Fri, 01 Jan 2027 06:16:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798812969; cv=none;
        d=google.com; s=arc-20260327;
        b=o7IKh015AQZ2ys/sD9gwOq7mx1TH3xnMZ7LiIrSlG7+Q7fzcV+Lvie17OPfrPCvaGm
         ZLBFmfKQnXS2KbF35g9CW8OqNzpCpbFAq2I6YkPRc55l/vVVUy125yIDr+oZuhmuRyC9
         Tt6UawaLldcRNApHgajr8FE39rTz3d0jLNayJ9WP3IXhOm5EX+jazePCk84jryAddvpt
         NHcokeuNfRGlsTZsSVFDWyEu9AlOViiKjh2IDbsNsyOW6XqbMoofpGvvCaT9fMQwf3rg
         h86kVezLj8C9a8X7nLmRBAhuA4AHqsQuuI9KIZHbgF4Fi6m1ur/4j1HCV7Czd42z9QvA
         HVaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TAc1hrfxurT/od5MkmzaJC0XW9EM1gc+8jkconJsSwc=;
        fh=vRsTGMHUGR1RNLyMmxyGExy7+bNeL9okCPveIjxu5tQ=;
        b=Cv3cMHibGt3U14bHMox2ZQzN4IX96eXoBZryI34UbHZH+gBAxHmTItCenCl58zdDJx
         VOh2O2fFScieytj+IHa0eJBjk8jBV0PEhVOVo0dpbK7CPZ/Lv04JM6EDhVBJ3mE1uBHZ
         qHamFlg74a8nEcYbgL0mRg24VgJBLIYHKpYnvYwhqxoQ/QLy3e5585D++jNKcPK3MP3w
         4NFVieEGbzT3T9FuojI9uZWZju26x8n/Jj1ztc0uWDOg3d4ucexNWQkkJap2KIIRCQmS
         KuyJAwP2FEBhqOl8Ql3mN3Kl+SdmxjOD1ZlUjVQUeMiimmxInSxrVOwdW/4GIwXSWI9f
         d1Xg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812969; x=1799417769; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TAc1hrfxurT/od5MkmzaJC0XW9EM1gc+8jkconJsSwc=;
        b=cFOq/uBU5RnkA7czrujEBohZSFEM1CP3gLUQIlZozEP7EKAmYrHR5W04VIe4o649Qk
         /qYbGQ47bcBHEJlMutfaVeNOW3phYfY+tQc4oTm810aJo2wQgOJ88AdwavJO1F5tDS9K
         JLcMolaPjjFIZMtoATDCFPOeXDFF9wtuDskLnVVk9qlRwHc0inxChaQmWjsEeefaPU41
         b4YOu9BAG5ZlxerCy0552HQ2EmO4u1Q9vqiLFJRCNn3Dwq9GKvpXCT6BUOlE6+BVe9Eq
         +jguMkeoXXlQksA6I/fcrlvaJkcWqmLu7dxlHcukePHz+CvGJTqJBAiXAwW8QcTFI23h
         l+3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812969; x=1799417769;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TAc1hrfxurT/od5MkmzaJC0XW9EM1gc+8jkconJsSwc=;
        b=oljwPGJxqgwqSWQjMIw4IocHDy1Kwdh3jRbpddmHi82qywqp/e5BaUFooAweQABJpH
         p52qZEzYnzPsQ8ervIUSK2QAzX7J8beV7XIfCNahey0/+LFWINrvJcVVrcWJsfbGvmhn
         dXpjD8N2Lhi9s62EDCVDcpuFoQFh4CHeVjsEhxDw+0BkBwkUgoi7oo4253o71Xz40z/W
         id/F2EbkV4Cg5NwEkm1cmp5umepzPqHKrSjDJ4F1s4FU042m/hkk3JEiocGTAk9DuQ77
         7BWtWy/sh757DX5VdS/SQnDoTJ4UTMJSJuUnc1OkFPgxn89H8RRZDlZ7r4nu6Z7kpsBL
         MfzA==
X-Forwarded-Encrypted: i=1; AL+hErGlCSuAaxVTgXoqS2AtqE9PQjlAxgjFYeSxC+vD9Lz/8LRVLolWOxrSUvyMSld88yy6POUGKDJMoCasihYhXg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE//bQUXGJ+chs3jhdtVtPngh1ZFGBQHJx8EcXQ9M/Mri2ye4As
	kmMGsyw0awtjVNVpsFuS7aYsGtcjA3tSapPYtT1WWxQZNkZgh9aOBF0IKPQ7PnHq0+OYdi8kss+
	SkjTzjCPP9H23a7srhquFLxxlaJGX3kw=
X-Gm-Gg: AZFdTZf7E+IB5Ebaijt/O3SvpuvAARxWO/pB+9t2+CXdM1ibxaxRIgcmM5JJ3GqiJ1m
	cP7TyfscOuds1KsFSt6qWAmTtVg8a7wXIz8RR7qhd8rrvojQmpepD8UbIjg81CU3n2n4eo+u3Bq
	TF0hBmxFAP22UIBA/Amz9C8KrLACGJkMYYqrGi5OdXurvjqTu6IWw3X9cdFSkAM7QXmalOWKXlB
	470QoZ2nAFa/1rJtuAouUfNElJo2I+X68ULLz+GpyfvrE3Jzwhq8FAIgv5Xx2zw6T67BQVr0Ztp
	Ab6YMepp8Wvgm56JKoeWhqGHWB06N7VZVoGRT7MfwAnpElOI9IWSFZvEAHk3jqCRItTfRmU5BNM
	KJze3j7ypn5qLUFNQhHHkIK9sW1N1FeRiPQci2tEq2GvSSlVRSKunRfHw0w==
X-Received: by 2002:a05:620a:458a:b0:94a:9a16:e3e6 with SMTP id
 af79cd13be357-9562bf080bemr5972194285a.26.1798812969296; Fri, 01 Jan 2027
 06:16:09 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20270101134009.45637-1-physicalmtea@gmail.com> <179881116186.3287.4729949477106795643@kernel.org>
In-Reply-To: <179881116186.3287.4729949477106795643@kernel.org>
From: Jia Jia <physicalmtea@gmail.com>
Date: Fri, 1 Jan 2027 22:15:33 +0800
X-Gm-Features: Aa3M54qVqlpUgPdqbYR9Rgb5H8J-hK5FVOOxspiqrjxeWyAUtAOPUng2IXtADDc
Message-ID: <CAJwVaMJDQ-UkRCi1nbviJS8H8JTO-+3rQxzh9DQoAcpAY1m97A@mail.gmail.com>
Subject: Re: [PATCH net] vsock/virtio: trim consumed offset bytes in read_skb()
To: netdev-bot+sinfo@kernel.org
Cc: Stefano Garzarella <sgarzare@osdev.it>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev, 
	kvm@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Yes, I reproduced this via /dev/vhost-vsock on next-20260925.
 (KASAN doesn't detect this kind of data duplication)

As described in the commit message, I sent 100 bytes, read 40, then
added the receiving socket to a sockmap with an SK_PASS verdict
program. After sending one more byte to trigger the callback, I
received 101 bytes instead of 61. The 40 bytes already read were
delivered again.

Thanks
