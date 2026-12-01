Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148841;
	b=PnxvT/hjfiLu40ml5Q+ayGtcOys2BHr7Fb6hhp3ZBGFHKzlxd2JsqkF++lknB6Pw6r0E
	 zbG+vFEKuRDvBNNwMeEoRwHWp9ZmrDaRtpG8b002x8DK50HTBMHQCJGguqgVXkQ/Je7av
	 AFgLKsXny85OcH3kpzxxGceY9NjCk2Snrj+Mk0vBX+4p0olszyIcF17ffqbeW4oBqZfwa
	 DHq1Eg1j8qQogRZysIK7Qh7vA0zEOmfJ9rYs8VoyDNuS06f2LeKs3F+z2DTAtFo1dwrQf
	 vSj9HnOGJAAa61yTUR3fft9YcCgfk/wAhVdydREp+3r2DYVD2lnIY9AmqtBJf7AaEag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=vaBu4VEAIfivVqc3TCy95/BxnulQe78vj+i9g+M6qwk=;
	b=Oge1n1LTuHcDsZ2E3P9R3XbrDOGmAW45sJJnQG4iPSnEJ2PaJneuJouUq14zie6eQffC
	 EcKRKu4cbCAPGbsKIR1SrOU/KK7VkrCOmhu21kTGOEisBsy8LPV37/f1Daw7tMfaRQnOS
	 gdeBX+gWKwbQM7py5e/wfJfmQcKN7Nz0Ni1xWy6q9yhln4IxqC04WAMe6O5UhgMbHUcCl
	 HQ5jSDXgNRcvZ09r4zQHkryhB9NliXooF8LsmZ3CZXwBC04ADBqGbBv7aokFwegLz2jhy
	 RQwCpgFrkaRavdkiRXC8kHzDFZwCEuT1sRjbegyeM5dY2oJzGm6UYuJYSATGdZdQygw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeUGmgMt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 158A5606A32C;
	Tue,  1 Dec 2026 18:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeUGmgMt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC3281F00897;
	Tue,  1 Dec 2026 18:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148840;
	bh=vaBu4VEAIfivVqc3TCy95/BxnulQe78vj+i9g+M6qwk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NeUGmgMt0sHZ9jZj9f3SCwNrJj+xxSVDSVh15ytTk4ubT7tnDEd57T2+x8jPCi2TN
	 CmQcZlqpNZAqSZ01I5x7umMdWecAaM6E6QkL0yUSobzy08rBmOlueX8cMIhD7IohRt
	 oUXA0/2Y5AjrPRW7wuNIQ9ySzfwzF6RAsZz5f8MWCyun09SnQJQdSwXOawBrfYcjEy
	 xNyl5NPjt5f2kxYUY2dX2zdduXvOoO8KXpuDzAtCKTQemOfA0K4/dKn7Xzk6+7WaqY
	 Gt/jXSVB+o2KL7DyoxRbi2nI4cBq09I9+NuNINcs0XtrJNSSIJphe889csk9osrbAY
	 Td6LlhhLDrI+g==
Message-ID: <sashiko-outbox-243950@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 0/7] virtio-usb: add dual-role virtio USB driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Skalkin" <igor.skalkin@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-usb@vger.kernel.org, "Michael S.
 Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>
References: <20260924160907.145405-1-igor.skalkin@oss.qualcomm.com>
 <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 18:14:00 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 7-patch series:

- Patch 1: no issues found.
- Patch 2 ("virtio-usb: add protocol header and skeleton dual-ro..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 3 ("virtio-usb: add host role (USB Host Controller) support"):
  19 potential issues (6 High, 11 Medium, 2 Low)
- Patch 4 ("virtio-usb: add device role (USB Device Controller)..."): 28
  potential issues (20 High, 8 Medium)
- Patch 5 ("virtio-usb: add per-port role query support"): 3 potential
  issues (2 Medium, 1 Low)
- Patch 6 ("virtio-usb: add host/device role switch support"): 18
  potential issues (11 High, 7 Medium)
- Patch 7 ("virtio-usb: support a guest UDC name prefix from the..."): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2-7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796144390.gi=
t.igor.skalkin@oss.qualcomm.com
