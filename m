Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797263181;
	b=1gLgB0JzNeylTbWgGOTrWLXDGexOu+zd44ADO6jGupifk9Slc/YMo/NpkZVchqVSYVwt
	 veKaG5nrJ1xdbJdPOGXahxV9qV/jXFilWhAil1V3ddrKh43wWy9LrJlmHAvhN0hM7HBFA
	 2jQBlgOgRsm3dPMtnjKirZRX5QqIBfkcjZor6A7Lk4HUKz3jvV0FEHYuePnsE/XHMBlwp
	 wKW/hZRiQcFMd1QcVpBq0uymO2vMYG4btOW8TgF4BFMi5YG1VmNxUiQHSmovJ363TEwTQ
	 lNIj4BzU/bWOTQN0pBcR9wQCqK3gqBpY6A40RUCEZv0BNTNkmwY915ymVtqCuV74Yqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=oO7PeGpZBjCY2DwWVGkT0SCf1tueZ178irWddqtVUVg=;
	b=xEqKkoffru402d7EhBJ9kw5y/3+4krkgqNwfXl9+Eqsl7Uyd1Zv/vnIC1p6j2jP83Uwc
	 34Eqwla36TY5yUl/V/UR0FraVWgn7ODoqusYwEQivhCkRJWIV/16/kPHYjx1cwVyfyFAg
	 qaP8VbwqZ+Pg7Cf5amn1fX3fMH3tzo7DiTq6BDz7+QbsWZENuqtJD9OvAdDmz6gdOBw8g
	 EVHjsZuUQK0Ub85HjOYm/sbLHMJkPMF9HVu3gGHhOKW74529XfiZWxTXmAV2GiYy2hMeF
	 G/CvOfyAZ0KWnwpehn7XVPa1M1DIOknIWVYY0dKSFp4vn3Hwte7mLoyM+bYz8I5+PWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g1uBWe/9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84443606A33F
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 15:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84443606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1uBWe/9
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a2dca7d39so784116eec.0
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 07:46:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797263181; cv=none;
        d=google.com; s=arc-20260327;
        b=Fbji4ufAxinIVbd0dtZKWB8Yf97644rbDyqsLbOckqgYKA7hQxnvwyNfAZ/qlVufI4
         lkcjqXxVG23RFY+Tkz4jjDiua7PKlXol/CvGPP1DVaqLGpuokEJVSQxQnIvOMoosY8S9
         rsGVYhFLALxr3tHp2sqrw3BCZIcwRqFVfNTcxD7MIrgeqk0FGXD5YqXzde0S9x86rHIQ
         /VTTOsOd20hBNYut/rlelMj9mKl/OlIP7wjaY7mxfu5JLvTvorwA4Q93AfKgpjHp+WLF
         7XZcStvQRmKGjrad7Jtc70CDLgnEhFhEfN6+jlowKUGCzwjJobvvW21AwwIWdD7yxqLk
         xXsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=oO7PeGpZBjCY2DwWVGkT0SCf1tueZ178irWddqtVUVg=;
        fh=w20w4yPQXCd5TxsU6dlxHp1VnwoDKRBN0s2UmwNe0Ks=;
        b=U2gsPQsRp4V3KDjEJ/kZqKahRWw9702vCXYpbYlwO7KWCffjU5QANYIQYt8q1mcfBD
         9thPugw1FgiLNQmQ8aJlPZABRcvLHgdeBp5I+dm8Qppv9tPF86yZoUO+BaHTafGk99CY
         DWUDkZXEKsWvI5Un1krjN7YRyY5x9IMNru5tk/G8JehmGDCFjJDycdix0TlkUYbFyZbX
         0aPZ1GEeRKZWCTpLbVon4PdHdBNZlcnNTSFdUO/VJBv1vS1Vigs//QYeGfwDmqYPBHbK
         XzSWzQP7sPYBNUlprd8V6N8ZG0FYEKnBWARg14l8jDQTeFdpmqEcTLYLYPNtJ7ivVl7a
         TDEA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797263181; x=1797867981; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oO7PeGpZBjCY2DwWVGkT0SCf1tueZ178irWddqtVUVg=;
        b=g1uBWe/9cnVjAoDA5q1ajo0EjjiUfgmHZx41px1ZHdsYMIDMg/Kvv5zoHu49v85a+p
         NURUGnGfNNVhpwJ5YAVT7vp//2myxw18XL5OuWsWK+G55tDOVbe5a/2tIuklAetCHhAC
         9hZ2IeLQ6lZrQ6cL0MbKKQHkSr1kWtHqhOCEnLt0Neu6/trWiyIEnq447nks1EsC/gs7
         EZrUw+XNocWjuH+DT/1KY4nqnItobYGt3+cPaU1pYT9VGlXobIMbRPVq5yw5muup1iTi
         3/lDXGF+Lnz4yl/o+osa2h+FxZ+KEReudKYFtIJtLjWu0AJ6xZ2zH05lZ4dRWtMscI4l
         DFhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263181; x=1797867981;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oO7PeGpZBjCY2DwWVGkT0SCf1tueZ178irWddqtVUVg=;
        b=UGaNTIHk5lkN3iEpY3t1hf6CSXLkDS6F9L6J+KeAIsdpgxDRLe80ArnrcplTRI9P4G
         YVszg4LCzOJMigMwzoiChaf2mQVL9mN0c0Bf2KRMlEqxxUFlATjamVuMR5w0BasRCqaU
         wVWmTKp+oADDSwKgYDawJ3jeh+rLx9b377kXqQsO8CYOtmVqt01C5Loh4DRJiPplY372
         KZFS7rVZRfU0B2vPELQjB33FXq8TzsZUJPUFiAQOltWcXel/0Cz4vnTwhFrvhK3iVQKC
         xSJLUfyELWLaiQvqm5FLfyp+aODhDG8j6ECNNFly1AYShMjqRClWyTuRZkkZX0yGGN+Z
         Ys2w==
