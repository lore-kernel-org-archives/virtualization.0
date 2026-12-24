Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115791;
	b=dPqF1UFK003tLCPBd1HKr/OLUszXsUITDSFxIVNsQ+9CXvFcZ9GScy8pinLeUdENaPkK
	 /0GjY3Z68wX2zk2JC4JbDOdNs92YLoMmeUpxNhWBmEez5YrXUwZJt3b8ixZC2cHwv7yUK
	 qnRz10HlxI4EWJeU+IQSxdP8+RTR7I56fsQCuUq9rz2qt70lcgQK8HraAGy0TjWkWNBJ6
	 md8t6Db2eBL5z4WAdAsAH9J9vK5sP3iTWNejYeHskMsZH76f0GNiKrBemq2Wpo2y3kzkF
	 iPCC6brHfH/3oxdiQBMw9UYkSvBxRwr7XERUlN7A7Y1HtssjhFSnB8Ycc4pioIPykBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115791;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3saf60IlrQrRJxW2qLc2AWUQLsSLOxpq+yol0pn8YI4=;
	b=xSrYD7YdBU4//5S8l2mXqnKZL5Kx8brPYqD/YpjP/E8Q4kjh0hJJzXj48qKg6I+kfPT+
	 AdOLLrLTDl/PRJtisxQ1qWO9a4J128oevOwFoYdN8ebYYwFik1zx+/G0e/FrpPDD7j01b
	 fXv/iRSn8YkKIMzH4hZPgW7M+pBkIP3l4LCpuhyjSMmml42MmDtggt6MYTTmKBplZcDiQ
	 e/a8OIoRI27jhd845Rn6NAsGPoIrS1YZWfM8Pp17tHqU0OSi2E+kxR4U32k8mlf3lbWcC
	 6uX1gDNQ6XRVyA3v53CD8qb4zKvKoSkSRyhRu8KaEEuWy5cxElMNCvFe90XAj1xzW6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnaiIsyG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D66606A31A
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 12:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnaiIsyG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21C3E1F000D9;
	Thu, 24 Dec 2026 12:36:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115791;
	bh=3saf60IlrQrRJxW2qLc2AWUQLsSLOxpq+yol0pn8YI4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dnaiIsyGdtmlE577wUwrdu3t6FCD7pMwHGe8CkbsU8M/Rpd3PiMXHGlZUn+KiDD6a
	 t101vfSSz4crmAZ016rvLCSyW5b2vcHCR/ImQMm+VVaJAPWN+Muml6c4z2hVfWPrhU
	 oWMTRMj9FriJAfs7P/Q9ivTWlncY7+y9fG/1BuHskmN+ogx4DJnj74T6H1acfx3T/f
	 fKEn8ax84W3960jRn70nJBlzi8qiFFJcvooVQlestgnTeNve7XHjFq/NcHWJ5ukhsx
	 00HuUbRGOIzgVWjQGeG8Un+lp8PORt2ndfCpQyM1/iTYVo6n71shwuMIaESub6xm1L
	 +oO5PlIp1xPUA==
Message-ID: <sashiko-outbox-287321@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtio-net: remove redundant ctx array in
 virtnet_find_vqs()
Reply-To: sashiko-reviews@lists.linux.dev
To: wangsinggg@126.com
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261224123306.848057-1-wangsinggg@126.com>
References: <20261224123306.848057-1-wangsinggg@126.com>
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
Date: Thu, 24 Dec 2026 12:36:30 +0000

> From: wangsong <wangsong01@kylinos.cn>
>=20
> The ctx array is never populated or read element-wise; it is only
> used as a non-NULL flag to decide whether to set vqs_info[].ctx for
> the RX queues. This is a leftover from the old find_vqs API which
> took a per-queue ctx array.
>=20
> Replace it with a stack bool to remove the pointless allocation, its
> -ENOMEM failure path and the err_ctx label.
>=20
> No functional change intended.
>=20
> Signed-off-by: wangsong <wangsong01@kylinos.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224123306.8480=
57-1-wangsinggg@126.com?part=3D1
