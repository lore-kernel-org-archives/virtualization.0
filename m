Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787776;
	b=SrjEJ6r5vAemw2xh4wbqvv8fguG9Lr+8seC2jt1Yloo7cR9jnECIAwq9Eq+UvRubkzxC
	 YE1yrPO0NfdWQmvVPegeg5lhoS/+NHTzFDNpVWHoQg8RLOfrtD2DCKjn8V/No5Qrp3N3R
	 tvFClJqeSrJeuas4aZrv3Mid7ag5dCHMbioFvHwhstf5Oq+x4R2x+Omj1YIclhY4cavyr
	 e1QxY1lscopZ64sH3yNmtlMfAKCq8zMnzp6N0TSfKjmWfYldauvnUUiEfNM/qkehnq7FH
	 bOw2GFXsyCWz0nKNQSauXBNsxxoJJ+ZJjj8wbQ2AigfJRa306eRpXYthd+f9dWkS0Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787776;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=31IIiPewdtF6uUvXdkRSQJv66oqKciilMHkxoP+OXww=;
	b=MHQ2++5twCXClhJ4D/lQ+Vjt6950dLFXohU4uNqN+qsr+wEsN3qtarsPPXET8JmrUN86
	 Xoj5NJwTNJnLNqF2MXYsCvHUi8P/2FjBsTLU+eu+l8qap9GDMxlUZ3nX0FN52fYadXBxc
	 Uq2D7j1e20AhfygfALdFx8lTo+DmCfzCIYpEUXH1tUp8YrgyHSK3o3gFBm20fxZMew/mI
	 /gl31kt/lVGxKz1M3zcMzp251L8kWocoYauRzCEdke68ATaAVXLcASovJnoLr3ME9y+/s
	 0xoFYcnUo386ZSONo7vzUZtIKmI6N/qQNXmC7erqOTFG/XnFCFNb6jcxAldNO642GOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lr8jt2vd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45469606A335
	for <virtualization@lists.linux.dev>; Sun, 20 Dec 2026 17:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lr8jt2vd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4D4D1F000DB;
	Sun, 20 Dec 2026 17:29:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787776;
	bh=31IIiPewdtF6uUvXdkRSQJv66oqKciilMHkxoP+OXww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lr8jt2vd5VYWsAKvY7ipdzeTc/1NpSK995Phhlc8NpBz7rUDt+VJWtTMB4MnKOt9x
	 GQcUO/s0Mu+GEPbPJOif5yygmOLFigSfIYejq4uRrC1Ss9VJKPnTnSHUzDxHrl7RR9
	 +7kTNoKylqFo7Hu+GHt/4Plg4qRwJPbmooaGsREzI0sFPSIf1J2MRpJUSvY7DEYsxP
	 tWSDFcAh88KtVTAsOQOUB4+o4LJ7V/GOu2+Nvysg6azZ0UU40UHHeTpt/9vjvhLNcp
	 lvAGDNzGd+/FspygpY+iKcBl5yrJjBjxizLAUXyAEaFxch+Ag6siZJ4GfvWBh8+dyk
	 mKXXhag7s3Lnw==
Message-ID: <sashiko-outbox-280564@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 00/14] drm: add a generic dev_type sysfs attribute
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mario Limonciello" <superm1@kernel.org>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261220-amd-staging-drm-next-v4-0-969a3be6e3e1@kernel.org>
References: <20261220-amd-staging-drm-next-v4-0-969a3be6e3e1@kernel.org>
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
Date: Sun, 20 Dec 2026 17:29:35 +0000

Sashiko has finished reviewing this 14-patch series:

- Patches 1-3 and 5-14: no issues found.
- Patch 4 ("drm/xe: report the device type"): 1 potential issue (1
  Medium)

A detailed review has been sent as a separate reply to patch 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-amd-stagin=
g-drm-next-v4-0-969a3be6e3e1@kernel.org
