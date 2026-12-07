Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612085;
	b=1gFc2DF7xokQCXaMpX+wOYQm7tA2ucD07XJB4fM3YrK2xYXdBJUbWHJqc6Nn40MJbOjZ
	 BZvMJcsv8vDnVsNQ1BIVm0J3zcmxggDj2EgWHEP8Hreg7+IITmnBM+0Cvxi67RSFQMA+c
	 YySKQp70HwIQsGwwZnZ8aP4ILq1GyLAV3QIf8h+XuP1cYne00uoqRi35a++6zEmi+okCi
	 7b8RuCAc0ImHV76W2GmFzdHCKAuKoThPsQwPRvSVdHByUnvLM0hSHc11dZeFN6gDX3ITA
	 zC8y8EmXYawECR1QrQr4+eDkhB8lCpEAAFZ1CdehJJSZEqbsXB4halpkyKw+TuHifVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612085;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Pne1xz2yBAlEaESp6PBHEoQzz8uFdnnrgVYcC20vPQg=;
	b=KvpiptoIb5wruChCSyXSjwxYVCsgj4oFSjMtAmpX275w3DLa8ciPwCWuPvMcw7V3JQLB
	 oY5yh99cN++Zvs6TaY6Yd8DKkJHosCXE/vblVuYABSI+MccIw2e94NX7HleSTDkqig4YP
	 C5Oj+n62p1IWy7oqf0iq5MuAajMphEVFPbEhpb699KexYVSJaWAx8yy6TjUNo5Wtu10U7
	 5XeHsaNG3ndkTGjAfuGlaksquL1o9KwgXkQqTEjivMm0NdaHEfS6yQKoNASKnmwUaGBGh
	 EnYN7szFxFNEu9q+i0MTv/FZLMh83RIPhVCd7TIkQUncs3IwfdAgNEfyDs530OKNKfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eR0ayngS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC42606A334;
	Mon,  7 Dec 2026 02:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eR0ayngS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 275B71F0093B;
	Mon,  7 Dec 2026 02:54:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796612085;
	bh=Pne1xz2yBAlEaESp6PBHEoQzz8uFdnnrgVYcC20vPQg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eR0ayngSyrD0Kh2+HMlwJM7s7WLCX9A9h5hjkZjY4BVqxeUX9YcveHhZhWVVV1ba4
	 b3TlsIF0YOFtD2rT+0Dued/IhvFuKgsS+GbCwpAOVPGUUVhhri7Rf0UM8jDDqwgGeF
	 gD03zIgC72ZhUYmfI16nBhsDfyhIlBaNgqfZ2XKUodu3osegFT6yHL/T8mR75sJ1rt
	 AqCWMr9pOd94vTG/qEY6vbyZtiZoNiyhYd4FcXuvytAJyFQousloj/DOIz98r9c15X
	 8ILha0i/+fOsMteT32L/ihm6QxsFq0yMSnmsTIHkko9mQetDLxUBDr5/ZXwtJC02yz
	 aswj2C8XYjmTg==
Message-ID: <sashiko-outbox-253142@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v34 01/16] ALSA: pcm: mark stop-threshold accesses for
 capture policy sampling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joonho Lee" <mynameisjune111@gmail.com>, linux-sound@vger.kernel.org
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207-fix-virtio-snd-recovery-final-v34-1-819b5b30b259@gmail.com>
References: <20261207-fix-virtio-snd-recovery-final-v34-0-819b5b30b259@gmail.com>
 <20261207-fix-virtio-snd-recovery-final-v34-1-819b5b30b259@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 02:54:44 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ALSA: pcm: commit message cites proc status instead of sw_params
  read
--

commit 85a6460d3cf2178e001e98f0dc61f04574845513
Author: Joonho Lee <mynameisjune111@gmail.com>

ALSA: pcm: mark stop-threshold accesses for capture policy sampling

This commit annotates runtime->stop_threshold writes in ALSA PCM core and
OSS mmap with WRITE_ONCE(), and annotates its procfs sw_params read with
READ_ONCE() to pair with completion-context sampling in virtio-snd.

> Mark the runtime stop-threshold assignments with WRITE_ONCE and the proc
> status read with READ_ONCE.

[Severity: Low]
Should this say "proc sw_params read" instead of "proc status read"?

The patch modifies snd_pcm_substream_proc_sw_params_read() for the
sw_params procfs entry, while snd_pcm_substream_proc_status_read() for the
status entry is untouched.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-fix-virtio=
-snd-recovery-final-v34-0-819b5b30b259@gmail.com?part=3D1
