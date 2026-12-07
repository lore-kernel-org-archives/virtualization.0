Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614022;
	b=gCs8aEF33nYs2Kgg6hXy8Sg1aiilS+9eSjiD3QRvXkqzZcbcnlDeoZ7Wy1I6S+KHKYkU
	 /9D5wgTXZx7Uq9RczWApandcb8jl4YWN5Z07wH+njKeSz9a/lIMSp4ZHPZLgTYJ9ud2tJ
	 GibriyGXTkisrSceb4KLpfpbLuvgxXhnVPAXEE2bmspDCThF0+AIb92IKUh9T++Zd8Y0Z
	 tR+ftBJKbILIgq8+Ue5YMTkZWIZQiyxlgq4m6ZhbW3Dzu1KDrFNpIvDps1o3XDy4mXLNC
	 6ly0lg445nzdMZolusltCdYSLQqy/zqDQz1rYbZYYv1yLheCi18tufegJf//f8XM5qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614022;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=YR+wuXq488GUP+S+huHWmOJ09D7EeBFZpxHP3KXZLoQ=;
	b=E305SZYHPnbV51oBBi9SvHhd0u+5iRfETy+dHh6q84TLXJt+q3r5y1Am0trhYKBVZVl0
	 W/IP9t4JztukuOzn/auXJd7XWoLbc5Q39Pr4Q/YkYyUhKFkiGdDlo+zdA13Og7Xu2/aSm
	 7VaPhgCVrf4NDi/SsA+3n9AzcPsi3eAP13s5b1GBMLOrNj4jORqnVrWyqxUu0gdq809y1
	 itzCV09XSXTipA678HnkFg+9aS9zJc/25PaytfbNSEJ7S2Jhf2P4KA7u1mwKPkEdWVSyk
	 0CTYOp/KQlfI1GdSqxpU2F0q+WPXEQNW9TgJQjJobl/V4cJWoEKv7xMnUTiDH277fog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrTJlMb9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50902606A322
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 03:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrTJlMb9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C66DB1F00A10;
	Mon,  7 Dec 2026 03:27:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796614022;
	bh=YR+wuXq488GUP+S+huHWmOJ09D7EeBFZpxHP3KXZLoQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VrTJlMb99GffVHsEbisYjpNcT//yhgJpnSKST9c645QxFTySm+JjYhlhQEVUZ+nGG
	 UY0zDuZtLCYLzxOsw1H2Yi476BQAzNcfS+aXk2DR7bIKGWmdrEtRsGvnrjkiN4zyCa
	 uS+MAgYs+kUUdn3BBIv18l45DOH5JQ3tl5HhxO0/KE4tNgopXunEPmr8CjylUPG90F
	 rJzDkbIO9eSfUoo1dHIQWC28dNuuzmb3cUZLYQxOUthWMFIPFB6wfZHaG5NBoBxWGm
	 exNUkrZI/koeUbI6tql0GnWRCjSKLUa0baznt+iuPLOu1fv/iNwwtYi1gKpdAh6aXQ
	 GLzlaGtbZ1GDg==
Message-ID: <sashiko-outbox-253212@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v34 00/16] ALSA: virtio: preserve PCM progress
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-fix-virtio-snd-recovery-final-v34-0-819b5b30b259@gmail.com>
References: <20261207-fix-virtio-snd-recovery-final-v34-0-819b5b30b259@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:27:01 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 16-patch series:

- Patches 8, 12, and 14: no issues found.
- Patch 1 ("ALSA: pcm: mark stop-threshold accesses for capture..."): 1
  potential issue (1 Low)
- Patch 2 ("ALSA: pcm: report partial progress under the stream..."): 1
  potential issue (1 Medium)
- Patch 3 ("ALSA: pcm: add an optional reset operation under the..."): 2
  potential issues (2 Low)
- Patch 4 ("ALSA: virtio: propagate playback send failures throu..."): 4
  potential issues (2 Medium, 2 Low)
- Patch 5 ("ALSA: virtio: Recover PCM state after a failed start"): 2
  potential issues (2 Medium)
- Patch 6 ("ALSA: virtio: Retain queued messages through device..."): 1
  potential issue (1 Medium)
- Patch 7 ("ALSA: virtio: bound PCM transfers and retain DMA buf..."): 2
  potential issues (2 Medium)
- Patch 9 ("ALSA: virtio: wait through signals for PCM teardown"): 1
  potential issue (1 Medium)
- Patch 10 ("ALSA: virtio: use request-owned capture and serializ..."):
  16 potential issues (12 Medium, 4 Low)
- Patch 11 ("ALSA: virtio: prioritize capture period work"): 1 potential
  issue (1 Low)
- Patch 13 ("ALSA: virtio: reject invalid playback completions"): 2
  potential issues (2 Low)
- Patch 15 ("ALSA: virtio: preserve playback progress across paus..."):
  4 potential issues (1 High, 2 Medium, 1 Low)
- Patch 16 ("ALSA: virtio: settle PCM control state from late rep..."):
  5 potential issues (3 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 1-7,
9-11, 13, 15, and 16.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-fix-virtio=
-snd-recovery-final-v34-0-819b5b30b259@gmail.com
