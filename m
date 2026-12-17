Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501482;
	b=xSHkyoXIWgHDomHlsv1oK8peIEHuk7inWD8y/jYky7CV65MZ82A131nYETV2UAACMJBC
	 r8Q5byjrX5xliK4IaDKGBNIlEU/Sa2YUbx6DL6Yf2JGfP94BzQFsKDbz3MGiMQz37WIti
	 Jh3TgtFsj3oiI1hWhCeZReh2ZG0kANS2Gora7G5K+R3M8srdJrychTYeWmE+wsBGYHe5S
	 jp3Uh/NMQ7HDqqjSsR+FxgXjNPBUoBuggv73qGJfR8p41lR9W6dafiY+lNfYOPy2SMhcb
	 afwi/WK/nvZ9TR2ro1pgAs2G6Jwxm+AcKV/C9Smmp2+GBNJ6v00vE+lRFJ53MSUeGOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501482;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gUaaES7tqJ4PjfQBCs2IAC3yWOgJ8TxiyHe50XFdbxo=;
	b=LFmO0rofIXMGwIc50ANQV2UWnXRUOKtXUimDj3APX8G8jZMt5ysiH3y8BXtLiHMrwj/H
	 QCyRn8R6kowgfHUQEcGzgtYvtS7OyA1HKWfEuS1axCCvKZAg/pO7BXe95quykZzz7Y48t
	 pcim3gQbwL1crtgMQAEzH/sLyP608nnxM/yzCC2lJ1WTVpjHJgR7jjbjthIalbN/JodWN
	 cLMjiviqNIaIz95fUUesPK0t2xpSf8IZD7g9I6Tegn7+UFSMjWeH69sNYyeMJuqhlv3qD
	 VlDjylDd9Zgr6DbLvVfotsLVtomAu0fNdCtlHP/giqRqEbyaOaajr0xFqEa2HEK/Hug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eL1vZTUO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F93606A32D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 09:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eL1vZTUO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6470C1F01565;
	Thu, 17 Dec 2026 09:58:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501482;
	bh=gUaaES7tqJ4PjfQBCs2IAC3yWOgJ8TxiyHe50XFdbxo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eL1vZTUOimCtarQ8nShv9HGa34vfAARthAPYWNhP4evN0UU8PE+zZ+/ytJrq21IYr
	 Dzdo58OOhkK9JUfgm3CmiBgR1kYYOm0Y4EeYyEFHS3sQxOjeam5qmYmz5wEu1FqkPt
	 V2+wX8lfw5pYNvapbTmX80SutQWjCWphqfbOrQwJBqfc5wxJCViZtzi5U5IvaZKIeE
	 MbAP8iZKlxJtxEh0VauIykgj/8vQ3OBItKY/XWruImjK/oGZ3r063yrTpHtugSUar1
	 PrgETqrjrNCUCb6hVv6+orJVZZKwbZKuUXJXjf8xODai+2QsUNhMWDqhK9OsP3c+z+
	 UmBMYTMUN6QyA==
Message-ID: <sashiko-outbox-274947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 0/2] drm/ci: remove rk3399 jobs and uprev mesa
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vignesh Raman" <vignesh.raman@collabora.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217094916.3260449-1-vignesh.raman@collabora.com>
References: <20261217094916.3260449-1-vignesh.raman@collabora.com>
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
Date: Thu, 17 Dec 2026 09:58:00 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("drm/ci: uprev mesa"): 1 potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217094916.3260=
449-1-vignesh.raman@collabora.com
