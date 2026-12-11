Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025002;
	b=2qU1kSlqWa/9TRe+ubWCWyrG1dX6VIkqzqJKmmNas9TF07b4F7px7uZoCEEXI+k1tFA9
	 IduKlFrpGnZWmt8nGF0gJXpQC9lMeNtZummZTBv2dpq1pVywxO2+aS1sJobeOOqX+0csR
	 c8ClvFZmnuMAJXiBOLnD7RwufrU0EEjD+vJv7wuiIe9/0G/FONi16oAR5oF9+/W/uAwFa
	 +wGWpIZ27/sQfydZdPJ4iRTyJyQBfcLdXwFVjNHmqAx6GI0WBs3dW77xDw2oQmVnxcohP
	 UPhiMELS9x9ntNve2AobbLfE6H7lpzphb8PBg5xvaUcr9C/UqLxm2MiYZMVy+nTzsKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025002;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GPW1CtsazsXUiA1cR22/lwYgdBKsl/hp7tpKxNdcJPA=;
	b=uvc/RwNaKTUoDIANs+945gqpuVOL+/CnVFTIRthDro/scVAUvHXNccikWs31Ow1nrluU
	 w0JUISEHkapS4XqDT5pLyLBz4R3LzlI02Gk5kuxow254rPXzRXePS/ykut3pqWwIya3SE
	 N+8sEDbzEbXrf5m1rt8g1gERq8hVSd4nPYI89p7vQfOsImp9ClWEL+4ek57EMBz3X2slz
	 A+qe7pWsFqwRkXrWLC8dqhj6B+wYPILWsdcLHbZPeH9Y1IAPeT5OfRtVjsRQWrpTAKVE2
	 vSM7Xc+OcmQ+XIGPMhb3z8xJOFGOaNdjPYrwa8xYbOh7pgVOzUPWu6ZuHw2frREUglQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqOT0vOE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95EA606A31A
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 21:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqOT0vOE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2242A1F01562;
	Fri, 11 Dec 2026 21:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797025002;
	bh=GPW1CtsazsXUiA1cR22/lwYgdBKsl/hp7tpKxNdcJPA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hqOT0vOEGLvX7Wc3v67L5CS/WmMI+s14uto55ppfoxlCKFY6ht4w3o9HtchL3MSKX
	 ZMe/LvTeiD7JNOv1f2bdHbwN3xFBct2ZzdEPbenmm+y4xk3lxrky+CDEpIvCJ/6W8g
	 UFR9dMJpGXPdUOmtKxXhQg4DBmtBrUkzHqYVTYnmpXO675SZg5X96kEs3oGnNf31HF
	 U6DSLazirko0FK4ETOfkRwm0zNRKnBEWVj4TL6gWRmg9KvxkN5m+Bumlk6CG7C29K1
	 nQ3vCYfYVvA21EQ9GJXLSOjbOMWSX0eCui6pQl3blYddGXKWXc45/+Xu8e3ITHMUOz
	 VOlUe9SOgFTjg==
Message-ID: <sashiko-outbox-264647@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/9] spi: virtio: cleanup and small reworks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Francesco Valla" <francesco@valla.it>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
References: <20261211-b4-spi-virtio-cleanup-v1-0-5b7c0a4d6e0e@valla.it>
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
Date: Fri, 11 Dec 2026 21:36:41 +0000

Sashiko has reviewed this 9-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-spi-vir=
tio-cleanup-v1-0-5b7c0a4d6e0e@valla.it
