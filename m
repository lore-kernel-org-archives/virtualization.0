Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234559;
	b=wgbLiV0/jTZ3ybCabGe6k40Xf/lh6b2jst7UpaGmPaop5zTQy2yzHqbJEOm/+PKokAmQ
	 XtnU8n36tjyraQw87sGe3qJbUdKODyLwWJYWGNk19U1YKytedkvmX2JG+5ZmuFyV24XWE
	 uGS35PgGC0EGhm2LwX1r6cLOGi4J0zaUKNp+xYxMNGBTTgTadFwjCH9c41Q52abHD3Qmo
	 7/AdMW49nn0AXdTERew71Kz9x68IdhwtFyIGMXTVlx5b+e6zHE8hwuZxKrAbXUuBjyzoB
	 qLIflNrCof/yShQPLhbAOMcRFVkSrAa1Leq1QymcZQ0VJ8xvAgTMjRuFn2I+VxbQzWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234559;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SITXQoFHkOatbs5sZdhIG/jn2vvgZLBb6UVccybU9KQ=;
	b=xggrwEdu/FUElR2K6c+xqnuL7FMprvdQakDUfrqSFP/e1dSBr5OCZF5vJcHHGwa9TCJJ
	 JisK2pr0TKhxRLSNvbsjIstSkJdAr4yeQKdJsG+DNZvQtPkhg586oxtNlbmgc/qEGEQKd
	 K2vR3cuhP75VTEDy4JjRCTY7M/CCW/A2R9kpe43RAjRWHuylu1WIyaGJB+fwo8g1i+eFA
	 HreTEkfIwa0g9Q0BbojNZoN7Y2KF3+Bs+wCZuAGNx6Q/Fjbc2/2CkxN/dBLTJq1ox9dTt
	 hegSC8EuNoc1lQAeK3RlyBZyraeH2FqiHTCCXnDkd1F5i/Ipi+0a6nOM8/ta/QXGN4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J51a30Al;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7824B606A32E
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 07:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J51a30Al
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E17AA1F01563;
	Mon, 14 Dec 2026 07:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234559;
	bh=SITXQoFHkOatbs5sZdhIG/jn2vvgZLBb6UVccybU9KQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J51a30AlcOp9lsmJxFKM7elCzTMJqO4ml1/IznfG4BDOcwG7M2NeLidavQ+5awn3D
	 qDm1uauOmI+7yIbrJ8i1R9X6osBhf4qoidETtXGc2jrBK0l5ulbrcmuMJlYE4EWNkV
	 juGpKhoO03oIvtlZpjW0kCIKVjkUo1ETTUGIKwXaTFKbLXUvaUHOu90X5VyEGy48/W
	 F+qm390LrCcoThE0Q6LEXgwr6i1t2htjpTfP1OvlSzCvRc8KWkZxHssOwu5SfXSbC1
	 9dTe71TPBi4DE0huRaV5UAREmw4hhNZBIRPmnJYigBoRGVL7RnR9+gjad/4vXPSGKO
	 w81qUft7Vjwiw==
Message-ID: <sashiko-outbox-268030@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] vduse: prefer mem_is_zero() over custom helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Antipov" <dmantipov@yandex.ru>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214074604.1564987-1-dmantipov@yandex.ru>
References: <20261214074604.1564987-1-dmantipov@yandex.ru>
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
Date: Mon, 14 Dec 2026 07:49:18 +0000

> Prefer the convenient mem_is_zero() over custom is_mem_zero() helper.
>=20
> Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214074604.1564=
987-1-dmantipov@yandex.ru?part=3D1
