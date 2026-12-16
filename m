Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447173;
	b=2ANoi1s+EDaMhUEKYRAsOYonnXUOUmX6hCA0x0+3yz3hwEFqzV/O/bKur2WsgMLyBnNR
	 D32I1ooHeATqnescAsFuzrotykXRphK2hia3BM8bPc6ie794YWLKxZ1rkZ4FBfesTHiSO
	 B4DGdcGpkpQssP3IBOfljoLvnSaLuour+7XxbuqUggd0YP/ym7crAZdRZSxhAnQwYOU12
	 m831vQlo1y7Uv+p0/JafCl57ZtlEwssq7bxtSSTMkiuxSYcEEI7yOCfsEBA5BrXLz8R1w
	 aqmgFrATXYbhCogHeOl2Z5yx6uVGx5Fth3OSmE6UYuppx5+d1IBWtIfgeRjgAPWdS1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447173;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9cGE2l+Hx7cbvrfIWYb5BgIaHob70fiGjtQVbPYX9NU=;
	b=lO/paIl/qJWjrN69tyfgCIz96kwFFPQmgpQnclawAWnzi38yhC8G30tpIm37mrwa25fv
	 7Qcv+BDikzeHnX93PzYXbYgly/KDah0/6EAAcgaCy9AF3cVynxmSzDn9zFdgSDEl2/TeW
	 DrwB5FehVAYf5RiBfM/+gHuB2Bcb98TQ/Ctmi15w7aDCQWKHIY/37slzSRFRAsaKCa2xL
	 3amPQGy12kubfRw1HFDMIznxFwnX3CpXio8qvdun4MRm8V5R08HVzfQk8/LBXwRsTEUKJ
	 vQEEiyRu0ivdhBZzw/IEF2Xvqyf1VmKsByI2koSRk/dI3zlb8XyZr53WMKn05s6Vsnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOydcRph;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EE5606A31D
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 18:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOydcRph
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 600251F00936;
	Wed, 16 Dec 2026 18:52:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447172;
	bh=9cGE2l+Hx7cbvrfIWYb5BgIaHob70fiGjtQVbPYX9NU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fOydcRph3B4QVIxKh0WcIO0eIWbaewJNzHuoYnHZEyrzCyFKb5fDyVzVgA9KLmX2b
	 NJqKYhkuPt5pM0N8x2/BJSaliW6i8CGWtczMfVBppoh/4pSZFDob5VsgCN5I59I4Ds
	 iJfBUu31bBUrBi5syunyeNB4V4KrQTKM1FL4eg+eHVuAledPMYqvgkmBe3wxDeHROs
	 imNp3+IqmSW7zn/XtJ35WsQl7yxsocqbr2a0H3QmtllezmMacVsw1U6xHx51byjawR
	 tFKC8gi9LR+Os4jJgFINdmrhifawwnwe1v4ej1CQ2JViXgl2eVAU61DWPy+2TEOQK5
	 PI4zN8tN9m+Qw==
Message-ID: <sashiko-outbox-273664@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/2] bitmap: add bitmap_empty_from() and
 bitmap_full_from()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alessio Maroni" <alessiomaroni0@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261216184008.10246-1-alessiomaroni0@gmail.com>
References: <20261216184008.10246-1-alessiomaroni0@gmail.com>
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
Date: Wed, 16 Dec 2026 18:52:51 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216184008.1024=
6-1-alessiomaroni0@gmail.com
