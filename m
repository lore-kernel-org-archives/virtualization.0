Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484685;
	b=j6oNWM4+fYeN4c4L3ubzjpu+d1fyLqp60c95Z2kdGW8hPGZ86JaVwtS4+0wml4yTVA9D
	 mM6P6VQRgN/iaTOmmwtpKEfpzg6OkKi2Zi2XOdOJctSuedBnV+qaawKtOIKRa2j4COs/f
	 Pu6jbpy7oAcC0w6XJBo207AVhy86ZvW/KzT+2IE9GtMeagi7qAUHPfWUAqWys7iX5KTDk
	 vxYLOHxJM4f6PsDslx0NEDaEZxi836dKFtg6lkGJ+M2V+8YiZeuX1s3PBjy7B/O1eoHAy
	 C4x8Br9q22bU9adhhuwH+Z45RFO5boj1TNGyCTF1DGzWH4FpCv6ZXfoX5paMKzdOmoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484685;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rOL5RZhQ34TFJbSNsZtcev0+Q25wIrf1MDrSdbXrgZ0=;
	b=Zu6zmnGalpTP1ogFgxEDPO3uyAsh/Xik5/qdqzZ6Vy7GNniGHo1cMfp/RQigzX1oA5fG
	 mgQX8F7waFoSkMvLxTtmrBpQJfXJxY23An1Li/CUaokZdkE7TddMhfvLXYHHhVU2jJNqc
	 SaIqVAGOscgNaEi3iOaXHq+6EXYmRK+zrzNlm+dnkOQQznw7m29PUm6KFLmD2O/NQQ8ut
	 rrzE+Hf1dVIeaVj3oqzbL4bACO3Msa+q8RxXs+zdPY3G2ZOZ17mDjtKclu+khCjqgBx8R
	 ljUQm8tr53zuhWoSSCLHL57P47EtE1KPn1kR0UjmUA7xsLez49zGBYFtrbZU5Kp9Dow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCTYT9cm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31C4606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 05:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCTYT9cm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 644CF1F00936;
	Thu, 17 Dec 2026 05:18:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797484685;
	bh=rOL5RZhQ34TFJbSNsZtcev0+Q25wIrf1MDrSdbXrgZ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iCTYT9cmmWy2SWYTP2O17zre5Ugh3WPleTSqaAVJ+k8LjWgitFUNkdXJtlIgqZ7/x
	 fJ2uzPaJZxXxTlTdUI3R4U/coB6M2j8x8Fey0WNVI9TRJotNE9tAqdkJnZFrEwJEff
	 UZqLPWyQt0qxumi8i8XBbCui2zlXzgATDg/DuFiZtwG7nJhpBM7gaWddPKXs4joG0C
	 GF4EKDiKRW/fWaCxHbfihCeBfQuT64eTD6Lkj5lDewS+JEoDulXXN1dRwL1D8AQD0B
	 B68CHqyKuUJ/Fb1XgwyB4y/N3u3PNks6VgWvYpsRJzT1DKxrXsvnGFXCMZmS87Mi+A
	 5baq3pz4O6n9w==
Message-ID: <sashiko-outbox-274500@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] gpio: virtio: remove one devm_kzalloc_objs() call
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: =?utf-8?b?b3BlbiBsaXN0OlZJUlRJTyBHUElPIERSSVZFUg==?= <virtualization@lists.linux.dev>, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261217051017.841424-1-rosenp@gmail.com>
References: <20261217051017.841424-1-rosenp@gmail.com>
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
Date: Thu, 17 Dec 2026 05:18:05 +0000

> A flexible array member can be used to combine allocations.
>=20
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217051017.8414=
24-1-rosenp@gmail.com?part=3D1
