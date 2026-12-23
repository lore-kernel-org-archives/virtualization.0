Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034626;
	b=Q6MZIzbFF+TGY/piPn7fbpKZti9V3rNU9zdd/E0NJ8omKW74fhvuCwLGOZlEUARluKre
	 VjoWpmuvv+EQCdMoD9VA6EYzRXmgv2a1M8ySwR//czNQenBMlqiKx3WmdrZE495KWyDms
	 wRHywd0/Jecs+GImWCx6qlYn1dbhwO0/FtYE3GqhkVFclHrZKPSaXwr7q8A0II3r7LSLi
	 KlFNtZOn+/E8t2gK5HmRcGGwLQF4FnLTHoyd0bCIQR99sPFJDlpssLhqm9+QcgxwOOdU+
	 VVdzWovAWnGEsAAkxKaUYrPx7injzHWegoLwTKULpR4PMwXqnYClB6incjg7Sqx7wDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034626;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MqnbNJOQhqERdCTRaj0MBSQiijvhm4qnJ34OIi9mRqY=;
	b=BsTFFz77bNLrU5A7ep6/l5qK49fN0xY/8x7UEKIwfm2vk5l68Qw5X4/zGlD8sbJuJXr8
	 H8KaWdG7kwMHKGxPxMxZ8Rf8u2zbVvXltKJnInoQsjeEFcUSefmWgO5uU//yeOKFYXG9s
	 cc066WvwJiMZ5LnlauyiAF2wDGW80LoGfX09+aw2psU482gQWf9Z0BYg0qNA+oBlcwazX
	 C5+4IsQ0So/ZxkiJ0fz0A9x9UWdVgsjd1RAE0dUEzM7Bl6sq1jngEBzeI+VQNOYy0R5pM
	 4b29yXeYhwKFbVxlB5MHfWAPKCepgbAFOXV/hzGh4VW3ywV0/jicTlv6h0+Ne8JGyvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JtPdE0Kw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB38606A31A
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 14:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JtPdE0Kw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22CBA1F000D9;
	Wed, 23 Dec 2026 14:03:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034625;
	bh=MqnbNJOQhqERdCTRaj0MBSQiijvhm4qnJ34OIi9mRqY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JtPdE0KwUV5gYCDQwKD3S8H35ii1X5CAOP8TQsqRf8ZA1sXAYf32tgdzGr2E+RY0c
	 MpIl/F9IqTqSl/4gJ3JKH7kirh54+mAXWQgyL8xgM4AD2etmzPV/Ev3A1BjrI7psmi
	 KSGvc8vOX0p4TS4BAKEzcQkeKmI8ovS2Su/e1Z4LhSsXn9MKRY1hB2QLuHiYLfRD3W
	 YPxUm0Bx4PqiJ7DOB3/ruXUCj/cyrp+3KBxKIS491XpCxebG7iWe3u9LT7xr++KzW3
	 +bi6HDIiHnSaU515J8Q+IlkwbwYuOj4oRn02efMfNYhFZayq8MXj2IqhnZ8WoeJ0cB
	 gc2VIEnXxOLmA==
Message-ID: <sashiko-outbox-286271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] ALSA: pcm / virtio: Synchronise non-atomic
 buffer ops and message lifetime
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261223134658.1910378-1-lee@kernel.org>
References: <20261223134658.1910378-1-lee@kernel.org>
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
Date: Wed, 23 Dec 2026 14:03:44 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("ALSA: pcm: Protect sync_ptr ioctls with buffer acces..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223134658.1910=
378-1-lee@kernel.org
