Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051626;
	b=TaRPhI/Jw2JMx2Q9UlHYuQZrtGYhY8h0/kTKfYBG8NXkaBSjVPL83A/cJIpi8VSzwr9/
	 zWiEWRJVs2GL1LZfN6rM7F2uGPJ0jK+psqoV/x9MSYlA01fviHL2qTdWJTXhrNqo7gZoX
	 ApszrKiFp1sHm5t4KWf5/zdm+jbhJ+KwAPyCowA02iaR0+JiRJv+iO7p2yQogR/Dn73Xm
	 lH2sT+DZ+zMmRBG/NGwWllxGiwlx31yf0NXKs4mbCvpHnzg28phnFWm+1Duscv8Jy0RMS
	 ExXqBwLhofsqUoQ2XDi2+pyNO1UNo3af03RmG9Eo/uu7Czj+xIDWvf8kQCk9Y3xwFPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051626;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sk0Fx8QdDC1JhYXABXziEGjPHhBeIKUEq+2s5K/598g=;
	b=Le53WZv2J11B4FcJniyHNsYj3cWDFlFuYGGRPU0jPjCJMboqf9ej4Aq28jJnmVx28Rr7
	 TuoL5ZZNNfBzcZHAVT8UyiU0I30o8zGTjopltd4UWwCpksZWRJk8D0d5FUDBijiZskBLT
	 5ETLm0XsUa5YsFNlsXVQ5cal0e1zyXuB/TJAH1FnuaaQKJCUgyuM8KlCU0CXQx5qVpL18
	 uvosw6589e+bWT9ly0qUdeOwhZJBzUBRi/b9ToYe5I15oLlgOjK+sRZYIJuijc6yR3Tmg
	 26taWSpJxi8IctFfi4FdiVsttsalyLvbKENzkl6kAis2NUCIOK/dbtepP+MZOBdOMCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsyhtQoR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDFA606A31A
	for <virtualization@lists.linux.dev>; Sat, 12 Dec 2026 05:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsyhtQoR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31E8A1F00936;
	Sat, 12 Dec 2026 05:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797051625;
	bh=sk0Fx8QdDC1JhYXABXziEGjPHhBeIKUEq+2s5K/598g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XsyhtQoRWMbSqjBWpN79v574J4GTm0iS8/TH3k28rCWTmzmnH4yfShoGraSN7MRVP
	 vVuJeSpKFIo/yCNQOWPZySLnoosbReq/Jv97yWSFKvEih3v9thCgIGI/gvvvofZ5M0
	 pRduUlWZ7tX2OESgrUeUHTPREuv6CrbhHZQxNnKE/ss9sbqbh2PGgyqmkw9may/pNa
	 zZ8iKUZLkQwbBKguJhJDlJEFvFAV5c6PWCCH0/1XTuFSpaS1OCNZdoB4fLeK6lUsxp
	 xOyXn4GeZr+spXcAOWAZq8pMIKtTYLFjFEDWEPdZrLNvLW54Esy6AqLALI54sVlE0a
	 LbIaGcIsR3pQw==
Message-ID: <sashiko-outbox-265044@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 0/2] virtio_net: restore the receive filters on
 resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com>
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com>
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
Date: Sat, 12 Dec 2026 05:00:24 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("virtio_net: restore the VLAN filter table on resume"): 3
  potential issues (3 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211045934.3948=
-1-yanhaishuang@cmss.chinamobile.com
