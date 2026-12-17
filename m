Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543012;
	b=ltw92J/sxz6P8qP6PfPGK48NLqY6kCTq+Vl99dnam44AvBvxjgpcmZw8TxSXiCkTY+M1
	 LVG3HOHdu+odviw/ny4zefoZRtksKz4R3o/MYg9BCAkBSOL+7WhWUl5upyRkcalKhcY4l
	 EinnJ60Z5KUny9BXu4sshoYeKwIpMeLnonSTHFH0j7TPBfsa1fXK8Lr5bI+faO319+lLI
	 J9hyKCeInbtlrNUNkvzV72o5sF6jjgi8d7YlCq8/lMySlM1wFAftANMdp4r8sxqzKOxoU
	 VMhIr9sqoy9FM1xmiWDAMhzTtB7e8WDYQehVyb7YUQp4BAmgd1/z1VB/6REMIRgOZrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543012;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L5r7O7cZV8NB0iEA87cuU9PpaE69VqiM7fLNMBSOAdQ=;
	b=whVs1onG0ynCaLVZSzcaHELmplGgIhYJ39VUFesivNx9MWDsX276AQJxd1G8sffChTv8
	 Y3UaBipjYReuLTB3S81ByGpgxGQBuCO7b8qCWao5Gllg4M3nj75TwrV96slRKdCq8JIQV
	 5arSA00j2x85ecA3I1HWdd3ZohgfP/ICesz7EBbDTfdTw52eYVS+XEqoEDIIxGjq64Xmn
	 T2KHiaLQQZ2uWrvAS4bwfElzxsZ3KZ6zWqMtnSpa3tHJOQF1D+tb/o46XrMq7ISJ1fVUu
	 MIx+BC3YVYLJ6zuxZFZ/F2PTxKn4iV4iKbw7hzC46dKHvruqgwq94fPEtnsT32KX30w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1wHU4rL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98894606A32C;
	Thu, 17 Dec 2026 21:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1wHU4rL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E3371F000D9;
	Thu, 17 Dec 2026 21:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797543012;
	bh=L5r7O7cZV8NB0iEA87cuU9PpaE69VqiM7fLNMBSOAdQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W1wHU4rLS1/JPNZOrPK6o6Pz0e6OT3h+y7ZaWAezSM8AqUazwvOcA0t05raB19Iyu
	 gL376CjBODnDpH4xZwhPKiZWt3Xvoxe0y0G5J1yRS4tQsciaTW+GuYVEqX38T0iYys
	 UGdRs+gz+Fv9QIfOj30tapJCAG0BComS/aBaEcvTGhdHyFpGaTa3gPI8+cIIPjFOm+
	 ULZfTqvwqh2miLLUkucM9UWMZxZIX18iK6YOnzFHYzJZeaDDQMsu6ydexw5wkuFPRW
	 JYgCdP5Ec4HecWo80HXK4ko4qBdTfHZ1BqWk5ck/5stU/VSJAu4Vz1dd8Ft6ZLWURG
	 OZA14kjay+vjA==
Message-ID: <sashiko-outbox-276243@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vhost: fix potential used ring corruption during
 migration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konstantin Shkolnyy" <kshk@linux.ibm.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261216212859.455176-1-kshk@linux.ibm.com>
References: <20261216212859.455176-1-kshk@linux.ibm.com>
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
Date: Thu, 17 Dec 2026 21:30:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vhost: Fixes trailer cites wrong commit for log_used() loop bug
--

commit 8c2c266c4cef88bb7da4e82bd44bad595090130f
Author: Konstantin Shkolnyy <kshk@linux.ibm.com>

> vhost: fix potential used ring corruption during migration
>
> The loop in log_used() always does only 1 iteration because
> successful log_write_hva() overwrites the loop limit with 0.
>
> Introduce a dedicated variable to store the loop limit.
>
> Fixes: 816db7663565 ("vhost: correctly check the return value of translat=
e_desc() in log_used()")
> Signed-off-by: Konstantin Shkolnyy <kshk@linux.ibm.com>

[Severity: Low]
Should the Fixes: tag point to cc5e71075947 ("vhost: log dirty page
correctly") instead?

Commit 816db7663565 ("vhost: correctly check the return value of
translate_desc() in log_used()") only fixed the error check after
translate_desc(), making the loop reachable.  Reusing ret for both the
iovec count and log_write_hva() was introduced earlier:

  Fixes: cc5e71075947 ("vhost: log dirty page correctly")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216212859.4551=
76-1-kshk@linux.ibm.com?part=3D1
