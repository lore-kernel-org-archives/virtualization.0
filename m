Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543165;
	b=qutD85/ZsEs6jEorybNS8GS57T3907wnMKElWbiF9maQKWCrvx/HDwQoaW3g+aOIMpfZ
	 C/OvMZ5JJNarwIvF8/mzFvMXAQjnGwwCVVZKenCdZWlkhNFnP5UhHojQAgHMWgO64tsVa
	 ZAVg0bWu/SRz//BCf7fv0xenUyr1yK7rbdJv0DMZ7oOYP55Qvg4ynD81H8ZGtdkomio/2
	 lfpXEoaIycjBZOPMjtTOJkC3R6Mv9Ze7hSMgqJIoP1WKe28oQZa9N+TZ2Jo+mQsAgcqcZ
	 ByAvcQIcOCzDG/BNach8gmvXJvlAh4SNwiaKBcrfDgnoqPCrImFA/FiAaM5cw8TbXJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543165;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VMtSXh+rckrfrxSgpGzqFoFVAmVuyOwM7Ja9VdNb/po=;
	b=vKLqdSAgeXhWsAqTk64Xyaw/JCMPN2BE6fKlEOnf3v6hHaMmWSYJ3QFWRS4jTJBOyvdf
	 3VftAD5I/oSIuXb+q1btbfjcTjS9+O19D/fN64xiRWfRflXDTWxkmP8EqvpeKDY4mx4Uw
	 oiP+3NesasS7P8Q0DUuKO4n1dcc7/BFeRU1D3dVpWKONJUWWGyrJUJm1M+pE63Ct9VEqG
	 pOpPOWxtICdRGJ5v6Cg6KsZWzs5sbwpY05HPES32I01lddxQx8ZuB2WFM8BSk2O91ZMuZ
	 9iJ9m/GlRSH+ZmLhwpGvaOU4ERqZAGDozY2K6jKJ3bdVhmVVy1HmUpGFvwp4pXMNsgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+BwSmq5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F4D606A31D;
	Thu, 17 Dec 2026 21:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+BwSmq5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6DB61F000D9;
	Thu, 17 Dec 2026 21:32:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797543164;
	bh=VMtSXh+rckrfrxSgpGzqFoFVAmVuyOwM7Ja9VdNb/po=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K+BwSmq5qYaLg4hSP1FFOiX+tTJ9WuJWLlREIz0//T5XC+o3RXj0hWtfDknei4AZK
	 QgG2LVzV+4IZU294ZhYSQhNUK8f9c26azCFRymOqbEKlaVn5vtgBjAotgugQAxRgtG
	 /9VkqfatNzeg7rEWnSdef/1+d9ED6sEE/0mUb44PTb6eLllpVwedbPT3YBo7vz0VQE
	 EbuIF34qYLJMdWAfpiXlXf7WUz8Mqs91mwBoIwagq28y9omYP2gwrMOhec21cxMPyp
	 P8DtDBjmCvfVnMyfvRexjKcEH9/P70Q2WhRoxPqxYeU3oxX99cFDqLo7TWCz2EvOgp
	 mlQk5PXhZPPBg==
Message-ID: <sashiko-outbox-276253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vhost: properly report invalid HVA in dirty page
 logging
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konstantin Shkolnyy" <kshk@linux.ibm.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261216213207.455768-1-kshk@linux.ibm.com>
References: <20261216213207.455768-1-kshk@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:32:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] vhost: log_write_hva() still misses leading and interior
  unmapped HVA gaps
--

commit bdb623014c2ec02d5cc62f2098cbd3a6e436ab9a
Author: Konstantin Shkolnyy <kshk@linux.ibm.com>

vhost: properly report invalid HVA in dirty page logging

This commit moves the hit flag inside the while (len) loop in
log_write_hva() so it is cleared at the start of each iteration.

> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index 241a2e2a6e248..5f8c5df01218d 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
> @@ -2589,9 +2589,10 @@ static int log_write_hva(struct vhost_virtqueue *v=
q, u64 hva, u64 len)
>  	struct vhost_iotlb_map *u;
>  	u64 start, end, l, min;
>  	int r;
> -	bool hit =3D false;
> =20
>  	while (len) {
> +		bool hit =3D false;
> +
>  		min =3D len;
>  		/* More than one GPAs can be mapped into a single HVA. So
>  		 * iterate all possible umems here to be safe.

[Severity: Medium]
Does clearing hit per iteration still miss leading and interior unmapped
HVA gaps?

The inner loop accepts any mapping that overlaps anywhere in
[hva, hva - 1 + len], even when u->addr > hva and the current hva itself
is unmapped:

drivers/vhost/vhost.c:log_write_hva() {
    ...
		list_for_each_entry(u, &umem->list, link) {
			if (u->addr > hva - 1 + len ||
			    u->addr - 1 + u->size < hva)
				continue;
			start =3D max(u->addr, hva);
			end =3D min(u->addr - 1 + u->size, hva - 1 + len);
			l =3D end - start + 1;
			...
			hit =3D true;
			min =3D min(l, min);
		}

		if (!hit)
			return -EFAULT;

		len -=3D min;
		hva +=3D min;
    ...
}

For example, if umem maps [0x1000, 0x1fff] and [0x3000, 0x3fff],
log_write_hva(vq, 0x1000, 0x3000) reaches hva =3D 0x2000, len =3D 0x2000 on
the second iteration.  The second mapping overlaps [0x2000, 0x3fff], so
hit becomes true, hva skips the hole, and the call returns 0.

A leading unmapped gap is missed the same way.  To catch unmapped HVAs at
any position, each iteration needs at least one mapping covering the
current hva (u->addr <=3D hva && u->addr - 1 + u->size >=3D hva) to set hit,
advancing only across the covered prefix.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216213207.4557=
68-1-kshk@linux.ibm.com?part=3D1
