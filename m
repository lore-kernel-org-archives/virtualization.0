Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916630;
	b=a5WAWOjdjadV8embDo3frW3fWePsVQzQGEN1E2O0UUopI2RyuMdeR3DS2/jrrVsL9suM
	 MVXM4yy5dLD6pCM4eOVOAIsu5TTxEbqNpxLSWoWFvdifCYr42z1utDUFt6lQzkFJElepj
	 7AmXECtwr5uhb3cbrWVzRqZUOR6As9J//dhWFSjUsEV7t/lzQYsSjclA0e75k83tol9Wp
	 zeencFilkGtd/O75JPcOth2FkN8yfGbzBnoshaV2ojxMTTM4gyLz2As9k+GHYJfNt34pk
	 BvT30FvL2IqytFiCoZQUWwne6A4u/JQ962oX8RE5Hw5Z55QpQhPeLSimpOSURmX3JQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916630;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=HYPH1lLnIYqP1KtWGwuR+OcXbgT4nQulR9CUPqsb54w=;
	b=pS6js+SoVnnqLlSOzFzB2eqYb9JSMxMheIWpy7MWH77ZsGk8IYHPiIBqDpZxxbPDEG12
	 R9fv9CQgtIeDr/JqKgkswLblOEt/2GUezeCFowpcnBwcYWOEEq+v4jm4wRbs7PwemZXZS
	 kmpGSmIV7krasuijIbKRK1GQPzw47YostvKkmruhHSfoTGbywo7ofdRtkjtk1/bL7XwPc
	 EII1+wj0DWsxgUkvFkkgJpMZoj+H9JIXRbndV6rx8fPCLKfp8ic9LTmy40ildDn2Wx4iZ
	 JKbI81eLk7mUSFFW2Kcg+ylzN02Gaf6Ly8mwmpwBZn5HpcneM9Tb6LZCYzPpJRSjnXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0BLatbj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE26606A31C
	for <virtualization@lists.linux.dev>; Sun, 29 Nov 2026 01:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0BLatbj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4643E1F00896;
	Sun, 29 Nov 2026 01:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795916630;
	bh=HYPH1lLnIYqP1KtWGwuR+OcXbgT4nQulR9CUPqsb54w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S0BLatbj1IFnGbJPrAvnI0j4L57lIRo4SmmVeLNfZbXT+U+fmT8iz2vIGJ/RroTKP
	 B8FibpBHR2zm1T3AOs2H9WDfm+y9yPAzpZo0F2MxArNn/CUrAJhDrOoWx5UDn14u7m
	 MEPxuBeGTonaab6JAjoBLA8PZX1B0e2xrDiIKktMUxwQJy/H9TO0+pglC9Ay/wLQzY
	 P5yVZcDyan4ETHiX421YI7EzW4i33SsXrn+fpYP4p0vw1J8Y2hyMQVlrX9GlzSbP3k
	 6p6yx+z5d6vfaulNxTchduyQ2irLgO3dX/YtmIdTCJG2RakSwNdxqPenOhgySzkYrT
	 YQjffnCsBYG4A==
Message-ID: <sashiko-outbox-239210@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vduse: drop the stale v1 member from
 vduse_iotlb_entry_v2's doc
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261129014121.57356-1-ndokutovich@gmail.com>
References: <20261129014121.57356-1-ndokutovich@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 01:43:49 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

> The structure used to embed struct vduse_iotlb_entry as member v1.  The
> fields were flattened into vduse_iotlb_entry_v2 later, but the
> kernel-doc still lists @v1.
>=20
> Fixes: ebcff9dacaf2 ("vduse: avoid adding implicit padding")
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129014121.5735=
6-1-ndokutovich@gmail.com?part=3D1