X-Forwarded-Encrypted: i=1; AL+hErHTCs064wB8vbDg28GoSJQri/hfl9sjyGXqE7kMYezy+tomOvdleQBWGC3kLTT3pQ0ngRJPFoEhwFj9ZwpIow==@lists.linux.dev
X-Gm-Message-State: AB4q+uHhajidpBmFxJpsIEIZQ2v1j845Rj/kwVM+gXqK9jD62ZagDyCm
	mE3ppwXB+zgOvtQ2qum+0SKLcZlVzX2rxAOENbyC9P3luaKzI2rsV0c2Wc9fTem9j/Pb37XJnzS
	gvdiRQJ0jBz/tRrzceXwwWhwxitNaXe8=
X-Gm-Gg: AZFdTZeAKtwoKC7EputJrgLZ8yln63yFmU8MJ7A1y138wRO136SVjwQjYSCPXbkyTxE
	z0Vfy7q6d871zoh317fEqV8NuLSsz51EmKbAoczW2wBfKQz0R4IKfTicDbkcoMVOSlcELUHtKAK
	CPraDuRuuWYcTSzmzmUUVw3K8fYYCzGwV3JSq1qp99NgLUgLQWmjeEsiXihUmd73ZhdmQPdLxMp
	9TNAXD8ZOfMRepvGTGkLtgMIbGszNMEAuWblBsEwcMffCimddxvwGOLlROi2Co3bpZM/YiqX0mc
	JrhGK50fMkHalqMnjQszOAZF0Wx9h5icgprmC7mNYoWtB0fG1YharGVaS6o+CWFwMeCUazr7l8Y
	5k6bBcMUvgFDuYsEJcvhNs3LssvfjrFn0Ids3
X-Received: by 2002:a05:7301:650c:b0:389:eacf:dc26 with SMTP id
 5a478bee46e88-389fc99a7a8mr8094131eec.36.1797263180357; Mon, 14 Dec 2026
 07:46:20 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261213063656.1523948-2-oss.patchbox@gmail.com> <h3bb5squuu3r5ohcxuphyngzw2mh3e3c6xogs4msjacibilrrp@qqfjef4qceer>
In-Reply-To: <h3bb5squuu3r5ohcxuphyngzw2mh3e3c6xogs4msjacibilrrp@qqfjef4qceer>
From: Yuho Choi <oss.patchbox@gmail.com>
Date: Mon, 14 Dec 2026 10:46:08 -0500
X-Gm-Features: Aa3M54pmaTQNnU-1d-stpE8k68KojYtb7YnFLAaLi_Bd1mmzoCG6v89H_BfeFJw
Message-ID: <CAGG=RgAF0Fhwf=7383fO7YUSmAKHuBcax8r5Ju8nUAVjTyg2xA@mail.gmail.com>
Subject: Re: [PATCH] gpio: virtio: use the virtqueue passed to the event callback
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: "Enrico Weigelt, metux IT consult" <info@metux.net>, Viresh Kumar <vireshk@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 04:21, Bartosz Golaszewski <brgl@kernel.org> wrote:
> What are these dependencies? You don't mention them at all in this
> email. They are in other subsystems. You need to make sure there's
> an immutable branch containing them I can pull or resend your patch once
> they're upstream.
>
> In general: please always describe dependencies of your patches.

Sorry, that was my bad. There are no dependencies. I made the patch
from a local branch that had unrelated fixes and git format-patch --base
listed them. This patch does not need any of them.
