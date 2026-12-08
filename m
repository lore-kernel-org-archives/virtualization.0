Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710052;
	b=1DzpQGaXX5c+fPj5aDwYsrgaIMY6XGzXJASexmiBK/YVEiPth7KdYhIbUesThyKht94T
	 vmnjASp/JQWCXkC7Bv+zXsmMB0T/UhZ5nif57vVoLdbZhkwhq1DyiRqpVL6cbSSMDXK7o
	 l+v2IGuNQQP/HxiyOSXkP9nl2+qB9P10y5mB7BAHYt7FNFsIU18+3PUKU5WrLXGOwDHbV
	 mMke7OfBbeXTHNavBuY5duTGp2gjbzdpELiBHuCT/QwlwncIWemuB1n+GbSV9Jjtv+Ue3
	 HelckzRfVfj+18UtHdr7ZShzfkSB3VHKpPZO7hrKH81wVSjN8/Q5Z/0vdwpCr0Us/mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710052;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MqX3kDIvQi5yCu234ZOUwtvIePyvSWKXTXk5Hbroa9M=;
	b=ucIZSyyjWnU3EylX1oyoA1mGeOKtrMj0+GV9gII7y2NOLGUVW25Uvuegfu9pxZfAwk9G
	 QvL3FXpD+IXByAXY1UEZBpmbxBcZtPub6k295mlmIpAdJ7iq0HMijN+cV7U/XrwFX9/Qv
	 Tggyj4CaYFojRpPlD3Sz9B8ZRitJWgJgbmzoKXww4gzybMasy1r+Z5GZrhAzh9dBnfim3
	 NDcc/DE5F1MfDF8MmALa3jv1irKSNlbXylpfY3JktyfU71fKq1PLpFC9GaeAcb55kzVMZ
	 FNHScE+3GwWQXdvEiDRmx42u9+s9rPN5OMK6Cn64rKBRLyDY7GbWHdP7KwsoHIVLFjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjATkbHA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526E7606A31D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 06:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjATkbHA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B68D61F00936;
	Tue,  8 Dec 2026 06:07:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796710051;
	bh=MqX3kDIvQi5yCu234ZOUwtvIePyvSWKXTXk5Hbroa9M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hjATkbHAfbDfmt8GflOeFkWDscAibUCfSmJs3EotxwcEcEZ8X0zHiW9gPfGjIgmYd
	 HYq3H/RgJwLmG55kx3Be7evl44hGyo/Y6rSg1PU6b0ViCHv+u+2Pw46DtIN3r4LQCl
	 7cYUQ7dbPZrKuUTv6OUB7leAt0mJD+SHv/LagXGwuvQlobNTYShDU6rO6149tH2HPV
	 g+MrH8edyZaYbZjJ4CRAtli5R7LN7CXhM/Imr8s2cLjpcP4i79yjfL2+o3iEorkmBS
	 W3gO/OP2Uh8t62gSK+B29f15u1s6RUzJC5SxTlRVt+N8lxZT3Qro+2/0jI+Z2U9atx
	 q89bIJf7Akxtw==
Message-ID: <sashiko-outbox-255857@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 0/2] drm/virtio: avoid full uploads for rotating
 dumb buffers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aditya Tipre" <tipreaditya@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261208053029.14359-1-tipreaditya@gmail.com>
References: <20261208053029.14359-1-tipreaditya@gmail.com>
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
Date: Tue, 08 Dec 2026 06:07:31 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("drm/virtio: accumulate confirmed dumb-buffer damage"): 6
  potential issues (1 High, 2 Medium, 3 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208053029.1435=
9-1-tipreaditya@gmail.com
