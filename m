Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797484286;
	b=azqN4Xvm6jJbYFacDc5UwOqhmIakhxkjfDXHKntCgsFxKC5LGzX/VXcy3kODO6tlNRV4
	 uxAxhPdeqHZkGxGJK0GzPJwEl8UrdIbyU5whW+YDWetalan3Dt46GJ5vfW3ZcBYEsL+vZ
	 NqyTH1a+Xg8GaprV/Rnh2Sd8Z9pusoM/De5aHTuKImPT+3ZA8U/yNEtB7/UVz/ZkmM6e6
	 b9MRYJ1odTSh4xe2lcWQBJ1/1uNb5sKNqVow6ojjslOmAZtgu6v74gibaAGv2AAfc6x+8
	 ku+n9g25BO2qqwA2OPvL5dxLm49bKTtsGqznQ6VB9FT4bstUwKfAB2/G+H33mOlGJuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=znDLX+wR4uAmST5/zCRacjCa1yHBDdLzZ/1O1H0eXeg=;
	b=AwcixrAN0IsdH6FhvbVBDi6HsyaUmEA16C6AKvtKBNI6HZgayn/OIDtPjzpMLwZ+ALft
	 UhqAjczf/sz+0H6y9PFjgon8+rBFYEv/H1GUSiAkqy00OTGpX+wy2+BNVaM5iB6dmf+hJ
	 N21MhS1sgYokaaGFXuXkf6s/2oJGEx5W3NH9O5eKCfJu25ndFEUwYPffAVj0BBjSsYEe5
	 /LohwMxVJLLGgaWU7g1o763u0QpY+gt4Yous6KsZ/c3q96JT9qrlwizZdV2v6qopB+SC6
	 isupDt8h9WlKyeNfKp2U1oh+V4Nq6q/9zUpBPFDY7TUoTt4reGlDxN7jj+VxZST+x2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ds0HoXQ2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E560606A326
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 05:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E560606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ds0HoXQ2
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c94d1ef71fso289467a12.2
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 21:11:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797484285; cv=none;
        d=google.com; s=arc-20260327;
        b=O6Nwu7rigIBc2EdkhFnnvrVmNYP64/Wb4gL45YGRr0jSCTe4t50nHnV8O7mqCpxfs0
         WyfRDH5cfRbUNZ+y8Hzz+tceL01rTLPLum6NltDdKh+FB2ZCqkdNqToNeb/7uLjI9p2G
         FgToDQD+90r9g+gtSDXkqZ70qPj9sADIxKkDh0pph6lJ+WQ3AhyOi+G90NhrrYsYCPxJ
         kmhHcAr07Q4zrAwpDIicZqWZ746zAbPAaXxbo0Dnho6BaoT+RJWScmUQj0fh8/SQWavu
         CMRxfKwwQZhvNiaZeSI1dbd6DDEzByPNTOLjXiD0tiofJGqd/wE00pvrxN5QU1JRUo6W
         owhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=znDLX+wR4uAmST5/zCRacjCa1yHBDdLzZ/1O1H0eXeg=;
        fh=/Lgi1Dj6EjKe0qnt+1L+oUFisx9w77wsKgt7emB/WHA=;
        b=U1BpF2IxU/p3NCxBTQWkX/KcYe0CpUl/Ro+sopbOrkr69mU8P5txUPAhr/EaT2UIB1
         TTJho+zm0KVd4oo8pIesN0/hks9s2++NRV6Qh/M9ayY1eKwqd4vExMHMXq4MrJ7WZu6h
         dRfO/UNXFnwXqV6Xdyb0GZbgU3GOXGG8bG2PZYR8aM5m4AUzlVs4oVoaL1z2ruHCpl1v
         Pvn5XXaZrcr760U9BdM8KyHlbHWAQmuCNuZ7BNACEGLZNEkUSHd2Ga/TwlgAUPxTp+TS
         ZfkytwjOozad76bOJ+zRo1hB6+rIoVAWSGFGgJuoHFrNZUBLd+T/EJ/s1sAfvZDOiNlC
         +aBw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797484285; x=1798089085; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=znDLX+wR4uAmST5/zCRacjCa1yHBDdLzZ/1O1H0eXeg=;
        b=ds0HoXQ265GfrXxXU6qN4rBSu+8HPyQGNiMi9kATK3fAtstz+f+YCGXUYzj6HK8rgL
         MAUWxpva42/XxKMEF2f16X3pIcAZTqOeXe133U/QC/GgGiPLPG+jOUEL5SX7sC+S9QAv
         RXA24vKQp0+X5cvMsrq8DRf1z2827o31swfFAPBM9UYfBWBXUiUp/oSMpthzU1fPrl8O
         yYHhx2hx2gbjQtBLJwEXL7oZbbvOM3uLhb6y1u3dRprP9+K+jX5fKvuRHYlPbWFAPsho
         DsoIfw6BN7N851YdHN3X+n6q9Z0CuSOOWGEJyUjaWm1f8eOElN5eBMcqKRHzyh3dJHFa
         7/DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484285; x=1798089085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=znDLX+wR4uAmST5/zCRacjCa1yHBDdLzZ/1O1H0eXeg=;
        b=JZFxrjAl/zjSJ4CR2lhoaY1GQ+d1E7ki9g2q2KPiXkFK6RVjP83By8rg87AyFPpNql
         QqlQYR5JZqgjZS3MdCFO/XUhsL767CVRjggSKcaIQ/l35QSPHsr34twIyNsdKizXPT1Y
         E9ssiKl+8xxSzPFoJ5ssqbR7wOD4w8Mr9DtkfpLZ+h+lFv4x7IPjfUl5UFAecg4GnZw6
         1g68T6/tlS+YAtlrgJQrPjrxrRcgKZU40NBYGc7UPCuUXazrM9JmUx63UVxBL7XT7bSr
         6mzmel4zWUK9pERwElSwngY+av1FN1Mj1Gys2VuDir3T0wfWUQ3pueRJtCfP2aZixlR6
         QfWQ==
