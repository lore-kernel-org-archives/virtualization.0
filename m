Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349289;
	b=YFwU6cbkF+9/hiucJr8Qjohnjo+0OngE+OjZ5E/BwHSoEdbvBbkYqp9X7ET1nw9LL3sh
	 sPhlXjiUIYV9FHXxzPzNYM+tXtTH1LAh28UzhX85dpSTrZaz7Y+BgRpJOGapS2h1FO9Wz
	 1E6lBVTDosCh/13XeJmQjvoIK8sC4oNlYMibDiywVyzkLxTvUO1IESzdySY4x/I2q+qdL
	 C6RV3khQYnckGHzSxaKs3WOm6TUPa7JS0BRSQDMzVgnshDYoK8ayDDqAjMgjbJAuOJ/+q
	 Jnt4ChR+Y4CZvWQKCWpVoRJw8WJXWXK75vz9KRb+/u54cGYjTwqod4ira/Jo14GPCyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349289;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9GkROuG7HrKY81+Zb1jSDu2QNELtdKcHfaOP1eWZ1bU=;
	b=x61Bqlhuql+Ye7krJ93UkVLyXuX6dIEtQdvfI1hRjVXYIsSh+DQGWRF2wE4Pi7D3dnRd
	 4XamR2JhRI+sjE1+k83SlQBzk87QtBapZ+Hn+Qj1MUeLlIurM4q3ePinbf8pOsdMlf+WX
	 CCdsUiNXrGPEl/fygOv2b/tn2ghn36iWiTQG2VzY7C0Mdw4lRrWWxbgWXtYvdhijDk13l
	 lRyHLmLKs8dzez8UtRIX6KPsiQidCPONGUZiiS0tG20JtuRpQIe9NR0XMnXfeeAN+AHNk
	 zp6DWPdp5XfAyryKKQFdKz3LhDJ2UpJVpdbFzQ9jx+Q2R6feYvyvS0DM5ML75u6FvzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3LuqnD6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52BF606A33A
	for <virtualization@lists.linux.dev>; Fri,  4 Dec 2026 01:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3LuqnD6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 933521F00931;
	Fri,  4 Dec 2026 01:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796349289;
	bh=9GkROuG7HrKY81+Zb1jSDu2QNELtdKcHfaOP1eWZ1bU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m3LuqnD6aIuJQ/uqY3km2WlA4TUPOQ47p/F/rz0/pOOOp0TQH5QNIAcxMsVM3rUf+
	 4VtShm4hQBCx07XXq0awTLgObAUoP7kvWzYIvj58IxYq2VXBno0977ru7A6OewcPrm
	 6MoAC3Plod1wf+YGDYfIWvWeFW2l+XbbAc8FVNRHubaaQKUkHke9b5cd3YDtMzZCgg
	 SrAgA2U0JtGAkHe//uy3g7GjqAyFPKd2oHhw4/DQz3X6taOh0Qcm1iiuDWzv3EgKH9
	 otu1DAMOmY3leh1cK69P3QdmfZseuThrFcrBlc/zVR4t0XwExUo17PPzbjXIyodgPu
	 q1ypcaZYZ0lEw==
Message-ID: <sashiko-outbox-248926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net v10 0/6] more virtio-net csum hardening
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261203.rfcv10.52108.0.zakinko@snowrabbit.org>
References: <20261203.rfcv10.52108.0.zakinko@snowrabbit.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 01:54:49 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 6-patch series:

- Patches 1-3, 5, and 6: no issues found.
- Patch 4 ("net: resolve uncommon partial checksums at ingress"): 4
  potential issues (4 Medium)

A detailed review has been sent as a separate reply to patch 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203.rfcv10.521=
08.0.zakinko@snowrabbit.org
