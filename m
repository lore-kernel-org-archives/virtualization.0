Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797546717;
	b=tzLIznLqjS/rtDrg2v4ha7reSjd4BDvs8/yfi+dIy1xx3MCypjl+q70sLTWstOUglts0
	 hlRud/PN79ZrJQoPZNTlyuvZOeVimnSIs60IDXjDz2pwmCVRdNvSXKrOql9RIsg7h+bVd
	 FwnuYGSvAXrlAZgqN1HLfKvxUFK31hwJz5hwN+biEzJQsencfIz/abFUokRNs7couApWB
	 bwrsQ2d2RLYgrfqkdHzNdtRSJKFV1sczlOyGJaRfyqcdqGHwFqTxWIptzsqPQPg7ZoNJa
	 /8xKeiOS/n/Fg3VCIgn/P5z1enOZ4gKSkyL+1A5dX9nKalQlhMZTmp6YXUiHzR7auSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LOqjcuo+N3PnUE32edMYfLuaY5aAhHJEkXx9zKnHviw=;
	b=cJX5PoDWWrHzptXgZ3WHPy0lbveRuFfChWVjRwHfAd2QMXwkeyu/TEsq1OXy4DCey4fb
	 BPDa8v9SO1sRPF35Z5I6d0wIH7IxJdCJn6MbR8YQfmJUYG8jfBPHGl+fXN9u3+AkH7muU
	 nAy0e67aWNPC/FTD0ZMoLtMhxhbsFFTqIOjoDGZibvsXnd6LdgEDkpnhItHVaPWncusL6
	 VKpZTgWC2sJ4JI1JtnjymhYElARxS455ZE2ey9NxFvRmNquSZNW8RDW6ibiXAEtmXDoOW
	 QnTrNcJgJw0XzfHCzEXYVNY6xx2Hpo6DF/kQd04lWyd0gxKQlHME1O1Xzp2mDPZp/Rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXeskn0k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5571A606A323
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 22:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5571A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXeskn0k
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso1783634eec.1
        for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 14:31:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797546716; cv=none;
        d=google.com; s=arc-20260327;
        b=HIBp97W3oehx7stFEn8sYo4qAE0YMWvnKMsSk/PIQFrhAHfBN7WtAdYXGspYRClQVY
         r+/26gQ7wPCsmDW/gk61LSdjikdN2gBaJ/UlikkSDAdN9nOuLEgFNUHqB91L/lvQKaXD
         MPAsAYhXqcWwE4sPaP7jUyojK5qIjLFdr3Qrldk42ddiHLtRKrdzulM7CXS2Gyr2umwg
         Zrd77XAbjnSkS/CjB2UtubMgJFdxTKj7nFLScrH6e/j8vYSqddpoAzU8+2qaURGos02M
         hCrfIFGloCCliqSnDYBQgwVayGzgobHPd8sHeGnievYKNyiclJgRUq5MJEk04s6FP5iq
         bJvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LOqjcuo+N3PnUE32edMYfLuaY5aAhHJEkXx9zKnHviw=;
        fh=wnnqLEtYKjXdyqbvy7dNmvytyICPUS1YRU8s1i9MxJ4=;
        b=XNefzrVyjBQwRDgDMU9VFAJ5aaqCz0SZulz6S0rc9xWghb9IvrFXl/e3QgMHAWQTlM
         vzGOmXum1oRr5VbUt48eUD5k/eU/bnXrJoYaJfI218pUH8wJSFg/T1YrQfOHsdBRN65q
         2IVOeu9zTMq7J0oigwkFgJes4/ttdeQkX2Ek6WRDgMt9J2kKMsJ/3ry4SGapkvWfCWY3
         Z/a8zCEBhx7amSCOCx+e27GTfEzBZY6jx/igVTR51CZ2NsQcBBkwpCQ1rnhUVl12kPye
         WhXbqSF+01adhOSrr4W3O6vxuUr/5cAAImXl9jyn4xKtg8UtqBpLnwJPRjK0FJSHbr9t
         tytQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797546716; x=1798151516; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LOqjcuo+N3PnUE32edMYfLuaY5aAhHJEkXx9zKnHviw=;
        b=zXeskn0k3wa8VYTVHOfhXi+1kc9ISGYOfGUprDAK4fPP1izjVLqID1dR7RAE2Ty8U2
         FulMz3i+dLAp3DCJp06uLgQRM2rs91lZyQXsW9fibsBtFib0eO6/67SBv9VN2q7iOVSc
         MOrkBW4Up2TfJy+zk+lp2YIJqPYx9U8RErP/5so4jaLXPNSobbhow9T1FobpdQoNnmmH
         Hj1LudDVqYfbfPuRU1idzI0ZQZX55FLBfL8GrTAqUb/BT2T/J7BzA6yp6uXpwGPe4db1
         F2E2Gc1HLO0Q5TJTMgvYm5LCiWgmuyhpL49cYf+Pl0lwjyO4d18viG/Z6DDXrOpSKoAA
         y9NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546716; x=1798151516;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LOqjcuo+N3PnUE32edMYfLuaY5aAhHJEkXx9zKnHviw=;
        b=xkw5Q5urvI8be9UFAU0v+vBtGKW2FDv5wqZNIFSXkp6aOVccqAWyuQLKGHhwHTYZ9f
         FHs7L8TwwY8H3D1eFMThJRU+ckum9i0VnN0Uhp7YqAJrXGNUr7FR6k/nTeoTmcVDlbOG
         03BdM7fAfwrDkUCuhrly7X+kx69/CTx7HcYMLF2eJKrmx0cEaH2XrKPEU8mKVR6mVF/Q
         NmV52lad8Md8zsT3ga6maP3XDeVWyJeUO6AeC+jqceblXXsShcB2UqTmzXT09QPnCyfx
         x5ivY11dEVdXO2RDUmdxBYcp6cFoFDLag7Te3O7wjC4tv+qwsPfmod+eBxeiWB7jqs9O
         HHHA==
