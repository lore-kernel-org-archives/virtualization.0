Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520920;
	b=bE9RWr9d3LBrqUXhfB6RK7zSOM+GtyhVRQ3SzJ2KJHf1b4fpAeWTWs6rUtcu30wrMWYU
	 LTK2B7SDanGT0q1ZEEhcL12pPAskVTwsIg31680y4qSe9LR7u1NojQ2B5vg/WvkqqpY9K
	 r0iS5lMGI1QF3cQ17Ly0g83bjSgzfeN4ADdEBLapxyeKboRh/ITtzb6pjl0Ztq9xI5WJN
	 V+SgYncOjoYsp+VJfM4Nb19QdkhGCyieGRYTCWKWD6efnhBVjghgn/zE7rtHr5oeLvnpN
	 PnB45rKMcvQJi5RESM1sMkNocyVisaMBKooyiRY0mpxviOxfPJ0xS0wJAP+k8JW1Jzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520920;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MOvRjpI8jBcq0f8/NPGvOxBd04UiPn9J2CCISkPPV9o=;
	b=TcmnUfnDUaEIvpC1oTlagTSU+tf6cBB17srAgbruE98YMrmHFITgQHn7zKZTbCAePEa7
	 04gJoul6FTcged+14BME+mXCtfBhlz7UhfAGRxbfWFNysHqcBC+e/hqKOWK82kQswcVYZ
	 PyEI/vSdDScnM178GDS1dQThtEIgkF6XKKd/GXxX3GC6tRtklGJu1ROP7NdGZIuaRZ2J7
	 oTeEDrTuE8vegIX/JZRAM4gf4F3EWqDbZFzyCsZxCwuyzGJqyFV5wYcySEHWDZ70TKaGO
	 i9I2fhLrd0yQgHtrTuro8AAhTD9nJagNmBY43VYZPsOriNAX/kG5JMwmc7tXvd8lptw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ird+DkTD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1089606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 15:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ird+DkTD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8282E1F000D9;
	Thu, 17 Dec 2026 15:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520920;
	bh=MOvRjpI8jBcq0f8/NPGvOxBd04UiPn9J2CCISkPPV9o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ird+DkTDNQ2MNPJu2KK8ZHIWlRQye8IJegPkIyCl+9kI75oxBZTeCybWZ5We8ov2c
	 wkJVxrAv0oahbchs5qcAHAuuhcc8Zih2MoYTcYV1I7pnmHgfhNB9NypL9hFGb0+gE1
	 CBDewWrW7/LXRddnQfuED6UPd++cEJ/nKdTiXWzVapJyVll+CwEXqFOHN80nizHQCG
	 qphgX40hfhjhw6NNYDFqJx7n1iSiarDWtEec72JA7xiOkH/+d5Np1Kj/Gkn8MkKkmU
	 bB/6fk9jifAikAeZo4WIBEuFx/GTJfnJNARXN+oj6+ZUIaNyTahWvRu/fEoJLjR9Vp
	 MUzT4xzj+7ckg==
Message-ID: <sashiko-outbox-275555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] ALSA: pcm / virtio: Synchronise non-atomic
 buffer ops and message lifetime
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217145221.2956327-1-lee@kernel.org>
References: <20261217145221.2956327-1-lee@kernel.org>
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
Date: Thu, 17 Dec 2026 15:22:00 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("ALSA: pcm: Protect sync_ptr ioctls with buffer acces..."): 2
  potential issues (1 High, 1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217145221.2956=
327-1-lee@kernel.org
