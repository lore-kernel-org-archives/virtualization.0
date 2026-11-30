Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063743;
	b=bowVhu6rAuJkmbIVavYXf4B+3c7fovrzCJk2MngP+5192FHp34QLcQFI4FyUUQRjf67T
	 uYu3I+7eUPJY7YprvOUHrJIzvLMqkzXxnVl1hzhQGoFCx6Le72z/Oa2G7misXw0yxIPiW
	 hr7PYxgOTg6dhfyADqwRNq+Gm2hXXRfU20XNWvXRmp1iutPb+7MTqAptcqnlj0j9uxkQl
	 ul4Qcu2LxzJJD1gDNIotdV5gJS015ZpzRgpvVQpy/iaD4hx8PYpq+myTkST1l4eqDC0H4
	 FHTuh5XrUNHx00l+lAz3GryH+X8RpUUxnnXiXSxdpKFzy1FcueJ9rtX4gny4IDMnyGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=K77szmYv4cq+N5wyBjBUnr9X01/5hHZvuA6nYN+lGjk=;
	b=MW3Gowa+6X7Oa+BgtrhDRoBbMIeuKuP/J84s5Pkv5Nlg7WhD7RVf6yVP71h3S7FgewlN
	 w14EYulIqeK1V67V3Qu/s9zTOVbWtc8T0n44ZbLWNNySCT7JNCv+4dfyL1YCzkDpoSv+V
	 M1fJH2LZsm8fHGaHzeZpdi9J0WdOYRDgQ46P6DVkvuJj9C9KCHOa812LSekzhMcbX6PXH
	 Wd2teFaHKRMY5KyhQ5c3h8gZavpPLV6DwIIj/uViDVpORECAzATfP00umRF2LGW4fNtou
	 q/Q4zRx6SM5RkhZ4UyRRplE9sBcLReBYwNCQleUay1g9KKqkbmXN6DJF0kB9GW1X4xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RmZASErz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FAB1606A32D
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 18:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RmZASErz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C2AA1F00896;
	Mon, 30 Nov 2026 18:35:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796063743;
	bh=K77szmYv4cq+N5wyBjBUnr9X01/5hHZvuA6nYN+lGjk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RmZASErzyyDQv+OSclorMId+6nt5KnlptWPOyf6MSRTHHSPl2y1HwrMxl3dO1OAs1
	 d2YOIIxgbV3TOcfBQZf6tPOojc2VYfs9hjlWVw+XUdMrzGN5LsXnqvK225xcs/OTQo
	 ejKM+z0NUft2KRroHffdFCQH0efToUfvXsYItsLCqR3/tp8SG+mSY33YQkGO2+ZAEs
	 uFfmkWaz6XaDXsGU0a4JXXYNiTExvSWahRjFUgAPmjv1NEDC1PUHPbIg40Wga9kRIg
	 7NV1Y9Ul8JdteSDa0cxi/RMLgR0aOnNlRiyZRrv3S+Hasxtap5YObGcv4N/CwoBxF6
	 s2sDwJxX+l/3g==
Message-ID: <sashiko-outbox-241828@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/23] nitro_enclaves: Fix enclave release, command
 retries and the CPU pool
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 18:35:42 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 23-patch series:

- Patches 2-5 and 7-23: no issues found.
- Patch 6 ("nitro_enclaves: Retry a command the device asks us t..."): 1
  potential issue (1 Medium)
- Patch 1: skipped (not reviewed).

A detailed review has been sent as a separate reply to patch 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1794820000.gi=
t.graf@amazon.com
