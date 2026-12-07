Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650701;
	b=IBddyrLcwk0nidPlaB/R6wbIheoy+xyenmGj3ortK8+HtlmTl4juyekr7SQQFqF5+qx1
	 93PpKooasJdywvsjOmOg5tLdc7OjZwW7NI89LxjVqQBJMVfD9DDemP260IVm7Eh0c9KFT
	 YTPvSxutnD6zO36xFwSs2PsvX7b9Eqpp1+WG4id4ZZf1h7OVzkJhgkT/csX7DoW+i2n1/
	 mfAUSP2JeDmXHvHPPri6os2U8Xu4bOEvtaSjPyZq1C9BqGUIyAM+dnkPqC7Szv0pBArxK
	 DXjtXK+0Y2OpzTScziCrKIiPSYKBezf2x9goY3V3SQ3QFhjLogzyKSJ7vA2gliJS2Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650701;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=y99dSUzrWXWkEUUQUFlBuATua0WU6bKQpIDCouVc/p4=;
	b=SA14IpYgezt6eRt/xy/XzShPnGPFWl8sJYxXWEAb6cI8CHVFOXE2DUnG7c9YL7fFViih
	 m4ILV6xRzNdTM8BFglXTSw8Nv6PaXWMn6q9gxQyPvGMmfqfG0984b+Tcs5JzaNc9ZltgA
	 gJO9SUlnQK88Kq6dd8efqm98PSgc9MMcL4vg0KPXsDrw3U9/GDRvdU8GSrE4igKFIUaVG
	 z/PDZAWjO3+4vpbaFXbQACIPT+pK6lccbN4Mb+alrJ+h2RMDFeYks+SwGFWd+ClvECvJX
	 QfMGZtX8ubddH219Im6ZZss36a4jd0zkTKjrR1Fa8z9eYPHafB9cf/BtTNhWvGqqDZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cib2LYhO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0D7606A687
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 13:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cib2LYhO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BB681F00A1F;
	Mon,  7 Dec 2026 13:38:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650701;
	bh=y99dSUzrWXWkEUUQUFlBuATua0WU6bKQpIDCouVc/p4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cib2LYhOVxEQZsbB8l2O0cKOMKF4VEw9ZPl/kyEtGCdK+1QVDmuW37ihCGfRREjuA
	 GeVXPDwzOiO3oSg1dBc08wHq/GWVr/qLKvmigZIRgmyKtA9mpN8q1j7xWTBzTc+XFc
	 wcFF4hprRgk3p6RyRYWdwi32sg5mr9eTRw5LzZ3rWdtXTGJcyIwO4I6fPIXmOe7AP0
	 9IQDNf/GEIv0NDGj+649FvS9hHEmR9jtSeYxN2Cxo7tDis0x3f70Dud+lq8IUo4Icq
	 Vxd5Rk5hufNFoHrIXKxWJ8flLXp+JXhMU1zD6SjGQD/JhJMbGYL2oGYw8xqZKkq8fc
	 zmRLVE8p43ohA==
Message-ID: <sashiko-outbox-254154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 0/2] vhost_net: do not spin on TX errors that a
 retry cannot fix
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>
References: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:38:20 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("vhost_net: drop TX packets with a bad header in the..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206132636.1725=
0-1-yanhaishuang@cmss.chinamobile.com
