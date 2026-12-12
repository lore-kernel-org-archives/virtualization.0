Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085540;
	b=PrvnHNgHDOjihrJ5GrzBwcxBw2qp8DqqSzNH+bom5e9/83+T2z012GOSon/2+ij56Pd9
	 OXhTsi07Jd9ooAiGiZIdVZ4dn0Sd4kFZYwB9Wf9TO8mJ/NMWC539qagLyONPYv7ZvJDw3
	 j1aH5yLfYu0R2EuDVev2F1RUU9ZhAa01Z+qDbePQQMMzvUOg69c0z3u/bql0dU3mLaPiR
	 CetqUIGvCT59jUol1sndWAaZKdLOHU+ZkZyAon2JHgfelGPGVS8htjtMgtqNe+dBR0mYo
	 YnC4ULHa086qilpsyM6+oZDSZAKtNrAtbFViQ96azeK7E8Iu5bueN+WjG/j5dIwMhrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085540;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hSjQqrODl9F45llCOo/YrYfFp4CqZ36IMaottnCy9Kc=;
	b=jnu/ybzMhxF68Tv/rQbHe9NBSpmrOlkJktdSNvTRX8WAnvGTEZj0+qAATuvGTm0LvXFh
	 p3qKRosHa7xcw6FuNzv2Y3JF64uxSt43gqL9ygLrxYVsn/NpoNSBpZMhls7bLks63wT4v
	 4JVXJXM/Wrzn/PVzK3ffq1s29tmsEpI58ZGhF4qfMACYHNSNqn+n7C1ktBFF+Z4tKkwae
	 fp05ilJ/ULQuNhk7eHMdondFKWei7NR7J96fRXezEnXRlsqjIpGabrTkDUQ3wg0dSB7VR
	 tH0KRBLFjMx4d1NOqKqkcS1pGDV8Nj754Jv6fmfVz3ISGNfKw340tXX2EMZEw7oV5fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7J+fB8o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB1A606A32E
	for <virtualization@lists.linux.dev>; Sat, 12 Dec 2026 14:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7J+fB8o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65DE31F00936;
	Sat, 12 Dec 2026 14:25:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797085540;
	bh=hSjQqrODl9F45llCOo/YrYfFp4CqZ36IMaottnCy9Kc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H7J+fB8oFV/+mT6ce5DdqS4uLoxJ8TWHsqi/w6otc50D1jgQ6HNfENa2T9Ii3iwPw
	 Q+Z7a1fLRJIqrbY4eXfNgYmuhdfLKuGjqVPHcK6RJY74hN3YkO2io9e/GKCU4ZY8hG
	 IexRnABU5EWt1VD4kD4E3oSbV/7njNYiIXKby3F8IxOyfQWMXTaGHqEIO5l5ntxbt/
	 bxlGas1UBwi2T3UpGQNSpjhxB6KVxIxS2bnRRbrRpiEWiJ0oScMWM7+ieiECRO5a6L
	 8xqaBvEb+p9unHK/oeRfURGMjH1u2NTd1WeL+hGhBbP07X139BUu8jdl3+W9D8ctaU
	 mDQPVyHyximQg==
Message-ID: <sashiko-outbox-265650@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v35 00/16] ALSA: virtio: preserve PCM progress
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
References: <20261212-fix-virtio-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com>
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
Date: Sat, 12 Dec 2026 14:25:40 +0000

Sashiko has finished reviewing this 16-patch series:

- Patches 1, 6, 8, 13, and 14: no issues found.
- Patch 2 ("ALSA: pcm: report partial progress under the stream..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 3 ("ALSA: pcm: add an optional reset operation under the..."): 1
  potential issue (1 Low)
- Patch 4 ("ALSA: virtio: propagate playback send failures throu..."): 3
  potential issues (3 Low)
- Patch 5 ("ALSA: virtio: Recover PCM state after a failed start"): 2
  potential issues (1 Medium, 1 Low)
- Patch 7 ("ALSA: virtio: bound PCM transfers and retain DMA buf..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 9 ("ALSA: virtio: bound control message timeouts"): 1 potential
  issue (1 Medium)
- Patch 10 ("ALSA: virtio: use request-owned capture and serializ..."):
  12 potential issues (2 High, 7 Medium, 3 Low)
- Patch 11 ("ALSA: virtio: add opt-in capture pause by release an..."):
  2 potential issues (1 High, 1 Low)
- Patch 12 ("docs: describe virtio-sound capture options"): 1 potential
  issue (1 Low)
- Patch 15 ("ALSA: virtio: preserve playback progress across paus..."):
  2 potential issues (2 Medium)
- Patch 16 ("ALSA: virtio: settle PCM control state from late rep..."):
  4 potential issues (2 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 2-5, 7,
9-12, 15, and 16.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-fix-virtio=
-snd-recovery-final-v35-0-01f61ec0cdbd@gmail.com