X-Forwarded-Encrypted: i=1; AL+hErFTV+bX1IBHvNRiY54to988vmBPAKcUN/RYM6/ZqpUZHSO9j2itCpqU2WC9ptT00Smp5cxx1TCS+Rb9jD0hYw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEfmdwBKhWKQPZBu+mL0T95MbS/9Zup8Yqjzd/8qndmYDHoOknM
	4jLym2Kh8100DWXK2642ArBnxXrIkaVLFpY+egGZ8YXYGCVjvhrzltFiwbMcg4khkHIuSP9oC9G
	N0ZnHuB/05ELf5zr1esi4cU0K6CC7t7A=
X-Gm-Gg: AZFdTZdOuxb/uLg7+1aR0LOGhxVZcp0yUyhWyyip42MJmma3+pa7k9cZPEvoScaks6W
	QrT0AiowK/QuHhY4t1et0zmMFFiZmF7kcObbIZNSpYMDCwehPFn4gSMMZmkQB0Lhf0YATRbgDRy
	LQUJ/cmSM4EHXgOAR7BqsJFT9tZ8k+SR1JMpdRrxLYBWrC128xZihlPTx9BePS+8jAIk3Od15wf
	KvO65LQ0g9Nk4s8aJGC8ecCsF4FimiMqy1PWag4zt6CZd817QVLiY1KIQY5gvypb0AYVYmbJUrZ
	oKx0r1VmZcz54D44h3cM9OlEZc2BCKdLYWEgOeD33rZJ5Qz8RDxea+UUcS73pbe29skImNlHsBN
	qa7r8W+tVc10lskqqMQebyqIWJAkNXVMmkdfXWF5OPecaNPWGdKxWFUE6fQ==
X-Received: by 2002:a05:7300:cd93:b0:386:b429:fe0 with SMTP id
 5a478bee46e88-38a725c3ac6mr3968135eec.16.1797546716349; Thu, 17 Dec 2026
 14:31:56 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261213063400.1522688-2-oss.patchbox@gmail.com> <ayPBxr2b7C0olw8S@gondor.apana.org.au>
In-Reply-To: <ayPBxr2b7C0olw8S@gondor.apana.org.au>
From: Yuho Choi <oss.patchbox@gmail.com>
Date: Thu, 17 Dec 2026 17:31:44 -0500
X-Gm-Features: Aa3M54rRB46s3iruJ7O8wBH2IjNtlZimD39fmGWWlnFVmly6HXAZPO2C28uQmr8
Message-ID: <CAGG=RgD7TW5wcAksyrz=WORWqsX_V5vxczuRunV+6fjXHFYFxA@mail.gmail.com>
Subject: Re: [PATCH] hwrng: virtio - use the virtqueue passed to random_recv_done()
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Olivia Mackall <olivia@selenic.com>, Laurent Vivier <lvivier@redhat.com>, 
	virtualization@lists.linux.dev, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 17 Dec 2026 at 06:04, Herbert Xu <herbert@gondor.apana.org.au> wrot=
e:
> >       /* We can get spurious callbacks, e.g. shared IRQs + virtio_pci. =
*/
> > -     if (!virtqueue_get_buf(vi->vq, &len))
> > +     if (!virtqueue_get_buf(vq, &len))
>
> How about adding a NULL check on vi->vq and treating this as a
> spurious callback?
>
>         if (!vi->vq)
>                 return;
>
> Who knows the host may be trying something funny on us.

Thank you for the review!
Your NULL check prevented the crash in my test. It leaves the used-ring ent=
ry
pending. Using the callback=E2=80=99s vq lets the existing ring code valida=
te the entry
and report an error if it=E2=80=99s invalid.

Would you be OK with keeping vq for that reason? I'll also drop the stray
prerequisite-patch-id line in v2.

Thanks,
Yuho
