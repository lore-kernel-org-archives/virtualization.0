Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181541;
	b=FGqFn6YCIvF+OZNPjRTxKtyUEvwYjhTs5GZjE3r/p7FNfz4+Na/mnhwnrEVWrFnYcTIP
	 szvxEwlla/SZBJkt6h1GyUnAQjFIB80cod6x/ffJ4H0FeUqSTXfso1vTETawqYZJltPd1
	 arGkv4a5P5OyzzMlOxBk23xZ0VH1zMBpSQQTwbgTiA2x3Av1WunwfIfy8fGE7NibCaSAc
	 FjsmFwfM/C1jw4K87bTZSQkWKeAkxr5wOrE/H/CltJxRv6DlVD7OaHME6xfFEkejYhS1I
	 s0A124dRtc0XrWPNIkD17c6tYWQ4LVNTwcvG7Zwk8rGdVqPXQTn1TAnMCSk+PyYtxeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181541;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jcR53M+UjKg/jd78e16VokI0GCcxUu0bR8rsoHxrQ5I=;
	b=im5GmEkcyHmVsYzYFJg1nSIyvtGBV+ZbBiydTHL28knrF8K8eZ6tFTFWwh/CCDSFHTDO
	 iwaHxpPCLXdMlhpACnkbK2gMjnPxLdSP3Z/c0Kwri5CMdCIEz1s/OYZXUVpMCmMtNJdwG
	 1oRKlpY0iFgPn8VsBFR578FGITOXw3NZFEQwYnI/bCRasKzB/ibqS7n+y72jhxOrvyjRh
	 87aDahCjqf1Jq8/NTxZ4SfJhTMkhURZ+X70HjJRAUd6+KTGIHfPS4m4Q2I8szy/NyeyKC
	 2bH5XW3SxxJ2mwFmNGUDS/9Alxe1zH+KyliyARC31hKq+D2tRMbc6k4iir+PEhrF+4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPQi2yei;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D980F606A31D
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 17:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPQi2yei
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A4B91F00936;
	Sun, 13 Dec 2026 17:05:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181541;
	bh=jcR53M+UjKg/jd78e16VokI0GCcxUu0bR8rsoHxrQ5I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fPQi2yeipn6N45C//+YozmEHH1HDkXdMyk+/K7YEFYy318ClTRzf3sm5F6tFZVq1B
	 AS0N2ln685EdbMBCY3sFLAmhrKfdz8hKpT0b1JtA2UegzFKKs+61Oc/Xa6DLiWU4xO
	 xeEMKqaq2+V/BfGrgMUM5+RgoEZclir9LOp9NWA2oLNs14LazCsull8UJnhzHaEThN
	 XSTguAn1tHmbJxe+0gskPfD9wIxhm/9mgVa0xcdHR3hwXRLvPCK1HtpHFD5dizcObC
	 AVNea+d9tyHEL/hUndDRP/KlA2M47iIOjw9pt3cmK3SC6H3LQkE7g1fSNFJXctQ40H
	 5lZe/ICtQW35w==
Message-ID: <sashiko-outbox-267031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/2] bitmap: add bitmap_empty_from() and
 bitmap_full_from()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alessio Maroni" <alessiomaroni0@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261213165818.8642-1-alessiomaroni0@gmail.com>
References: <20261213165818.8642-1-alessiomaroni0@gmail.com>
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
Date: Sun, 13 Dec 2026 17:05:41 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213165818.8642=
-1-alessiomaroni0@gmail.com