X-Forwarded-Encrypted: i=1; AL+hErFg/7WE65yiBTW0ekTiEec65UU+qDMcZT0Q5TVciihWosuJk4oPamp1Ov2GG0vonsaHDPYMVZS2EuAt4KBGgw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHU17gn5yyEcMXAaY12j6vuD/Gz21JOuQLSadS7Y792xSvUEnBX
	Zsbal/3OWo7nWZMV+m4pv1mt9GWqffmmLU0G5eOqgATNhcbEyCr2r/JchCrYJ2ziWHElyNarh9a
	EF+i3ckC5bB2QaEKDzTUEvRRhftAr7Oo=
X-Gm-Gg: AZFdTZfwUG3TX1L57yov5RvNHLNNow+BvYddjPb11Vu0lr8U2YLfBK7//guXocI4l4y
	ka1vsVcPl3NGsP6YHKsQ7QY16BJfQSEqohj8x88ZnQCF7JzpFwO2X969tyrMnv7p2a864xmukMj
	yNsAYhoEWUSgFW98sFE2wvwUfFvPdr4cPHKPIYrP0gRKO6OMmaDZWBlEhJ+F4O7MwMXLOj3EQ0m
	g3fT+tT2bBf2EnQIjae1s36MfQ10yo1Ouet62IEFcKeV2hY2PGpiIGzaWjXHOuppQoWz038j3Pb
	gqCvmu6XLBep1ww+YYn/lcj193Ktct9Her9QbUNjS7h4JL3r2lFwj3tvrLAo4eRKUh4LzqVH+0q
	4A7bo6KTlRXMQgXjHC6yv1gfvnBn7uclhNJfu6IUFygY+QkDl75VNomosX7pRINnfYX7FZPC+b7
	MlYshlDuaxD7wc0l7UuRWddCBXpMGit0l+NYsSpGpbhozSqe0oEMbPPS0O48ebVZuelSHO6dEPK
	q5c1OTqcyL7dnBp7YnSMmu+MmEiLrU/WefbufnDf52KfbKZ2x2gCwLS09IWDvgT39Kk4FZl8SSL
	Eulj1YxvzZTWKXsNnR2O/eKdwfPhsdU=
X-Received: by 2002:a05:6402:450b:b0:6c4:4384:49f0 with SMTP id
 4fb4d7f45d1cf-6cb349b2505mr378095a12.13.1797484284815; Wed, 16 Dec 2026
 21:11:24 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20260312193717.12221-1-rosenp@gmail.com> <7jwgbrijeldghk44tdg2be5q7o7vuj5np3nlbl2pxuln6c7ll7@ntuquxxdnfmm>
 <CAD++jLnTJGt2YXo6ASXEjPPsMbrr+Mz3RKcCVeUpaWEMPm6DOQ@mail.gmail.com>
In-Reply-To: <CAD++jLnTJGt2YXo6ASXEjPPsMbrr+Mz3RKcCVeUpaWEMPm6DOQ@mail.gmail.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 16 Dec 2026 21:11:13 -0800
X-Gm-Features: Aa3M54og8V2MOI7wnOTfK4a4tCVxVilSVGgdmGodprgqTdqXnivP7TJ0Lbf5RaE
Message-ID: <CAKxU2N8ysWykVBcrwJ3s3vkKgv3M3b4THg1ihrfsA3pr1E8zdQ@mail.gmail.com>
Subject: Re: [PATCHv3] gpio: virtio: remove one kcalloc
To: Linus Walleij <linusw@kernel.org>
Cc: Viresh Kumar <viresh.kumar@linaro.org>, linux-gpio@vger.kernel.org, 
	"Enrico Weigelt, metux IT consult" <info@metux.net>, Viresh Kumar <vireshk@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	"open list:VIRTIO GPIO DRIVER" <virtualization@lists.linux.dev>, open list <linux-kernel@vger.kernel.org>, 
	"open list:KERNEL HARDENING (not covered by other areas):Keyword:b__counted_by(_le|_be)?b" <linux-hardening@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Mar 16, 2026 at 7:01=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Fri, Mar 13, 2026 at 7:09=E2=80=AFAM Viresh Kumar <viresh.kumar@linaro=
.org> wrote:
>
> > I wonder if it is worth it anymore. Why combining allocations is better=
 when we
> > are ending up using more memory ?
>
> For the same reason we are starting to use Rust in the kernel, despite
> it sometimes will take more memory essentially. __counted_by() enforce
> the same type of runtime size checks as Rust do on arrays.
There's no runtime checking of this. The variable is unused.
>
> Yours,
> Linus Walleij
