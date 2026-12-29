Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798578522;
	b=xUhRFEBJNXpOI0+grkXKuIeSO2/9UfVl6oZZ7dRaMq6TGLw+LTocejqoZlmc1FyTVmnC
	 UsvpxtOHa/wJz5BaPhONj0yMs6fEuFTypGBenmUJdcC0N+g2nkpDE/dpYPRAwDzqwuy3c
	 49xvGpXu6fAAzvRa2WM3h5Sex0TD/Y5LMgAVpKcq1QxUHavZxdIvW/YRM+eXRbw4zgdEC
	 su9aMButxyBDk/SKMjuyZGs2dUKdJnyeGigHISiSRulZwQY8q0udP7oJmTJr3i4KCLBAS
	 /9VomiX/DW052/yd7U2lC/AXVqjo4+fXT41YEXXpBsFhtFFUKlETOBLAnVC8IpFt6TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798578522;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bo5EY+VgBMJFoa8/gPZeEL1RgyT21EnmkmmJXhjt5h0=;
	b=HVfChipRPpiACgt9aKzpm0jFCG7qz2HCiPByuIlNLIfREPNjD7a1Buj5C/CEUubUXSHB
	 fL6josxxM+0aWEBa5s78jL7ApLZ+c+cYXUVb6H06sWFhw7vix2ykBWZ3behujC/PeDlCS
	 tBnTqGye3D5jf/901UlwulJTaj/HM4UDvZrOSzeOJUttyNp5DILuN8M5KUAdDtii7wf85
	 v4Qhuev2DwpBltas/cc//Xwly2RgqeveeWc8ONI+jj5DQ9Cc7I/oifAZYweiSZu8Q2uyj
	 WzFWCDeksDKOoShc81Ij+ToPHNaJlgbj345T1RREO0UTC0C+sszEGdIOLK5nGpJMq4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afR3A9aM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968C1606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 21:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afR3A9aM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 311861F000DA;
	Tue, 29 Dec 2026 21:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798578522;
	bh=Bo5EY+VgBMJFoa8/gPZeEL1RgyT21EnmkmmJXhjt5h0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=afR3A9aM6+2Hdzk2uEe0lbaBYAV53ig+Tjngrz9IZDN4qM0J8MiTuREwC0MFUTH6Q
	 AfJyoR89H78Fi1N/RGsRU1IHMRmrQrCFynULWy1bBudQhWwtpQSrnOh971L7MzX6gz
	 MeCEsCEsAxb6tvq7/S2idjm0GrF2Czxa3QAcsXb3d7cpSwFByFvWIAAVZh4nBQ7YX9
	 H2ZjAytPWQDi/DbTCrUyVWI0avb3AVHBtVo/QGiy2tcxeNvVGnTZujaJ3Ev566wGGU
	 adXFJvBqs8699CFdm4rtIKIeR+ze2s1J4AOvsmwzf1pt6wBX5LtxDY0RZRY5cA8KWQ
	 zwXjvpO8kCf4A==
Message-ID: <sashiko-outbox-292096@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/4] drm/virtio: fix failed resume and suspend races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wahid Khan" <wahidzk0091@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261229205106.3376485-1-wahidzk0091@gmail.com>
References: <20261229205106.3376485-1-wahidzk0091@gmail.com>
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
Date: Tue, 29 Dec 2026 21:08:41 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 2 and 4: no issues found.
- Patch 1 ("drm/virtio: don't use freed virtqueues after a faile..."): 1
  potential issue (1 Medium)
- Patch 3 ("drm: release the suspended state when the device is..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229205106.3376=
485-1-wahidzk0091@gmail.com
